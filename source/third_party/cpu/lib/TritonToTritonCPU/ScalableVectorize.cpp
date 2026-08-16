#include "cpu/include/TritonToTritonCPU/Passes.h"

#include "mlir/Dialect/SCF/IR/SCF.h"
#include "mlir/Dialect/Vector/IR/VectorOps.h"
#include "mlir/IR/Builders.h"
#include "mlir/IR/PatternMatch.h"
#include "mlir/Interfaces/SideEffectInterfaces.h"
#include "mlir/Pass/Pass.h"

#include "triton/Analysis/AxisInfo.h"
#include "triton/Dialect/Triton/IR/Dialect.h"
#include "triton/Dialect/TritonCPU/IR/Dialect.h"

#include "cpu/include/ScalarizePass/ScalarizeInterface.h"

#include "llvm/Support/MathExtras.h"

namespace mlir {
namespace triton {
namespace cpu {
#define GEN_PASS_DEF_SCALABLEVECTORIZE
#include "cpu/include/TritonToTritonCPU/Passes.h.inc"
} // namespace cpu
} // namespace triton
} // namespace mlir

using namespace mlir;
using namespace mlir::triton;
using namespace mlir::triton::cpu;

// Strip-mine supported block-sized tensor computations into loops over
// scalable vectors, so the same binary serves any runtime vector length.
// Nothing here matches a kernel shape: which loops to build and how to handle
// each mask is decided from AxisInfo facts (contiguity / constancy) and op
// traits (Elementwise), so any kernel made of supported op categories
// converts, not just a blessed load/add/store chain.
//
// The one transformation LLVM cannot recover after lowering to a loop is the
// mask fold: a mask conjunct `cmp(slt/ult, contiguous, constant)` keeps an
// initial run of lanes active and disables the rest, so it can migrate out of
// the mask and into the loop's trip count, where the per-iteration remainder
// becomes a vector-predicated element count (RVV: vsetvli AVL; SVE: whilelo
// predicate).  The transformation itself is target-neutral.
// Conjuncts the analysis cannot prove prefix-shaped stay behind as an ordinary
// mask vector.  Both halves coexist: evl handles the tail, the residual mask
// handles data-dependent holes.
//
// Three structures beyond straight-line code are handled:
//
//   * A loop the kernel itself carries (for example, a streaming column loop)
//     is interchanged with the strip loop: strips go outside, the kernel loop
//     inside, and its tensor iter_args ride along at strip type.  Loops with
//     stores or nesting are rejected because they require stronger dependence
//     analysis.
//
//   * A 2-D block keeps only its innermost axis vectorised.  The outer axis
//     becomes a plain scalar loop over rows, so a mask conjunct that is a
//     prefix along the outer axis folds into that loop's trip count exactly
//     as an inner one folds into evl.  Any value constant along the inner
//     axis is not a vector at all: at a given row it is one scalar,
//     broadcast into the strip.
//
//   * A reduction ends a stage.  Its operand cannot stay live across the
//     reduction once the block is strip-mined -- one strip's values are gone
//     by the time the next runs -- so the computation is split into one strip
//     loop per stage and later stages recompute what they need.  That is the
//     usual multi-pass shape of softmax and layer norm, and it is the only
//     way to keep the register footprint independent of BLOCK.
namespace {

struct PrefixConjunct {
  // Active while lower + lane <pred> upper; lower is contiguous along the
  // lane axis and upper is constant along it, witnessed at lane 0.
  Value lower;
  Value upper;
  bool isSigned;
};

// A reduction lowered to a strip-carried vector accumulator plus one
// horizontal combine after the loop.
struct Reduction {
  triton::ReduceOp op;
  vector::CombiningKind kind;
  Operation *combine; // the single op in the reduce region
};

// Owning boundary between block-domain analysis and IR materialization.
// The plan deliberately describes the logical domain separately from the
// runtime tile: BLOCK remains in `shape`, while `scalableFactor * vscale`
// determines how much of that domain one generated loop iteration consumes.
// Prefix bounds, residual masks, per-row values, and stage membership are all
// proven before the plan is created; materialization only consumes decisions
// recorded here and never queries AxisInfo itself.
struct ScalableBlockPlan {
  SmallVector<int64_t> shape;
  int64_t scalableFactor;
  unsigned numStages;
  SmallVector<Operation *> memoryOps;
  SmallVector<Operation *> scalarStores;
  SmallVector<Reduction> reductions;
  DenseMap<Operation *, SmallVector<Value>> residualConjuncts;
  DenseMap<unsigned, SmallVector<PrefixConjunct>> foldedBounds;
  DenseMap<unsigned, SmallVector<unsigned>> stageReductions;
  DenseMap<unsigned, SmallVector<Operation *>> stageStores;
  DenseSet<Value> perRowValues;

  unsigned innerAxis() const { return shape.size() - 1; }
  int64_t innerExtent() const { return shape.back(); }
  bool isRank2() const { return shape.size() == 2; }

  bool isBlockTensor(Type type) const {
    auto tensorTy = dyn_cast<RankedTensorType>(type);
    return tensorTy && tensorTy.hasStaticShape() &&
           tensorTy.getShape() == ArrayRef<int64_t>(shape);
  }

  bool isRowTensor(Type type) const {
    auto tensorTy = dyn_cast<RankedTensorType>(type);
    return isRank2() && tensorTy && tensorTy.getRank() == 1 &&
           tensorTy.hasStaticShape() && tensorTy.getShape()[0] == shape[0];
  }

  bool isPerRowValue(Value value) const { return perRowValues.contains(value); }

  VectorType stripType(Type tensorType) const {
    return VectorType::get({scalableFactor},
                           cast<RankedTensorType>(tensorType).getElementType(),
                           {true});
  }

