// RUN: triton-opt %s -split-input-file --convert-vector-to-scf='target-rank=1 full-unroll=1 lower-tensors=0' --convert-vector-to-llvm --finalize-memref-to-llvm --convert-arith-to-llvm --triton-cpu-func-op-to-llvm --reconcile-unrealized-casts | FileCheck %s --check-prefix=MLIR

// This is deliberately a plain Vector dialect test: it exercises the CPU
// backend's final Vector-to-LLVM path without involving Triton tensor lowering.
// `vector<[4]xf32>` must survive as an LLVM scalable vector.

tt.func public @vector_add(%a: memref<?xf32>, %b: memref<?xf32>, %out: memref<?xf32>) {
  %c0 = arith.constant 0 : index
  %va = vector.load %a[%c0] : memref<?xf32>, vector<[4]xf32>
  %vb = vector.load %b[%c0] : memref<?xf32>, vector<[4]xf32>
  %sum = arith.addf %va, %vb : vector<[4]xf32>
  vector.store %sum, %out[%c0] : memref<?xf32>, vector<[4]xf32>
  tt.return
}

// MLIR-LABEL: llvm.func @vector_add
// MLIR: llvm.load {{.*}} : !llvm.ptr -> vector<[4]xf32>
// MLIR: llvm.load {{.*}} : !llvm.ptr -> vector<[4]xf32>
// MLIR: llvm.fadd {{.*}} : vector<[4]xf32>
// MLIR: llvm.store {{.*}}, {{.*}} : vector<[4]xf32>, !llvm.ptr

// -----

// The current bundled MLIR spells splat as vector.broadcast.  The resulting
// mask is a scalable vector and is used by both masked loads and the store.
tt.func public @vector_add_tail(%a: memref<?xf32>, %b: memref<?xf32>, %out: memref<?xf32>, %base: index, %n: index) {
  %lane = vector.step : vector<[4]xindex>
  %base_vec = vector.broadcast %base : index to vector<[4]xindex>
  %indices = arith.addi %base_vec, %lane : vector<[4]xindex>
  %n_vec = vector.broadcast %n : index to vector<[4]xindex>
  %mask = arith.cmpi ult, %indices, %n_vec : vector<[4]xindex>
  %zero = arith.constant 0.0 : f32
  %pad = vector.broadcast %zero : f32 to vector<[4]xf32>
  %va = vector.maskedload %a[%base], %mask, %pad : memref<?xf32>, vector<[4]xi1>, vector<[4]xf32> into vector<[4]xf32>
  %vb = vector.maskedload %b[%base], %mask, %pad : memref<?xf32>, vector<[4]xi1>, vector<[4]xf32> into vector<[4]xf32>
  %sum = arith.addf %va, %vb : vector<[4]xf32>
  vector.maskedstore %out[%base], %mask, %sum : memref<?xf32>, vector<[4]xi1>, vector<[4]xf32>
  tt.return
}

// MLIR-LABEL: llvm.func @vector_add_tail
// MLIR: llvm.intr.stepvector : vector<[4]xi64>
// MLIR: llvm.intr.masked.load {{.*}} : (!llvm.ptr, vector<[4]xi1>, vector<[4]xf32>) -> vector<[4]xf32>
// MLIR: llvm.fadd {{.*}} : vector<[4]xf32>
// MLIR: llvm.intr.masked.store {{.*}} : vector<[4]xf32>, vector<[4]xi1> into !llvm.ptr
