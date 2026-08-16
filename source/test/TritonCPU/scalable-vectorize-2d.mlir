// RUN: triton-opt %s --triton-cpu-scalable-vectorize --canonicalize | FileCheck %s
// RUN: triton-opt %s --triton-cpu-scalable-vectorize='fold-prefix-mask=false' --canonicalize | FileCheck %s --check-prefix=NOFOLD

// A 2-D block vectorises its innermost axis only.  The outer axis becomes a
// plain scalar loop over rows, which makes the mask fold fall out per axis:
// `offs_m < M` is a prefix along the rows, so it shortens the row loop, while
// `offs_n < N` is a prefix along the columns, so it becomes evl.  Neither
// survives as a mask register.

// CHECK-LABEL: tt.func public @add2d
// The column bound becomes the strip loop's trip count...
// CHECK:       %[[NCOUNT:.*]] = arith.index_cast %{{.*}} : i64 to index
// ...and the row bound becomes the row loop's.
// CHECK:       %[[MCOUNT:.*]] = arith.index_cast %{{.*}} : i64 to index
// CHECK:       scf.for %[[ROW:.*]] = %{{.*}} to %[[MCOUNT]] step %c1
// Each row's base pointer is a scalar: row * stride, no vector arithmetic.
// CHECK:         %[[ROWI:.*]] = arith.index_castui %[[ROW]] : index to i32
// CHECK:         arith.muli
// CHECK:         tt.addptr
// CHECK:         scf.for %{{.*}} = %{{.*}} to %[[NCOUNT]] step %{{.*}} {
// CHECK:           %[[EVL:.*]] = arith.index_cast %{{.*}} : index to i32
// CHECK:           triton_cpu.vp_load %{{.*}}, %[[EVL]] : <f32>, i32 -> vector<[4]xf32>
// CHECK:           arith.addf %{{.*}} : vector<[4]xf32>
// CHECK:           triton_cpu.vp_store %{{.*}}, %{{.*}}, %[[EVL]]
// CHECK-NOT:       vector<[4]xi1>

// With folding off, both conjuncts come back as mask vectors and the lane
// index has to be built again -- including a broadcast of the row, which the
// folded form never needs because the row loop already selects it.
// NOFOLD-LABEL: tt.func public @add2d
// NOFOLD:       scf.for
// NOFOLD:         scf.for
// NOFOLD:           vector.step
// NOFOLD:           arith.cmpi slt, %{{.*}} : vector<[4]xi32>
// NOFOLD:           triton_cpu.vp_load %{{.*}}, %{{.*}}, %{{.*}} : vector<[4]xi1>
tt.func public @add2d(%x: !tt.ptr<f32>, %y: !tt.ptr<f32>, %o: !tt.ptr<f32>,
                      %sx: i32, %m: i32, %n: i32) {
  %c4 = arith.constant 4 : i32
  %zero = arith.constant dense<0.000000e+00> : tensor<4x16xf32>
  %pid = tt.get_program_id x : i32
  %rowbase = arith.muli %pid, %c4 : i32
  %rows = tt.make_range {end = 4 : i32, start = 0 : i32} : tensor<4xi32>
  %rb = tt.splat %rowbase : i32 -> tensor<4xi32>
  %offm = arith.addi %rb, %rows : tensor<4xi32>
  %offm2 = tt.expand_dims %offm {axis = 1 : i32} : tensor<4xi32> -> tensor<4x1xi32>
  %offmb = tt.broadcast %offm2 : tensor<4x1xi32> -> tensor<4x16xi32>
  %cols = tt.make_range {end = 16 : i32, start = 0 : i32} : tensor<16xi32>
  %offn2 = tt.expand_dims %cols {axis = 0 : i32} : tensor<16xi32> -> tensor<1x16xi32>
  %offnb = tt.broadcast %offn2 : tensor<1x16xi32> -> tensor<4x16xi32>
  %mv = tt.splat %m : i32 -> tensor<4x16xi32>
  %nv = tt.splat %n : i32 -> tensor<4x16xi32>
  %mm = arith.cmpi slt, %offmb, %mv : tensor<4x16xi32>
  %mn = arith.cmpi slt, %offnb, %nv : tensor<4x16xi32>
  %mask = arith.andi %mm, %mn : tensor<4x16xi1>
  %sxv = tt.splat %sx : i32 -> tensor<4x16xi32>
  %rowoff = arith.muli %offmb, %sxv : tensor<4x16xi32>
  %idx = arith.addi %rowoff, %offnb : tensor<4x16xi32>
  %xp = tt.splat %x : !tt.ptr<f32> -> tensor<4x16x!tt.ptr<f32>>
  %xa = tt.addptr %xp, %idx : tensor<4x16x!tt.ptr<f32>>, tensor<4x16xi32>
  %xv = tt.load %xa, %mask, %zero : tensor<4x16x!tt.ptr<f32>>
  %yp = tt.splat %y : !tt.ptr<f32> -> tensor<4x16x!tt.ptr<f32>>
  %ya = tt.addptr %yp, %idx : tensor<4x16x!tt.ptr<f32>>, tensor<4x16xi32>
  %yv = tt.load %ya, %mask, %zero : tensor<4x16x!tt.ptr<f32>>
  %s = arith.addf %xv, %yv : tensor<4x16xf32>
  %op = tt.splat %o : !tt.ptr<f32> -> tensor<4x16x!tt.ptr<f32>>
  %oa = tt.addptr %op, %idx : tensor<4x16x!tt.ptr<f32>>, tensor<4x16xi32>
  tt.store %oa, %s, %mask : tensor<4x16x!tt.ptr<f32>>
  tt.return
}