  LogicalResult verify() const {
    if (shape.empty() || shape.size() > 2 || scalableFactor <= 0 ||
        numStages == 0)
      return failure();
    for (const auto &entry : stageReductions) {
      if (entry.first >= numStages)
        return failure();
      for (unsigned index : entry.second)
        if (index >= reductions.size())
          return failure();
    }
    for (const auto &entry : stageStores)
      if (entry.first >= numStages)
        return failure();
    return success();
  }
};

// Per-iteration values produced by scalable tiling and consumed by all
// operation vectorizers.  Keeping these explicit avoids hidden coupling
// through mutable "current strip" fields on the materializer.
struct ScalableTileContext {
  Value offset;
  Value offsetI64;
  Value evl;
};

static Attribute neutralAttr(Builder &builder, vector::CombiningKind kind,
                             Type elemTy) {
  using CK = vector::CombiningKind;
  unsigned bits = elemTy.getIntOrFloatBitWidth();
  if (auto floatTy = dyn_cast<FloatType>(elemTy)) {
    const llvm::fltSemantics &sem = floatTy.getFloatSemantics();
    switch (kind) {
    case CK::ADD:
      return builder.getFloatAttr(elemTy, APFloat::getZero(sem));
    case CK::MUL:
      return builder.getFloatAttr(elemTy, APFloat(sem, 1));
    case CK::MAXNUMF:
    case CK::MAXIMUMF:
      return builder.getFloatAttr(elemTy, APFloat::getInf(sem, true));
    default:
      return builder.getFloatAttr(elemTy, APFloat::getInf(sem, false));
    }
  }
  switch (kind) {
  case CK::MUL:
    return builder.getIntegerAttr(elemTy, 1);
  case CK::AND:
    return builder.getIntegerAttr(elemTy, APInt::getAllOnes(bits));
  case CK::MAXSI:
    return builder.getIntegerAttr(elemTy, APInt::getSignedMinValue(bits));
  case CK::MINSI:
    return builder.getIntegerAttr(elemTy, APInt::getSignedMaxValue(bits));
  case CK::MINUI:
    return builder.getIntegerAttr(elemTy, APInt::getMaxValue(bits));
  default:
    return builder.getIntegerAttr(elemTy, 0);
  }
}

class ScalableVectorizationAnalysis {
public:
  ScalableVectorizationAnalysis(triton::FuncOp func,
                                ModuleAxisInfoAnalysis &axisAnalysis,
                                int64_t minElements, bool foldPrefixMask)
      : func(func), axisAnalysis(axisAnalysis), minElements(minElements),
        foldPrefixMask(foldPrefixMask), rewriter(func.getContext()) {}

  // Failure means the function must stay on the fixed-width pipeline.  On
  // success every lowering decision is captured by the returned owning plan.
  FailureOr<ScalableBlockPlan> run() {
    if (failed(analyze()))
      return failure();
    ScalableBlockPlan plan = buildPlan();
    assert(succeeded(plan.verify()) && "analysis produced an invalid plan");
    return plan;
  }

private:
  //===--------------------------------------------------------------------===//
  // Gate: decide convertibility from analysis facts only.
  //===--------------------------------------------------------------------===//

  static bool isTensor(Type type) { return isa<RankedTensorType>(type); }

  static bool hasTensorEdge(Operation *op) {
    return llvm::any_of(op->getOperandTypes(), isTensor) ||
           llvm::any_of(op->getResultTypes(), isTensor);
  }

  // Integer division can trap on lanes whose inputs are past-the-end garbage,
  // so it may not run unpredicated over a partial strip.
  static bool isTrappingElementwise(Operation *op) {
    return isa<arith::DivSIOp, arith::DivUIOp, arith::RemSIOp, arith::RemUIOp,
               arith::CeilDivSIOp, arith::CeilDivUIOp, arith::FloorDivSIOp>(op);
  }

  // The vectorised axis is the innermost one; `shape` is the whole block.
  int64_t innerExtent() const { return shape.back(); }
  unsigned innerAxis() const { return shape.size() - 1; }
  bool isRank2() const { return shape.size() == 2; }

  bool isBlockTensor(Type type) {
    auto tensorTy = dyn_cast<RankedTensorType>(type);
    return tensorTy && tensorTy.hasStaticShape() &&
           tensorTy.getShape() == ArrayRef<int64_t>(shape);
  }

  // In a rank-2 kernel a rank-1 tensor is one value per row, reached through
  // expand_dims; it is never materialised as a vector.
  bool isRowTensor(Type type) {
    auto tensorTy = dyn_cast<RankedTensorType>(type);
    return isRank2() && tensorTy && tensorTy.getRank() == 1 &&
           tensorTy.hasStaticShape() && tensorTy.getShape()[0] == shape[0];
  }

  // Constant along the vectorised axis, so at a fixed row it is a scalar.
  bool isPerRowValue(Value value) {
    if (isRowTensor(value.getType()))
      return true;
    if (!isRank2() || !isBlockTensor(value.getType()))
      return false;
    AxisInfo *info = axisAnalysis.getAxisInfo(value);
    return info && info->getConstancy().size() == shape.size() &&
           info->getConstancy(innerAxis()) == innerExtent();
  }

  // A pointer tensor is consumed through its lane-0 witness plus contiguity,
  // never materialised as a vector, so it may only reach memory ops (possibly
  // through more pointer arithmetic).
  bool pointerUsesAreAddressOnly(Value value) {
    return llvm::all_of(value.getUsers(), [&](Operation *user) {
      if (auto load = dyn_cast<triton::LoadOp>(user))
        return load.getPtr() == value;
      if (auto store = dyn_cast<triton::StoreOp>(user))
        return store.getPtr() == value;
      if (isa<triton::AddPtrOp, triton::SplatOp>(user))
        return llvm::all_of(user->getResults(), [&](Value r) {
          return pointerUsesAreAddressOnly(r);
        });
      return false;
    });
  }

  bool isContiguousPointer(Value ptr) {
    AxisInfo *info = axisAnalysis.getAxisInfo(ptr);
    return info && info->getContiguity().size() == shape.size() &&
           info->getContiguity(innerAxis()) == innerExtent() &&
           canComputeScalarValue(ptr);
  }

  static bool isSplatConstant(Operation *op) {
    auto dense =
        dyn_cast<DenseElementsAttr>(cast<arith::ConstantOp>(op).getValue());
    return dense && dense.isSplat();
  }

  static int64_t memoryBits(Type tensorTy) {
    Type elemTy = cast<RankedTensorType>(tensorTy).getElementType();
    return elemTy.isIntOrFloat() ? elemTy.getIntOrFloatBitWidth() : 0;
  }

  // Map a reduce region holding a single binary op onto a combining kind, so
  // the horizontal step after the strip loop can use vector.reduction.
  static std::optional<vector::CombiningKind> combiningKind(Operation *op) {
    using CK = vector::CombiningKind;
    return llvm::TypeSwitch<Operation *, std::optional<CK>>(op)
        .Case<arith::AddFOp, arith::AddIOp>([](auto) { return CK::ADD; })
        .Case<arith::MulFOp, arith::MulIOp>([](auto) { return CK::MUL; })
        .Case<arith::AndIOp>([](auto) { return CK::AND; })
        .Case<arith::OrIOp>([](auto) { return CK::OR; })
        .Case<arith::XOrIOp>([](auto) { return CK::XOR; })
        .Case<arith::MaxNumFOp>([](auto) { return CK::MAXNUMF; })
        .Case<arith::MinNumFOp>([](auto) { return CK::MINNUMF; })
        .Case<arith::MaximumFOp>([](auto) { return CK::MAXIMUMF; })
        .Case<arith::MinimumFOp>([](auto) { return CK::MINIMUMF; })
        .Case<arith::MaxSIOp>([](auto) { return CK::MAXSI; })
        .Case<arith::MinSIOp>([](auto) { return CK::MINSI; })
        .Case<arith::MaxUIOp>([](auto) { return CK::MAXUI; })
        .Case<arith::MinUIOp>([](auto) { return CK::MINUI; })
        .Default([](Operation *) { return std::nullopt; });
  }

