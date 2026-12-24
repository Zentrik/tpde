; NOTE: Do not autogenerate
; SPDX-FileCopyrightText: 2026 Contributors to TPDE <https://tpde.org>
; SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception

; RUN: tpde-lli %s | FileCheck %s

; Values that are live at a setjmp must survive until the second return, even
; if control flow alone makes them look dead in the block that calls longjmp.

; CHECK: 10045
; CHECK-NEXT: 36

@buf = internal global [64 x i64] zeroinitializer, align 16
@fmt = private constant [4 x i8] c"%d\0A\00"
declare i32 @printf(ptr, ...)
declare i32 @_setjmp(ptr) returns_twice
declare void @longjmp(ptr, i32) noreturn
declare i32 @abs(i32)
define i32 @main(i32 %argc, ptr %argv) {
  %x0 = call i32 @abs(i32 -1)
  %x1 = call i32 @abs(i32 -2)
  %x2 = call i32 @abs(i32 -3)
  %x3 = call i32 @abs(i32 -4)
  %x4 = call i32 @abs(i32 -5)
  %x5 = call i32 @abs(i32 -6)
  %x6 = call i32 @abs(i32 -7)
  %x7 = call i32 @abs(i32 -8)
  %r = call i32 @_setjmp(ptr @buf) returns_twice
  %c = icmp ne i32 %r, 0
  br i1 %c, label %catch, label %try
catch:
  %xs1 = add i32 %x0, %x1
  %xs2 = add i32 %xs1, %x2
  %xs3 = add i32 %xs2, %x3
  %xs4 = add i32 %xs3, %x4
  %xs5 = add i32 %xs4, %x5
  %xs6 = add i32 %xs5, %x6
  %xs7 = add i32 %xs6, %x7
  call i32 (ptr, ...) @printf(ptr @fmt, i32 %xs7)
  ret i32 0
try:
  %t0 = call i32 @abs(i32 -1000)
  %t1 = call i32 @abs(i32 -1001)
  %t2 = call i32 @abs(i32 -1002)
  %t3 = call i32 @abs(i32 -1003)
  %t4 = call i32 @abs(i32 -1004)
  %t5 = call i32 @abs(i32 -1005)
  %t6 = call i32 @abs(i32 -1006)
  %t7 = call i32 @abs(i32 -1007)
  %t8 = call i32 @abs(i32 -1008)
  %t9 = call i32 @abs(i32 -1009)
  %ts1 = add i32 %t0, %t1
  %ts2 = add i32 %ts1, %t2
  %ts3 = add i32 %ts2, %t3
  %ts4 = add i32 %ts3, %t4
  %ts5 = add i32 %ts4, %t5
  %ts6 = add i32 %ts5, %t6
  %ts7 = add i32 %ts6, %t7
  %ts8 = add i32 %ts7, %t8
  %ts9 = add i32 %ts8, %t9
  call i32 (ptr, ...) @printf(ptr @fmt, i32 %ts9)
  call void @longjmp(ptr @buf, i32 1)
  unreachable
}
