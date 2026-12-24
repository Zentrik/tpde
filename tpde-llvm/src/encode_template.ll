; SPDX-FileCopyrightText: 2026 Contributors to TPDE <https://tpde.org>
; SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception

; Clang only exposes 2 return registers with AAPCS, but LLVM exposes 8.
; Therefore, write these functions in LLVM IR.
define {i128, i1} @of_add_i128(i128 %a, i128 %b) { %r = call {i128, i1} @llvm.sadd.with.overflow(i128 %a, i128 %b) ret {i128, i1} %r}
define {i128, i1} @of_add_u128(i128 %a, i128 %b) { %r = call {i128, i1} @llvm.uadd.with.overflow(i128 %a, i128 %b) ret {i128, i1} %r}
define {i128, i1} @of_sub_i128(i128 %a, i128 %b) { %r = call {i128, i1} @llvm.ssub.with.overflow(i128 %a, i128 %b) ret {i128, i1} %r}
define {i128, i1} @of_sub_u128(i128 %a, i128 %b) { %r = call {i128, i1} @llvm.usub.with.overflow(i128 %a, i128 %b) ret {i128, i1} %r}
define {i128, i1} @of_mul_i128(i128 %a, i128 %b) { %r = call {i128, i1} @llvm.smul.with.overflow(i128 %a, i128 %b) ret {i128, i1} %r}
define {i128, i1} @of_mul_u128(i128 %a, i128 %b) { %r = call {i128, i1} @llvm.umul.with.overflow(i128 %a, i128 %b) ret {i128, i1} %r}

; Clang has no builtins that lower to llvm.minimum/llvm.maximum.
define float @minimumf32(float %a, float %b) { %r = call float @llvm.minimum(float %a, float %b) ret float %r}
define double @minimumf64(double %a, double %b) { %r = call double @llvm.minimum(double %a, double %b) ret double %r}
define float @maximumf32(float %a, float %b) { %r = call float @llvm.maximum(float %a, float %b) ret float %r}
define double @maximumf64(double %a, double %b) { %r = call double @llvm.maximum(double %a, double %b) ret double %r}