  LogicalResult analyzeReduce(triton::ReduceOp reduce) {
    if (reduce.getAxis() != innerAxis() || reduce->getNumOperands() != 1 ||
        reduce->getNumResults() != 1)
      return failure();
    // Reducing the vectorised axis leaves one value per row, which is a
    // rank-1 tensor in a rank-2 kernel and a plain scalar in a rank-1 one.
    if (!isBlockTensor(reduce->getOperand(0).getType()))
      return failure();
    Type resultTy = reduce->getResult(0).getType();
    if (isRank2() ? !isRowTensor(resultTy) : isTensor(resultTy))
      return failure();
    Block &body = reduce.getRegion().front();
    // Exactly one combine op plus the terminator, and it must combine the two
    // region arguments; anything else is not a plain associative reduction.
    if (body.getOperations().size() != 2)
      return failure();
    Operation *combine = &body.front();
    auto ret = dyn_cast<triton::ReduceReturnOp>(body.getTerminator());
    if (!ret || ret->getNumOperands() != 1 ||
        ret->getOperand(0) != combine->getResult(0) ||
        combine->getNumOperands() != 2 ||
        !llvm::is_contained(combine->getOperands(), body.getArgument(0)) ||
        !llvm::is_contained(combine->getOperands(), body.getArgument(1)))
      return failure();
    auto kind = combiningKind(combine);
    if (!kind)
      return failure();
    reductions.push_back(Reduction{reduce, *kind, combine});
    return success();
  }

  // `inLoop` is set while walking the body of a kernel-carried loop; a mask
  // conjunct discovered there cannot be hoisted into the strip trip count.
  LogicalResult analyzeRegion(Region &region, bool inLoop) {
    if (region.getBlocks().size() != 1)
      return failure();
    Block &body = region.front();
    for (Value arg : body.getArguments())
      if (isTensor(arg.getType()) && !isBlockTensor(arg.getType()))
        return failure();

    for (Operation &op : body) {
      if (isa<triton::ReturnOp>(op)) {
        if (op.getNumOperands() != 0)
          return failure();
        continue;
      }
      if (auto yield = dyn_cast<scf::YieldOp>(op)) {
        continue;
      }
      if (auto forOp = dyn_cast<scf::ForOp>(op)) {
        // Interchanging this loop with the strip loop reorders its memory
        // effects across lanes.  Loads alone are safe; a store would need a
        // cross-lane dependence proof this pass does not have.
        bool writes = false;
        forOp.getBodyRegion().walk([&](Operation *inner) {
          if (isa<triton::StoreOp>(inner))
            writes = true;
        });
        if (writes || inLoop)
          return failure();
        for (Value result : forOp.getResults())
          if (isTensor(result.getType()) && !isBlockTensor(result.getType()))
            return failure();
        if (failed(analyzeRegion(forOp.getBodyRegion(), /*inLoop=*/true)))
          return failure();
        continue;
      }
      if (!hasTensorEdge(&op)) {
        // Scalar ops stay in place; anything with a side effect would be
        // reordered relative to the strip loops, so require purity.  A scalar
        // store is the one exception: it is how a reduction's result leaves
        // the kernel, and it is moved after the loops during conversion.
        if (isa<triton::StoreOp>(op)) {
          scalarStores.push_back(&op);
          continue;
        }
        if (!isMemoryEffectFree(&op))
          return failure();
        continue;
      }
      if (auto load = dyn_cast<triton::LoadOp>(&op)) {
        if (!isBlockTensor(load.getType()))
          return failure();
        if (!isContiguousPointer(load.getPtr()))
          return failure();
        if (load.getOther() && !canComputeScalarValue(load.getOther()))
          return failure();
        memoryOps.push_back(&op);
        widestBits = std::max(widestBits, memoryBits(load.getType()));
        continue;
      }
      if (auto store = dyn_cast<triton::StoreOp>(&op)) {
        if (!isBlockTensor(store.getValue().getType()))
          return failure();
        if (!isContiguousPointer(store.getPtr()))
          return failure();
        memoryOps.push_back(&op);
        widestBits =
            std::max(widestBits, memoryBits(store.getValue().getType()));
        numStores++;
        continue;
      }
      if (auto reduce = dyn_cast<triton::ReduceOp>(&op)) {
        if (inLoop || failed(analyzeReduce(reduce)))
          return failure();
        widestBits =
            std::max(widestBits, memoryBits(reduce->getOperand(0).getType()));
        continue;
      }
      if (isa<triton::SplatOp, triton::MakeRangeOp, triton::ExpandDimsOp,
              triton::BroadcastOp>(&op) ||
          (isa<arith::ConstantOp>(&op) && isSplatConstant(&op))) {
        // These build the block from lower-rank pieces, so their results may
        // legitimately be narrower than the block itself.
        if (!llvm::all_of(op.getResultTypes(), [&](Type t) {
              auto tensorTy = dyn_cast<RankedTensorType>(t);
              return tensorTy && tensorTy.hasStaticShape() &&
                     tensorTy.getRank() <= (int64_t)shape.size();
            }))
          return failure();
        continue;
      }
      if (isa<triton::AddPtrOp>(&op)) {
        Type type = op.getResult(0).getType();
        if ((!isBlockTensor(type) && !isRowTensor(type)) ||
            !pointerUsesAreAddressOnly(op.getResult(0)))
          return failure();
        continue;
      }
      if (op.hasTrait<OpTrait::Elementwise>() && !isTrappingElementwise(&op)) {
        auto ok = [&](Type type) {
          return isBlockTensor(type) || isRowTensor(type);
        };
        for (Type type : op.getOperandTypes())
          if (isTensor(type) && !ok(type))
            return failure();
        for (Type type : op.getResultTypes())
          if (!ok(type))
            return failure();
        continue;
      }
      return failure();
    }
    return success();
  }

  // Scalar stores are only movable when they publish a reduction after all
  // tensor work.  Accepting an arbitrary scalar store would require alias
  // analysis: moving `store x[0]` past a strip that loads x changes the value
  // observed by that load.
  bool isReductionDerived(Value value, DenseSet<Value> &visited) {
    if (!visited.insert(value).second)
      return false;
    if (llvm::any_of(reductions, [&](const Reduction &r) {
          return r.op->getResult(0) == value;
        }))
      return true;
    Operation *def = value.getDefiningOp();
    if (!def || hasTensorEdge(def) || !isMemoryEffectFree(def))
      return false;
    return llvm::any_of(def->getOperands(), [&](Value operand) {
      return isReductionDerived(operand, visited);
    });
  }

  LogicalResult validateScalarStores() {
    Block &top = func.getBody().front();
    for (Operation *op : scalarStores) {
      auto store = cast<triton::StoreOp>(op);
      DenseSet<Value> visited;
      if (op->getBlock() != &top ||
          !isReductionDerived(store.getValue(), visited))
        return failure();
      for (Operation *following = op->getNextNode(); following;
           following = following->getNextNode())
        if (hasTensorEdge(following) || isa<scf::ForOp>(following))
          return failure();
    }
    return success();
  }

