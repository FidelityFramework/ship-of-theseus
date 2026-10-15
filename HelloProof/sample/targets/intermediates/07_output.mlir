module @main {
  func.func private @write(i64, i64, i64) -> i64
  func.func private @memcpy(i64, i64, i64) -> i64
  func.func private @read(i64, i64, i64) -> i64
  func.func @Console.write(%arg0: memref<?xi8>) -> i32 {
    %v26669_511 = arith.constant 1 : i8
    %v26673_1000 = arith.extui %v26669_511 : i8 to i64
    %v26673_0 = memref.extract_aligned_pointer_as_index %arg0 : memref<?xi8> -> index
    %v26673_1 = index.casts %v26673_0 : index to i64
    %v26673_2 = arith.constant 0 : index
    %v26673_3 = memref.dim %arg0, %v26673_2 : memref<?xi8>
    %v26673_4 = index.casts %v26673_3 : index to i64
    %v26673_5 = func.call @write(%v26673_1000, %v26673_1, %v26673_4) : (i64, i64, i64) -> i64
    %v26675_511 = arith.constant 0 : i32
    func.return %v26675_511 : i32
}
  memref.global "private" constant @str_252472541 : memref<2xi8> = dense<[10, 0]> {clef.obligations = ["storage_newline", "view_newline", "sentinel_newline", "layout_user_strings"]}
  func.func @Console.writeln(%arg0: memref<?xi8>) -> i32 {
    %v26683_0 = func.call @Console.write(%arg0) : (memref<?xi8>) -> i32
    %v26685_511 = arith.constant 1 : i8
    %v26687_0 = memref.get_global @str_252472541 : memref<2xi8>
    %v26687_1 = memref.reinterpret_cast %v26687_0 to offset: [0], sizes: [1], strides: [1] : memref<2xi8> to memref<1xi8>
    %v26687_2 = memref.cast %v26687_1 : memref<1xi8> to memref<?xi8>
    %v26689_1000 = arith.extui %v26685_511 : i8 to i64
    %v26689_0 = memref.extract_aligned_pointer_as_index %v26687_2 : memref<?xi8> -> index
    %v26689_1 = index.casts %v26689_0 : index to i64
    %v26689_2 = arith.constant 0 : index
    %v26689_3 = memref.dim %v26687_2, %v26689_2 : memref<?xi8>
    %v26689_4 = index.casts %v26689_3 : index to i64
    %v26689_5 = func.call @write(%v26689_1000, %v26689_1, %v26689_4) : (i64, i64, i64) -> i64
    %v26691_511 = arith.constant 0 : i32
    func.return %v26691_511 : i32
}
  memref.global "private" constant @str_2312110321 : memref<3xi8> = dense<[44, 32, 0]> {clef.obligations = ["storage_comma_space", "view_comma_space", "sentinel_comma_space", "layout_user_strings", "concat_comma_space"]}
  memref.global "private" constant @str_604802540 : memref<2xi8> = dense<[33, 0]> {clef.obligations = ["storage_bang", "view_bang", "sentinel_bang", "layout_user_strings", "concat_bang"]}
  func.func @Examples.HelloWorldFullCurried.greet(%arg0: memref<?xi8>, %arg1: memref<?xi8>) -> i32 {
    %v27452_0 = memref.get_global @str_2312110321 : memref<3xi8>
    %v27452_1 = memref.reinterpret_cast %v27452_0 to offset: [0], sizes: [2], strides: [1] : memref<3xi8> to memref<2xi8>
    %v27452_2 = memref.cast %v27452_1 : memref<2xi8> to memref<?xi8>
    %v27454_0 = arith.constant 0 : index
    %v27454_1 = memref.dim %arg0, %v27454_0 : memref<?xi8>
    %v27454_2 = arith.constant 0 : index
    %v27454_3 = memref.dim %v27452_2, %v27454_2 : memref<?xi8>
    %v27454_4 = arith.addi %v27454_1, %v27454_3 : index
    %v27454_5 = memref.alloc(%v27454_4) : memref<?xi8>
    %v27454_6 = memref.extract_aligned_pointer_as_index %arg0 : memref<?xi8> -> index
    %v27454_7 = memref.extract_aligned_pointer_as_index %v27452_2 : memref<?xi8> -> index
    %v27454_8 = memref.extract_aligned_pointer_as_index %v27454_5 : memref<?xi8> -> index
    %v27454_9 = index.casts %v27454_6 : index to i64
    %v27454_10 = index.casts %v27454_7 : index to i64
    %v27454_11 = index.casts %v27454_8 : index to i64
    %v27454_12 = index.casts %v27454_1 : index to i64
    %v27454_13 = index.casts %v27454_3 : index to i64
    %v27454_14 = func.call @memcpy(%v27454_11, %v27454_9, %v27454_12) : (i64, i64, i64) -> i64
    %v27454_15 = arith.addi %v27454_8, %v27454_1 : index
    %v27454_16 = index.casts %v27454_15 : index to i64
    %v27454_17 = func.call @memcpy(%v27454_16, %v27454_10, %v27454_13) : (i64, i64, i64) -> i64
    %v27458_0 = arith.constant 0 : index
    %v27458_1 = memref.dim %v27454_5, %v27458_0 : memref<?xi8>
    %v27458_2 = arith.constant 0 : index
    %v27458_3 = memref.dim %arg1, %v27458_2 : memref<?xi8>
    %v27458_4 = arith.addi %v27458_1, %v27458_3 : index
    %v27458_5 = memref.alloc(%v27458_4) : memref<?xi8>
    %v27458_6 = memref.extract_aligned_pointer_as_index %v27454_5 : memref<?xi8> -> index
    %v27458_7 = memref.extract_aligned_pointer_as_index %arg1 : memref<?xi8> -> index
    %v27458_8 = memref.extract_aligned_pointer_as_index %v27458_5 : memref<?xi8> -> index
    %v27458_9 = index.casts %v27458_6 : index to i64
    %v27458_10 = index.casts %v27458_7 : index to i64
    %v27458_11 = index.casts %v27458_8 : index to i64
    %v27458_12 = index.casts %v27458_1 : index to i64
    %v27458_13 = index.casts %v27458_3 : index to i64
    %v27458_14 = func.call @memcpy(%v27458_11, %v27458_9, %v27458_12) : (i64, i64, i64) -> i64
    %v27458_15 = arith.addi %v27458_8, %v27458_1 : index
    %v27458_16 = index.casts %v27458_15 : index to i64
    %v27458_17 = func.call @memcpy(%v27458_16, %v27458_10, %v27458_13) : (i64, i64, i64) -> i64
    %v27460_0 = memref.get_global @str_604802540 : memref<2xi8>
    %v27460_1 = memref.reinterpret_cast %v27460_0 to offset: [0], sizes: [1], strides: [1] : memref<2xi8> to memref<1xi8>
    %v27460_2 = memref.cast %v27460_1 : memref<1xi8> to memref<?xi8>
    %v27462_0 = arith.constant 0 : index
    %v27462_1 = memref.dim %v27458_5, %v27462_0 : memref<?xi8>
    %v27462_2 = arith.constant 0 : index
    %v27462_3 = memref.dim %v27460_2, %v27462_2 : memref<?xi8>
    %v27462_4 = arith.addi %v27462_1, %v27462_3 : index
    %v27462_5 = memref.alloc(%v27462_4) : memref<?xi8>
    %v27462_6 = memref.extract_aligned_pointer_as_index %v27458_5 : memref<?xi8> -> index
    %v27462_7 = memref.extract_aligned_pointer_as_index %v27460_2 : memref<?xi8> -> index
    %v27462_8 = memref.extract_aligned_pointer_as_index %v27462_5 : memref<?xi8> -> index
    %v27462_9 = index.casts %v27462_6 : index to i64
    %v27462_10 = index.casts %v27462_7 : index to i64
    %v27462_11 = index.casts %v27462_8 : index to i64
    %v27462_12 = index.casts %v27462_1 : index to i64
    %v27462_13 = index.casts %v27462_3 : index to i64
    %v27462_14 = func.call @memcpy(%v27462_11, %v27462_9, %v27462_12) : (i64, i64, i64) -> i64
    %v27462_15 = arith.addi %v27462_8, %v27462_1 : index
    %v27462_16 = index.casts %v27462_15 : index to i64
    %v27462_17 = func.call @memcpy(%v27462_16, %v27462_10, %v27462_13) : (i64, i64, i64) -> i64
    %v27463_0 = func.call @Console.writeln(%v27462_5) : (memref<?xi8>) -> i32
    func.return %v27463_0 : i32
}
  memref.global "private" constant @str_4116459851 : memref<6xi8> = dense<[72, 101, 108, 108, 111, 0]> {clef.obligations = ["storage_hello", "view_hello", "sentinel_hello", "layout_user_strings"]}
  memref.global "private" constant @str_231668709 : memref<18xi8> = dense<[69, 110, 116, 101, 114, 32, 121, 111, 117, 114, 32, 110, 97, 109, 101, 58, 32, 0]> {clef.obligations = ["storage_enter_your_name", "view_enter_your_name", "sentinel_enter_your_name", "layout_user_strings"]}
  func.func @Console.readln(%arg0: i32) -> memref<?xi8> {
    %v26662_511 = arith.constant 0 : i8
    %v26663_1000 = arith.extui %v26662_511 : i8 to i64
    %v26663_9 = arith.constant 1024 : index
    %v26663_0 = memref.alloc(%v26663_9) : memref<?xi8>
    %v26663_1 = memref.extract_aligned_pointer_as_index %v26663_0 : memref<?xi8> -> index
    %v26663_2 = index.casts %v26663_1 : index to i64
    %v26663_3 = arith.constant 1024 : i64
    %v26663_4 = func.call @read(%v26663_1000, %v26663_2, %v26663_3) : (i64, i64, i64) -> i64
    %v26663_5 = index.casts %v26663_4 : i64 to index
    %v26663_6 = arith.constant 1 : index
    %v26663_7 = arith.subi %v26663_5, %v26663_6 : index
    %v26663_10 = arith.constant 0 : index
    %v26663_8_sv = memref.subview %v26663_0[%v26663_10] [%v26663_7] [1] : memref<?xi8> to memref<?xi8, strided<[1], offset: ?>>
    %v26663_8 = memref.alloc(%v26663_7) : memref<?xi8>
    %v26663_8_c0 = arith.constant 0 : index
    %v26663_8_c1 = arith.constant 1 : index
    scf.for %v26663_8_iv = %v26663_8_c0 to %v26663_7 step %v26663_8_c1 {
      %v26663_8_ld = memref.load %v26663_8_sv[%v26663_8_iv] : memref<?xi8, strided<[1], offset: ?>>
      memref.store %v26663_8_ld, %v26663_8[%v26663_8_iv] : memref<?xi8>
    }
    func.return %v26663_8 : memref<?xi8>
}
  memref.global "private" @__clef_module_value_helloGreeter_27470 : memref<1xmemref<2xindex>> = uninitialized
  func.func @main(%arg0: memref<?xi8>) -> i64 {
    %v27473_0 = memref.get_global @str_231668709 : memref<18xi8>
    %v27473_1 = memref.reinterpret_cast %v27473_0 to offset: [0], sizes: [17], strides: [1] : memref<18xi8> to memref<17xi8>
    %v27473_2 = memref.cast %v27473_1 : memref<17xi8> to memref<?xi8>
    %v27474_0 = func.call @Console.write(%v27473_2) : (memref<?xi8>) -> i32
    %v27476_511 = arith.constant 0 : i32
    %v27477_0 = func.call @Console.readln(%v27476_511) : (i32) -> memref<?xi8>
    %v27479_0 = memref.get_global @__clef_module_value_helloGreeter_27470 : memref<1xmemref<2xindex>>
    %v27479_1 = arith.constant 0 : index
    %v27479_2 = memref.load %v27479_0[%v27479_1] : memref<1xmemref<2xindex>>
    %v27468_0 = memref.get_global @str_4116459851 : memref<6xi8>
    %v27468_1 = memref.reinterpret_cast %v27468_0 to offset: [0], sizes: [5], strides: [1] : memref<6xi8> to memref<5xi8>
    %v27468_2 = memref.cast %v27468_1 : memref<5xi8> to memref<?xi8>
    %v27481_0 = func.call @Examples.HelloWorldFullCurried.greet(%v27468_2, %v27477_0) : (memref<?xi8>, memref<?xi8>) -> i32
    %v27482_511 = arith.constant 0 : i64
    func.return %v27482_511 : i64
}
}