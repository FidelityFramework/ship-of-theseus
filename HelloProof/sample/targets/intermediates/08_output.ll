; ModuleID = 'LLVMDialectModule'
source_filename = "LLVMDialectModule"

@str_252472541 = private constant [2 x i8] c"\0A\00"
@str_2312110321 = private constant [3 x i8] c", \00"
@str_604802540 = private constant [2 x i8] c"!\00"
@str_4116459851 = private constant [6 x i8] c"Hello\00"
@str_231668709 = private constant [18 x i8] c"Enter your name: \00"
@__clef_module_value_helloGreeter_27470 = private global [1 x { ptr, ptr, i64, [1 x i64], [1 x i64] }] undef

declare ptr @malloc(i64)

declare i64 @write(i64, i64, i64)

declare i64 @memcpy(i64, i64, i64)

declare i64 @read(i64, i64, i64)

define i32 @Console.write(ptr %0, ptr %1, i64 %2, i64 %3, i64 %4) {
  %6 = ptrtoint ptr %1 to i64
  %7 = call i64 @write(i64 1, i64 %6, i64 %3)
  ret i32 0
}

define i32 @Console.writeln(ptr %0, ptr %1, i64 %2, i64 %3, i64 %4) {
  %6 = call i32 @Console.write(ptr %0, ptr %1, i64 %2, i64 %3, i64 %4)
  %7 = call i64 @write(i64 1, i64 ptrtoint (ptr @str_252472541 to i64), i64 1)
  ret i32 0
}

define i32 @Examples.HelloWorldFullCurried.greet(ptr %0, ptr %1, i64 %2, i64 %3, i64 %4, ptr %5, ptr %6, i64 %7, i64 %8, i64 %9) {
  %11 = add i64 %3, 2
  %12 = getelementptr i8, ptr null, i64 %11
  %13 = ptrtoint ptr %12 to i64
  %14 = call ptr @malloc(i64 %13)
  %15 = ptrtoint ptr %1 to i64
  %16 = ptrtoint ptr %14 to i64
  %17 = call i64 @memcpy(i64 %16, i64 %15, i64 %3)
  %18 = add i64 %16, %3
  %19 = call i64 @memcpy(i64 %18, i64 ptrtoint (ptr @str_2312110321 to i64), i64 2)
  %20 = add i64 %11, %8
  %21 = getelementptr i8, ptr null, i64 %20
  %22 = ptrtoint ptr %21 to i64
  %23 = call ptr @malloc(i64 %22)
  %24 = ptrtoint ptr %14 to i64
  %25 = ptrtoint ptr %6 to i64
  %26 = ptrtoint ptr %23 to i64
  %27 = call i64 @memcpy(i64 %26, i64 %24, i64 %11)
  %28 = add i64 %26, %11
  %29 = call i64 @memcpy(i64 %28, i64 %25, i64 %8)
  %30 = add i64 %20, 1
  %31 = getelementptr i8, ptr null, i64 %30
  %32 = ptrtoint ptr %31 to i64
  %33 = call ptr @malloc(i64 %32)
  %34 = ptrtoint ptr %23 to i64
  %35 = ptrtoint ptr %33 to i64
  %36 = call i64 @memcpy(i64 %35, i64 %34, i64 %20)
  %37 = add i64 %35, %20
  %38 = call i64 @memcpy(i64 %37, i64 ptrtoint (ptr @str_604802540 to i64), i64 1)
  %39 = call i32 @Console.writeln(ptr %33, ptr %33, i64 0, i64 %30, i64 1)
  ret i32 %39
}

define { ptr, ptr, i64, [1 x i64], [1 x i64] } @Console.readln(i32 %0) {
  %2 = call ptr @malloc(i64 1024)
  %3 = ptrtoint ptr %2 to i64
  %4 = call i64 @read(i64 0, i64 %3, i64 1024)
  %5 = sub i64 %4, 1
  %6 = getelementptr i8, ptr null, i64 %5
  %7 = ptrtoint ptr %6 to i64
  %8 = call ptr @malloc(i64 %7)
  %9 = insertvalue { ptr, ptr, i64, [1 x i64], [1 x i64] } poison, ptr %8, 0
  %10 = insertvalue { ptr, ptr, i64, [1 x i64], [1 x i64] } %9, ptr %8, 1
  %11 = insertvalue { ptr, ptr, i64, [1 x i64], [1 x i64] } %10, i64 0, 2
  %12 = insertvalue { ptr, ptr, i64, [1 x i64], [1 x i64] } %11, i64 %5, 3, 0
  %13 = insertvalue { ptr, ptr, i64, [1 x i64], [1 x i64] } %12, i64 1, 4, 0
  br label %14

14:                                               ; preds = %17, %1
  %15 = phi i64 [ %21, %17 ], [ 0, %1 ]
  %16 = icmp slt i64 %15, %5
  br i1 %16, label %17, label %22

17:                                               ; preds = %14
  %18 = getelementptr inbounds nuw i8, ptr %2, i64 %15
  %19 = load i8, ptr %18, align 1
  %20 = getelementptr inbounds nuw i8, ptr %8, i64 %15
  store i8 %19, ptr %20, align 1
  %21 = add i64 %15, 1
  br label %14

22:                                               ; preds = %14
  ret { ptr, ptr, i64, [1 x i64], [1 x i64] } %13
}

define i64 @main(ptr %0, ptr %1, i64 %2, i64 %3, i64 %4) {
  %6 = call i32 @Console.write(ptr inttoptr (i64 3735928559 to ptr), ptr @str_231668709, i64 0, i64 17, i64 1)
  %7 = call { ptr, ptr, i64, [1 x i64], [1 x i64] } @Console.readln(i32 0)
  %8 = extractvalue { ptr, ptr, i64, [1 x i64], [1 x i64] } %7, 0
  %9 = extractvalue { ptr, ptr, i64, [1 x i64], [1 x i64] } %7, 1
  %10 = extractvalue { ptr, ptr, i64, [1 x i64], [1 x i64] } %7, 2
  %11 = extractvalue { ptr, ptr, i64, [1 x i64], [1 x i64] } %7, 3, 0
  %12 = extractvalue { ptr, ptr, i64, [1 x i64], [1 x i64] } %7, 4, 0
  %13 = call i32 @Examples.HelloWorldFullCurried.greet(ptr inttoptr (i64 3735928559 to ptr), ptr @str_4116459851, i64 0, i64 5, i64 1, ptr %8, ptr %9, i64 %10, i64 %11, i64 %12)
  ret i64 0
}

!llvm.module.flags = !{!0}

!0 = !{i32 2, !"Debug Info Version", i32 3}