  LogicalResult analyze() {
    if (minElements <= 0 || func.getBody().getBlocks().size() != 1)
      return failure();
    Block &body = func.getBody().front();
    for (Value arg : body.getArguments())
      if (isTensor(arg.getType()))
        return failure();

    // Establish the block shape from the largest tensor in the kernel.  Rank
    // alone is not enough to identify it: expand_dims produces rank-2 shapes
    // like 4x1 on the way to building a 4x16 block, so the element count
    // decides, and a kernel also holds rank-1 per-row values below the block.
    shape.clear();
    int64_t elements = 0;
    func.walk([&](Operation *op) {
      for (Type type : op->getResultTypes()) {
        auto tensorTy = dyn_cast<RankedTensorType>(type);
        if (!tensorTy || !tensorTy.hasStaticShape())
          continue;
        if (tensorTy.getNumElements() > elements) {
          elements = tensorTy.getNumElements();
          shape.assign(tensorTy.getShape().begin(), tensorTy.getShape().end());
        }
      }
    });
    if (shape.empty() || shape.size() > 2)
      return failure();
    // The prefix fold relies on the wrap boundary of the offset type being a
    // multiple of each extent, which only a power of two guarantees.
    for (int64_t extent : shape)
      if (extent < 2 || !llvm::isPowerOf2_64(extent))
        return failure();

    if (failed(analyzeRegion(func.getBody(), /*inLoop=*/false)))
      return failure();
    if ((numStores == 0 && reductions.empty()) || widestBits == 0 ||
        widestBits > 64)
      return failure();
    if (failed(validateScalarStores()))
      return failure();

    laneCount = std::max<int64_t>(1, minElements * 32 / widestBits);
    decomposeMasks();
    assignStages();
    return success();
  }

  //===--------------------------------------------------------------------===//
  // Mask decomposition: prefix conjuncts fold into the trip count, the rest
  // stay as a mask vector.
  //===--------------------------------------------------------------------===//

  static void flatten(Value mask, SmallVectorImpl<Value> &conjuncts) {
    if (!mask)
      return;
    if (auto andOp = mask.getDefiningOp<arith::AndIOp>()) {
      flatten(andOp.getLhs(), conjuncts);
      flatten(andOp.getRhs(), conjuncts);
      return;
    }
    conjuncts.push_back(mask);
  }

  static Value maskOf(Operation *op) {
    if (auto load = dyn_cast<triton::LoadOp>(op))
      return load.getMask();
    return cast<triton::StoreOp>(op).getMask();
  }

  // Return the scalar attribute represented by a scalar constant or a
  // tensor splat.  Attribute equality is deliberately exact: signed zero and
  // NaN payloads must not be silently treated as a reduction identity.
  static Attribute splatValue(Value value) {
    Operation *def = value.getDefiningOp();
    if (!def)
      return {};
    if (auto constant = dyn_cast<arith::ConstantOp>(def)) {
      Attribute attr = constant.getValue();
      if (auto dense = dyn_cast<DenseElementsAttr>(attr))
        return dense.isSplat() ? dense.getSplatValue<Attribute>() : Attribute();
      return attr;
    }
    if (auto splat = dyn_cast<triton::SplatOp>(def))
      return splatValue(splat.getSrc());
    if (auto broadcast = dyn_cast<triton::BroadcastOp>(def))
      return splatValue(broadcast.getSrc());
    if (auto expand = dyn_cast<triton::ExpandDimsOp>(def))
      return splatValue(expand.getSrc());
    return {};
  }

  // Folding a mask removes its inactive lanes from the logical reduction.
  // That is equivalent only when every removed lane already contributes the
  // exact combining identity.  Start with the useful, readily-proven case:
  // a reduction directly consuming a masked load whose `other` is neutral.
  // More elementwise expressions can be admitted later by an inactive-value
  // lattice; unknown cases must keep the mask residual.
  bool foldPreservesReductions(Value conjunct) {
    for (const Reduction &reduction : reductions) {
      auto load = reduction.op->getOperand(0).getDefiningOp<triton::LoadOp>();
      if (!load ||
          !llvm::is_contained(conjuncts.lookup(load.getOperation()),
                              conjunct) ||
          !load.getOther())
        return false;
      Type elemTy = cast<RankedTensorType>(load.getType()).getElementType();
      Attribute inactive = splatValue(load.getOther());
      if (!inactive ||
          inactive != neutralAttr(rewriter, reduction.kind, elemTy))
        return false;
    }
    return true;
  }

  // Shortening the trip count disables the tail lanes for every op in every
  // strip loop at once, so a conjunct may only migrate there when it guards
  // *all* of them.  An unmasked memory op therefore blocks folding entirely,
  // which falls out of the intersection: its conjunct set is empty.
  void decomposeMasks() {
    for (Operation *op : memoryOps)
      flatten(maskOf(op), conjuncts[op]);

    if (foldPrefixMask) {
      bool first = true;
      SmallVector<Value> shared;
      for (Operation *op : memoryOps) {
        SmallVector<Value> prefixes;
        for (Value conjunct : conjuncts[op])
          if (foldableAxis(conjunct) && foldPreservesReductions(conjunct))
            prefixes.push_back(conjunct);
        if (first) {
          shared = std::move(prefixes);
          first = false;
          continue;
        }
        llvm::erase_if(shared, [&](Value candidate) {
          return !llvm::is_contained(prefixes, candidate);
        });
      }
      for (Value conjunct : shared) {
        unsigned axis = *foldableAxis(conjunct);
        foldedConjuncts[axis].push_back(*matchPrefixConjunct(conjunct, axis));
      }
      foldedValues.insert_range(shared);
    }

    for (Operation *op : memoryOps) {
      SmallVector<Value> &residual = residualConjuncts[op];
      for (Value conjunct : conjuncts[op])
        if (!foldedValues.contains(conjunct))
          residual.push_back(conjunct);
    }
  }