// Reducing the innermost axis leaves one value per row, so the accumulator and
// the horizontal combine both live inside the row loop and the result is a
// plain scalar that broadcasts back across the strip.  Two reductions make
// three stages, so three strip loops per row: the textbook softmax shape.
// The neutral elements are loop-invariant, so canonicalisation hoists them
// out of the row loop; only their uses stay inside.
// CHECK-LABEL: tt.func public @rowsoftmax
// CHECK-DAG:   %[[ZERO:.*]] = arith.constant dense<0.000000e+00> : vector<[4]xf32>
// CHECK-DAG:   %[[NINF:.*]] = arith.constant dense<0xFF800000> : vector<[4]xf32>
// CHECK:       scf.for %{{.*}} = %{{.*}} to %{{.*}} step %c1 {
// CHECK:         %[[MACC:.*]] = scf.for {{.*}} iter_args({{.*}} = %[[NINF]]) -> (vector<[4]xf32>)
// CHECK:           triton_cpu.vp_merge %{{.*}}, %[[NINF]]
// CHECK:           arith.maximumf
// CHECK:         %[[MAX:.*]] = vector.reduction <maximumf>, %[[MACC]] : vector<[4]xf32> into f32
// CHECK:         %[[SACC:.*]] = scf.for {{.*}} iter_args({{.*}} = %[[ZERO]]) -> (vector<[4]xf32>)
// CHECK:           vector.broadcast %[[MAX]] : f32 to vector<[4]xf32>
// CHECK:           math.exp
// CHECK:           triton_cpu.vp_merge %{{.*}}, %[[ZERO]]
// CHECK:           arith.addf
// CHECK:         %[[SUM:.*]] = vector.reduction <add>, %[[SACC]] : vector<[4]xf32> into f32
// CHECK:         scf.for
// CHECK:           vector.broadcast %[[SUM]] : f32 to vector<[4]xf32>
// CHECK:           arith.divf
// CHECK:           triton_cpu.vp_store
tt.func public @rowsoftmax(%x: !tt.ptr<f32>, %o: !tt.ptr<f32>, %sx: i32,
                           %n: i32) {
  %c4 = arith.constant 4 : i32
  %ninf = arith.constant dense<0xFF800000> : tensor<4x16xf32>
  %pid = tt.get_program_id x : i32
  %rowbase = arith.muli %pid, %c4 : i32
  %rows = tt.make_range {end = 4 : i32, start = 0 : i32} : tensor<4xi32>
  %rb = tt.splat %rowbase : i32 -> tensor<4xi32>
  %offm = arith.addi %rb, %rows : tensor<4xi32>
  %offm2 = tt.expand_dims %offm {axis = 1 : i32} : tensor<4xi32> -> tensor<4x1xi32>
  %offmb = tt.broadcast %offm2 : tensor<4x1xi32> -> tensor<4x16xi32>
  %cols = tt.make_range {end = 16 : i32, start = 0 : i32} : tensor<16xi32>
  %offn2 = tt.expand_dims %cols {axis = 0 : i32} : tensor<16xi32> -> tensor<1x16xi32>
  %offnb = tt.broadcast %offn2 : tensor<1x16xi32> -> tensor<4x16xi32>
  %nv = tt.splat %n : i32 -> tensor<4x16xi32>
  %mask = arith.cmpi slt, %offnb, %nv : tensor<4x16xi32>
  %sxv = tt.splat %sx : i32 -> tensor<4x16xi32>
  %rowoff = arith.muli %offmb, %sxv : tensor<4x16xi32>
  %idx = arith.addi %rowoff, %offnb : tensor<4x16xi32>
  %xp = tt.splat %x : !tt.ptr<f32> -> tensor<4x16x!tt.ptr<f32>>
  %xa = tt.addptr %xp, %idx : tensor<4x16x!tt.ptr<f32>>, tensor<4x16xi32>
  %v = tt.load %xa, %mask, %ninf : tensor<4x16x!tt.ptr<f32>>
  %rowmax = "tt.reduce" (%v) <{axis = 1 : i32}> ({
  ^bb0(%a: f32, %b: f32):
    %r = arith.maximumf %a, %b : f32
    tt.reduce.return %r : f32
  }) : (tensor<4x16xf32>) -> tensor<4xf32>
  %rm2 = tt.expand_dims %rowmax {axis = 1 : i32} : tensor<4xf32> -> tensor<4x1xf32>
  %rmb = tt.broadcast %rm2 : tensor<4x1xf32> -> tensor<4x16xf32>
  %v2 = tt.load %xa, %mask, %ninf : tensor<4x16x!tt.ptr<f32>>
  %sh = arith.subf %v2, %rmb : tensor<4x16xf32>
  %e = math.exp %sh : tensor<4x16xf32>
  %rowsum = "tt.reduce" (%e) <{axis = 1 : i32}> ({
  ^bb0(%a2: f32, %b2: f32):
    %r2 = arith.addf %a2, %b2 : f32
    tt.reduce.return %r2 : f32
  }) : (tensor<4x16xf32>) -> tensor<4xf32>
  %rs2 = tt.expand_dims %rowsum {axis = 1 : i32} : tensor<4xf32> -> tensor<4x1xf32>
  %rsb = tt.broadcast %rs2 : tensor<4x1xf32> -> tensor<4x16xf32>
  %v3 = tt.load %xa, %mask, %ninf : tensor<4x16x!tt.ptr<f32>>
  %sh2 = arith.subf %v3, %rmb : tensor<4x16xf32>
  %e2 = math.exp %sh2 : tensor<4x16xf32>
  %r3 = arith.divf %e2, %rsb : tensor<4x16xf32>
  %op = tt.splat %o : !tt.ptr<f32> -> tensor<4x16x!tt.ptr<f32>>
  %oa = tt.addptr %op, %idx : tensor<4x16x!tt.ptr<f32>>, tensor<4x16xi32>
  tt.store %oa, %r3, %mask : tensor<4x16x!tt.ptr<f32>>
  tt.return
}