  // Which axis, if any, a comparison keeps an initial run of alive along.
  // Along the innermost axis that run becomes evl; along the outer axis of a
  // rank-2 block it becomes the row loop's trip count.  Both are the same
  // fold, applied to the loop that walks that axis.
  std::optional<PrefixConjunct> matchPrefixConjunct(Value conjunct,
                                                    unsigned axis) {
    auto cmp = conjunct.getDefiningOp<arith::CmpIOp>();
    // Each trip count is computed once, outside the loop it bounds, so a
    // bound that varies with a kernel-carried loop cannot move there.
    if (!cmp || cmp->getBlock() != &func.getBody().front())
      return std::nullopt;
    Value lower, upper;
    bool isSigned;
    switch (cmp.getPredicate()) {
    case arith::CmpIPredicate::slt:
    case arith::CmpIPredicate::ult:
      lower = cmp.getLhs();
      upper = cmp.getRhs();
      isSigned = cmp.getPredicate() == arith::CmpIPredicate::slt;
      break;
    case arith::CmpIPredicate::sgt:
    case arith::CmpIPredicate::ugt:
      lower = cmp.getRhs();
      upper = cmp.getLhs();
      isSigned = cmp.getPredicate() == arith::CmpIPredicate::sgt;
      break;
    default:
      return std::nullopt;
    }
    AxisInfo *lowerInfo = axisAnalysis.getAxisInfo(lower);
    AxisInfo *upperInfo = axisAnalysis.getAxisInfo(upper);
    if (!lowerInfo || !upperInfo ||
        lowerInfo->getContiguity().size() != shape.size() ||
        upperInfo->getConstancy().size() != shape.size())
      return std::nullopt;
    // Ascending along `axis` and flat along every other one: without the
    // latter the condition is not a property of that axis alone, and folding
    // it into that axis's loop would disable lanes it should not.
    for (unsigned dim = 0; dim < shape.size(); ++dim) {
      if (dim == axis) {
        if (lowerInfo->getContiguity(dim) != shape[dim] ||
            upperInfo->getConstancy(dim) != shape[dim])
          return std::nullopt;
      } else if (lowerInfo->getConstancy(dim) != shape[dim] ||
                 upperInfo->getConstancy(dim) != shape[dim]) {
        return std::nullopt;
      }
    }
    if (!canComputeScalarValue(lower) || !canComputeScalarValue(upper))
      return std::nullopt;
    return PrefixConjunct{lower, upper, isSigned};
  }

  // A conjunct folds into whichever axis's loop it bounds, if any.
  std::optional<unsigned> foldableAxis(Value conjunct) {
    for (unsigned axis = 0; axis < shape.size(); ++axis)
      if (matchPrefixConjunct(conjunct, axis))
        return axis;
    return std::nullopt;
  }

  //===--------------------------------------------------------------------===//
  // Stages: a reduction consumes a whole strip loop's worth of values, so
  // anything downstream of it belongs to a later pass over the data.
  //===--------------------------------------------------------------------===//

  unsigned stageOf(Value value) {
    if (auto it = stages.find(value); it != stages.end())
      return it->second;
    Operation *def = value.getDefiningOp();
    unsigned stage = 0;
    if (def) {
      if (auto reduce = dyn_cast<triton::ReduceOp>(def)) {
        // The scalar is only available once the pass producing it has run.
        stage = stageOf(reduce->getOperand(0)) + 1;
      } else {
        for (Value operand : def->getOperands())
          stage = std::max(stage, stageOf(operand));
        // A kernel-carried loop's results depend on everything in its body.
        if (auto forOp = dyn_cast<scf::ForOp>(def))
          forOp.getBodyRegion().walk([&](Operation *inner) {
            for (Value operand : inner->getOperands())
              if (operand.getParentRegion() != &forOp.getBodyRegion())
                stage = std::max(stage, stageOf(operand));
          });
      }
    }
    stages[value] = stage;
    return stage;
  }

  void assignStages() {
    for (Reduction &reduction : reductions) {
      unsigned stage = stageOf(reduction.op->getOperand(0));
      stageReductions[stage].push_back(&reduction);
      numStages = std::max(numStages, stage + 1);
    }
    for (Operation *op : memoryOps) {
      if (!isa<triton::StoreOp>(op))
        continue;
      unsigned stage = stageOf(cast<triton::StoreOp>(op).getValue());
      // A store's guard can also come from a later stage than its value.
      for (Value conjunct : conjuncts[op])
        stage = std::max(stage, stageOf(conjunct));
      stageStores[stage].push_back(op);
      numStages = std::max(numStages, stage + 1);
    }
  }

  ScalableBlockPlan buildPlan() {
    ScalableBlockPlan plan;
    plan.shape = shape;
    plan.scalableFactor = laneCount;
    plan.numStages = numStages;
    plan.memoryOps = memoryOps;
    plan.scalarStores = scalarStores;
    plan.reductions = reductions;
    plan.residualConjuncts = residualConjuncts;
    plan.foldedBounds = foldedConjuncts;
    plan.stageStores = stageStores;

    for (const auto &entry : stageReductions) {
      SmallVector<unsigned> &indices = plan.stageReductions[entry.first];
      for (const Reduction *reduction : entry.second)
        indices.push_back(reduction - reductions.data());
    }

    func.walk([&](Operation *op) {
      for (Value result : op->getResults())
        if (isPerRowValue(result))
          plan.perRowValues.insert(result);
    });
    return plan;
  }

  triton::FuncOp func;
  ModuleAxisInfoAnalysis &axisAnalysis;
  int64_t minElements;
  bool foldPrefixMask;
  PatternRewriter rewriter;

  SmallVector<int64_t> shape;
  int64_t laneCount = 0;
  int64_t widestBits = 0;
  unsigned numStores = 0;
  unsigned numStages = 0;
  SmallVector<Operation *> memoryOps;
  SmallVector<Operation *> scalarStores;
  SmallVector<Reduction> reductions;
  DenseMap<Operation *, SmallVector<Value>> conjuncts;
  DenseMap<Operation *, SmallVector<Value>> residualConjuncts;
  DenseMap<unsigned, SmallVector<PrefixConjunct>> foldedConjuncts;
  DenseSet<Value> foldedValues;
  DenseMap<Value, unsigned> stages;
  DenseMap<unsigned, SmallVector<Reduction *>> stageReductions;
  DenseMap<unsigned, SmallVector<Operation *>> stageStores;
};

class ScalableTileRewriter {
public:
  ScalableTileRewriter(triton::FuncOp func, const ScalableBlockPlan &plan)
      : func(func), plan(plan), rewriter(func.getContext()) {}

  void run() { convert(); }

private:
  static bool isTensor(Type type) { return isa<RankedTensorType>(type); }

  static bool hasTensorEdge(Operation *op) {
    return llvm::any_of(op->getOperandTypes(), isTensor) ||
           llvm::any_of(op->getResultTypes(), isTensor);
  }

  //===--------------------------------------------------------------------===//
  // Scalable-tile materialization.
  //===--------------------------------------------------------------------===//

  // The scalar this value holds at element (row, 0) -- or (0) in a rank-1
  // kernel, where there is no row loop and the constant index folds away.
  Value lane0(Value tensor) {
    auto tensorTy = cast<RankedTensorType>(tensor.getType());
    if (!plan.isRank2()) {
      static constexpr int64_t zero[1] = {0};
      return computeScalarValue(tensor.getDefiningOp(), tensor,
                                ArrayRef<int64_t>(zero), rewriter);
    }
    // A rank-1 value inside a rank-2 kernel is indexed by row alone; it only
    // ever reaches here through expand_dims, which strips the inner index.
    SmallVector<Value> indices{rowIndex};
    if (tensorTy.getRank() == 2)
      indices.push_back(
          arith::ConstantIndexOp::create(rewriter, tensor.getLoc(), 0));
    return computeScalarValue(tensor.getDefiningOp(), tensor,
                              ValueRange(indices), rewriter);
  }

  VectorType stripType(Type tensorTy) { return plan.stripType(tensorTy); }

  Value widen(Location loc, Value scalar, bool isSigned) {
    Type i64 = rewriter.getI64Type();
    Type type = scalar.getType();
    if (type == i64)
      return scalar;
    if (type.isIndex())
      return arith::IndexCastOp::create(rewriter, loc, i64, scalar);
    if (isSigned)
      return arith::ExtSIOp::create(rewriter, loc, i64, scalar);
    return arith::ExtUIOp::create(rewriter, loc, i64, scalar);
  }

  // count = min over folded conjuncts of clamp(upper - lower, 0, BLOCK), in
  // 64-bit arithmetic so a block base that wrapped the offset type cannot turn
  // the subtraction into a bogus (even negative) trip count.
  Value emitTripCount(Location loc, unsigned axis) {
    Type i64 = rewriter.getI64Type();
    Value blockConst = arith::ConstantOp::create(
        rewriter, loc, i64, rewriter.getI64IntegerAttr(plan.shape[axis]));
    Value zero = arith::ConstantOp::create(rewriter, loc, i64,
                                           rewriter.getI64IntegerAttr(0));
    Value count = blockConst;
    for (const PrefixConjunct &conjunct : plan.foldedBounds.lookup(axis)) {
      Value lower = widen(loc, lane0(conjunct.lower), conjunct.isSigned);
      Value upper = widen(loc, lane0(conjunct.upper), conjunct.isSigned);
      Value diff = arith::SubIOp::create(rewriter, loc, upper, lower);
      Value nonNegative = arith::MaxSIOp::create(rewriter, loc, diff, zero);
      Value capped =
          arith::MinSIOp::create(rewriter, loc, nonNegative, blockConst);
      count = arith::MinSIOp::create(rewriter, loc, count, capped);
    }
    return arith::IndexCastOp::create(rewriter, loc, rewriter.getIndexType(),
                                      count);
  }

  void convert() {
    Block &body = func.getBody().front();
    Location loc = func.getLoc();

    // Collect the tensor cone up front; conversion appends new ops and must
    // not revisit them.  Nested ops are erased with their parent loop.
    SmallVector<Operation *> cone;
    for (Operation &op : body)
      if (hasTensorEdge(&op) || isa<scf::ForOp>(op))
        cone.push_back(&op);

    rewriter.setInsertionPoint(body.getTerminator());
    Value zero = arith::ConstantIndexOp::create(rewriter, loc, 0);
    Value lanes =
        arith::ConstantIndexOp::create(rewriter, loc, plan.scalableFactor);
    Value vscale = vector::VectorScaleOp::create(rewriter, loc);
    Value width = arith::MulIOp::create(rewriter, loc, lanes, vscale);

    // Both trip counts are computed before the row loop.  The row bound is
    // witnessed at row 0, and an inner bound is constant along rows by
    // construction (matchPrefixConjunct requires it), so neither depends on
    // the row actually being walked.
    rowIndex = zero;
    Value innerCount = emitTripCount(loc, plan.innerAxis());

    if (plan.isRank2()) {
      // The outer axis is not vectorised at all: it becomes a scalar loop, and
      // a prefix conjunct along it shortens that loop exactly as an inner one
      // shortens evl.
      Value rows = emitTripCount(loc, 0);
      Value one = arith::ConstantIndexOp::create(rewriter, loc, 1);
      auto rowLoop = scf::ForOp::create(rewriter, loc, zero, rows, one);
      rewriter.setInsertionPointToStart(rowLoop.getBody());
      rowIndex = rowLoop.getInductionVar();
    }
    emitRow(loc, innerCount, zero, width);

    // Scalar stores were left in place and may now read a reduction result
    // defined by one of the loops above, so move them past everything.
    for (Operation *op : plan.scalarStores)
      op->moveBefore(body.getTerminator());

    for (Operation *op : llvm::reverse(cone))
      rewriter.eraseOp(op);
  }

  // Everything one row needs: the pointer witnesses at (row, 0), then one
  // strip loop per stage.  In a rank-1 kernel this runs once, unwrapped.
  void emitRow(Location loc, Value count, Value zero, Value width) {
    basePointers.clear();
    scalarReplacements.clear();
    for (Operation *op : plan.memoryOps) {
      if (op->getBlock() != &func.getBody().front())
        continue;
      Value ptr = isa<triton::LoadOp>(op) ? cast<triton::LoadOp>(op).getPtr()
                                          : cast<triton::StoreOp>(op).getPtr();
      if (!basePointers.count(ptr))
        basePointers[ptr] = lane0(ptr);
    }

    // Values a later stage needs are recomputed there rather than kept live,
    // which is what keeps the register footprint independent of the block.
    for (unsigned stage = 0; stage < plan.numStages; ++stage)
      emitStage(loc, stage, count, zero, width);
  }

  void emitStage(Location loc, unsigned stage, Value count, Value zero,
                 Value width) {
    ArrayRef<unsigned> reduce = plan.stageReductions.lookup(stage);
    ArrayRef<Operation *> stores = plan.stageStores.lookup(stage);
    if (reduce.empty() && stores.empty())
      return;

    // Each reduction rides the loop as a vector accumulator seeded with its
    // neutral element; the horizontal step happens once, after the loop.
    SmallVector<Value> inits;
    SmallVector<Value> neutrals;
    for (unsigned reductionIndex : reduce) {
      const Reduction &reduction = plan.reductions[reductionIndex];
      VectorType vecTy = stripType(reduction.op->getOperand(0).getType());
      Value neutral = arith::ConstantOp::create(
          rewriter, loc, vecTy,
          SplatElementsAttr::get(vecTy, neutralAttr(rewriter, reduction.kind,
                                                    vecTy.getElementType())));
      neutrals.push_back(neutral);
      inits.push_back(neutral);
    }

    auto loop = scf::ForOp::create(rewriter, loc, zero, count, width, inits);
    rewriter.setInsertionPointToStart(loop.getBody());
    Value local = loop.getInductionVar();
    Value tail = arith::SubIOp::create(rewriter, loc, count, local);
    Value evlIndex = arith::MinUIOp::create(rewriter, loc, tail, width);
    ScalableTileContext tile{
        local,
        arith::IndexCastOp::create(rewriter, loc, rewriter.getI64Type(), local),
        arith::IndexCastOp::create(rewriter, loc, rewriter.getI32Type(),
                                   evlIndex)};
    stripValues.clear();

    for (Operation *op : stores)
      emitStore(cast<triton::StoreOp>(op), tile);

    SmallVector<Value> yields;
    for (auto [index, reductionIndex] : llvm::enumerate(reduce)) {
      const Reduction &reduction = plan.reductions[reductionIndex];
      Value operand = strip(reduction.op->getOperand(0), tile);
      // Lanes at or beyond evl hold undefined data.  A store drops them under
      // the same evl, but an accumulator would keep them, so substitute the
      // neutral element here instead of building a lane-index vector.
      Value safe = VpMergeOp::create(rewriter, loc, operand.getType(), operand,
                                     neutrals[index], tile.evl, Value());
      Value carried = loop.getRegionIterArg(index);
      IRMapping mapping;
      mapping.map(reduction.combine->getOperand(0), carried);
      mapping.map(reduction.combine->getOperand(1), safe);
      Operation *combined = rewriter.clone(*reduction.combine, mapping);
      combined->getResult(0).setType(operand.getType());
      yields.push_back(combined->getResult(0));
    }
    // scf.for's builder supplies an empty terminator when there are no
    // iter_args; only a loop carrying accumulators needs one written here.
    if (!yields.empty())
      scf::YieldOp::create(rewriter, loc, yields);

    rewriter.setInsertionPointAfter(loop);
    for (auto [index, reductionIndex] : llvm::enumerate(reduce)) {
      const Reduction &reduction = plan.reductions[reductionIndex];
      Value horizontal = vector::ReductionOp::create(
          rewriter, loc, reduction.kind, loop.getResult(index));
      // In a rank-2 kernel the reduction produces one value per row, so its
      // result stays a tensor in the original IR and only the per-row scalar
      // recorded here is meaningful; a rank-1 kernel's result is already
      // scalar and any surviving scalar user can be repointed directly.
      scalarReplacements[reduction.op->getResult(0)] = horizontal;
      if (!isTensor(reduction.op->getResult(0).getType()))
        rewriter.replaceAllUsesExcept(reduction.op->getResult(0), horizontal,
                                      reduction.op);
    }
  }

  Value shiftedBase(Location loc, Value ptr, const ScalableTileContext &tile) {
    Value base = basePointers.lookup(ptr);
    if (!base) {
      // A pointer built inside a kernel-carried loop is not loop-invariant, so
      // its witness has to be recomputed where it is used.
      base = lane0(ptr);
    }
    return triton::AddPtrOp::create(rewriter, loc, base.getType(), base,
                                    tile.offsetI64)
        .getResult();
  }

  // The conjunction of this op's guards that the trip count could not absorb,
  // at strip type.  Null when the fold consumed the whole mask.
  Value residualMask(Location loc, Operation *op,
                     const ScalableTileContext &tile) {
    ArrayRef<Value> residual = plan.residualConjuncts.lookup(op);
    if (residual.empty())
      return Value();
    Value mask = strip(residual.front(), tile);
    for (Value conjunct : residual.drop_front())
      mask = arith::AndIOp::create(rewriter, loc, mask, strip(conjunct, tile));
    return mask;
  }

  void emitStore(triton::StoreOp store, const ScalableTileContext &tile) {
    Location loc = store.getLoc();
    Value value = strip(store.getValue(), tile);
    Value mask = residualMask(loc, store, tile);
    VpStoreOp::create(rewriter, loc, value,
                      shiftedBase(loc, store.getPtr(), tile), tile.evl, mask);
  }

  Value emitLoad(triton::LoadOp load, const ScalableTileContext &tile) {
    Location loc = load.getLoc();
    Value mask = residualMask(loc, load, tile);
    Value value =
        VpLoadOp::create(rewriter, loc, stripType(load.getType()),
                         shiftedBase(loc, load.getPtr(), tile), tile.evl, mask);
    // Lanes the residual mask disables must read as `other`; lanes past evl
    // are garbage but provably unobserved, since every store and every
    // accumulator is capped by the same evl.
    if (mask && load.getOther()) {
      Value other = vector::BroadcastOp::create(
          rewriter, loc, stripType(load.getType()), lane0(load.getOther()));
      value = arith::SelectOp::create(rewriter, loc, mask, value, other);
    }
    return value;
  }

  // A kernel-carried loop is rebuilt inside the strip loop with its tensor
  // iter_args at strip type: strips outside, kernel loop inside.
  Value emitKernelLoop(scf::ForOp forOp, unsigned resultNumber,
                       const ScalableTileContext &tile) {
    Location loc = forOp.getLoc();

    // Strip everything the body uses from outside the loop *before* entering
    // it.  These values are cached, and a mask shared between a load in here
    // and a store out there would otherwise be built inside the loop and then
    // fail to dominate its later use.
    SmallVector<Value> external;
    forOp.getBodyRegion().walk([&](Operation *inner) {
      for (Value operand : inner->getOperands())
        if (isTensor(operand.getType()) &&
            !forOp.getBodyRegion().isAncestor(operand.getParentRegion()))
          external.push_back(operand);
    });
    for (Value value : external)
      strip(value, tile);

    SmallVector<Value> inits;
    for (Value init : forOp.getInitArgs())
      inits.push_back(isTensor(init.getType()) ? strip(init, tile) : init);

    auto inner =
        scf::ForOp::create(rewriter, loc, forOp.getLowerBound(),
                           forOp.getUpperBound(), forOp.getStep(), inits);
    OpBuilder::InsertionGuard guard(rewriter);
    rewriter.setInsertionPointToStart(inner.getBody());

    // Scalar ops in the old body (a row offset built from the induction
    // variable, say) are reached through pointer witnesses rather than through
    // strip(), so they have to survive the old loop's erasure.  Move them into
    // the new body, in order, and repoint the induction variable: the old body
    // is discarded, so redirecting its remaining uses costs nothing.
    SmallVector<Operation *> scalars;
    for (Operation &op : forOp.getBody()->without_terminator())
      if (!hasTensorEdge(&op))
        scalars.push_back(&op);
    for (Operation *op : scalars)
      op->moveBefore(inner.getBody(), inner.getBody()->end());
    rewriter.replaceAllUsesWith(forOp.getInductionVar(),
                                inner.getInductionVar());

    stripValues[forOp.getInductionVar()] = inner.getInductionVar();
    for (auto [outer, replacement] :
         llvm::zip(forOp.getRegionIterArgs(), inner.getRegionIterArgs()))
      stripValues[outer] = replacement;

    auto yield = cast<scf::YieldOp>(forOp.getBody()->getTerminator());
    SmallVector<Value> yields;
    for (Value operand : yield.getOperands())
      yields.push_back(isTensor(operand.getType()) ? strip(operand, tile)
                                                   : operand);
    if (!yields.empty())
      scf::YieldOp::create(rewriter, loc, yields);

    for (auto [index, result] : llvm::enumerate(forOp.getResults()))
      if (isTensor(result.getType()))
        stripValues[result] = inner.getResult(index);
    return inner.getResult(resultNumber);
  }

  // The scalar a per-row value holds at the current row.  Reductions and
  // expand_dims are followed structurally because the ops they came from are
  // gone (a reduction) or rank-changing (expand_dims); anything else is asked
  // of the witness machinery directly.
  Value perRowScalar(Value value) {
    if (Value replacement = scalarReplacements.lookup(value))
      return replacement;
    Operation *def = value.getDefiningOp();
    if (auto expand = dyn_cast_or_null<triton::ExpandDimsOp>(def))
      return perRowScalar(expand.getSrc());
    if (auto broadcast = dyn_cast_or_null<triton::BroadcastOp>(def))
      return perRowScalar(broadcast.getSrc());
    return lane0(value);
  }

  Value lowerPerRow(Value tensor) {
    return vector::BroadcastOp::create(rewriter, tensor.getLoc(),
                                       stripType(tensor.getType()),
                                       perRowScalar(tensor));
  }

  Value lowerExpandDims(triton::ExpandDimsOp op,
                        const ScalableTileContext &tile) {
    // The per-row case was handled before dispatch.  Expanding the inner axis
    // does not change the one-dimensional strip representation.
    return strip(op.getSrc(), tile);
  }

  Value lowerBroadcast(triton::BroadcastOp op,
                       const ScalableTileContext &tile) {
    return strip(op.getSrc(), tile);
  }

  Value lowerSplat(triton::SplatOp op) {
    Value src = op.getSrc();
    if (Value replacement = scalarReplacements.lookup(src))
      src = replacement;
    return vector::BroadcastOp::create(rewriter, op.getLoc(),
                                       stripType(op.getType()), src);
  }

  Value lowerConstant(arith::ConstantOp op) {
    auto dense = cast<DenseElementsAttr>(op.getValue());
    VectorType vecTy = stripType(op.getType());
    return arith::ConstantOp::create(
        rewriter, op.getLoc(), vecTy,
        SplatElementsAttr::get(vecTy, dense.getSplatValue<Attribute>()));
  }

  Value lowerElementwise(Operation *op, unsigned resultNumber,
                         const ScalableTileContext &tile) {
    assert(op->hasTrait<OpTrait::Elementwise>() &&
           "analysis admitted a non-elementwise tile operation");
    OperationState state(op->getLoc(), op->getName());
    for (Value operand : op->getOperands()) {
      if (isTensor(operand.getType())) {
        state.addOperands(strip(operand, tile));
      } else if (Value replacement = scalarReplacements.lookup(operand)) {
        state.addOperands(replacement);
      } else {
        state.addOperands(operand);
      }
    }
    for (Type type : op->getResultTypes())
      state.addTypes(stripType(type));
    state.addAttributes(op->getAttrs());
    return rewriter.create(state)->getResult(resultNumber);
  }

  Value strip(Value tensor, const ScalableTileContext &tile) {
    if (Value cached = stripValues.lookup(tensor))
      return cached;
    if (Value replacement = scalarReplacements.lookup(tensor))
      return replacement;
    Operation *def = tensor.getDefiningOp();
    assert(def && "block arguments must be mapped before use");
    unsigned resultNumber = cast<OpResult>(tensor).getResultNumber();
    Value result = plan.isPerRowValue(tensor)
                       ? lowerPerRow(tensor)
                       : llvm::TypeSwitch<Operation *, Value>(def)
                             .Case<triton::ExpandDimsOp>([&](auto op) {
                               return lowerExpandDims(op, tile);
                             })
                             .Case<triton::BroadcastOp>([&](auto op) {
                               return lowerBroadcast(op, tile);
                             })
                             .Case<triton::LoadOp>(
                                 [&](auto op) { return emitLoad(op, tile); })
                             .Case<scf::ForOp>([&](auto op) {
                               return emitKernelLoop(op, resultNumber, tile);
                             })
                             .Case<triton::SplatOp>(
                                 [&](auto op) { return lowerSplat(op); })
                             .Case<triton::MakeRangeOp>([&](auto op) {
                               return emitMakeRange(op, tile);
                             })
                             .Case<arith::ConstantOp>(
                                 [&](auto op) { return lowerConstant(op); })
                             .Default([&](Operation *op) {
                               return lowerElementwise(op, resultNumber, tile);
                             });
    stripValues[tensor] = result;
    return result;
  }

  // Lane j of make_range at this iteration holds start + local + j.
  Value emitMakeRange(triton::MakeRangeOp range,
                      const ScalableTileContext &tile) {
    Location loc = range.getLoc();
    auto indexVecTy =
        VectorType::get({plan.scalableFactor}, rewriter.getIndexType(), {true});
    Value step = vector::StepOp::create(rewriter, loc, indexVecTy);
    Value localSplat =
        vector::BroadcastOp::create(rewriter, loc, indexVecTy, tile.offset);
    Value lanes = arith::AddIOp::create(rewriter, loc, step, localSplat);
    VectorType vecTy = stripType(range.getType());
    Value casted = arith::IndexCastOp::create(rewriter, loc, vecTy, lanes);
    if (range.getStart() == 0)
      return casted;
    Value start = arith::ConstantOp::create(
        rewriter, loc, vecTy,
        SplatElementsAttr::get(
            vecTy,
            rewriter.getIntegerAttr(vecTy.getElementType(), range.getStart())));
    return arith::AddIOp::create(rewriter, loc, casted, start);
  }

  triton::FuncOp func;
  const ScalableBlockPlan &plan;
  PatternRewriter rewriter;

  Value rowIndex;
  DenseMap<Value, Value> basePointers;
  DenseMap<Value, Value> stripValues;
  DenseMap<Value, Value> scalarReplacements;
};

struct ScalableVectorize
    : public triton::cpu::impl::ScalableVectorizeBase<ScalableVectorize> {
  using ScalableVectorizeBase::ScalableVectorizeBase;

  ScalableVectorize(int64_t minElements, bool foldPrefixMask) {
    this->minElements = minElements;
    this->foldPrefixMask = foldPrefixMask;
  }

  void runOnOperation() override {
    ModuleOp mod = getOperation();
    ModuleAxisInfoAnalysis axisAnalysis(mod);
    mod.walk([&](triton::FuncOp func) {
      // Failure only means this function stays on the fixed-width path.
      FailureOr<ScalableBlockPlan> plan =
          ScalableVectorizationAnalysis(func, axisAnalysis, minElements,
                                        foldPrefixMask)
              .run();
      if (succeeded(plan))
        ScalableTileRewriter(func, *plan).run();
    });
  }
};

} // namespace

namespace mlir {
namespace triton {
namespace cpu {

std::unique_ptr<OperationPass<ModuleOp>> createScalableVectorizePass() {
  return std::make_unique<ScalableVectorize>();
}

std::unique_ptr<OperationPass<ModuleOp>>
createScalableVectorizePass(int64_t minElements, bool foldPrefixMask) {
  return std::make_unique<ScalableVectorize>(minElements, foldPrefixMask);
}

} // namespace cpu
} // namespace triton
} // namespace mlir
