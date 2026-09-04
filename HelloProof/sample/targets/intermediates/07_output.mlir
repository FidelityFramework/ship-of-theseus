module @main {
  func.func private @write(i64, i64, i64) -> i64
  func.func private @memcpy(i64, i64, i64) -> i64
  func.func private @read(i64, i64, i64) -> i64
  func.func @Console.write(%arg0: memref<?xi8>) -> i32 {
    %v1 = arith.constant 1 : i64
    %v4 = memref.extract_aligned_pointer_as_index %arg0 : memref<?xi8> -> index
    %v5 = index.casts %v4 : index to i64
    %v6 = arith.constant 0 : index
    %v7 = memref.dim %arg0, %v6 : memref<?xi8>
    %v8 = index.casts %v7 : index to i64
    %v9 = func.call @write(%v1, %v5, %v8) : (i64, i64, i64) -> i64
    %v10 = arith.constant 0 : i32
    func.return %v10 : i32
}
  memref.global "private" constant @str_252472541 : memref<2xi8> = dense<[10, 0]> {clef.obligations = ["storage_newline", "view_newline", "sentinel_newline", "layout_user_strings"]}
  func.func @Console.writeln(%arg0: memref<?xi8>) -> i32 {
    %v4 = func.call @Console.write(%arg0) : (memref<?xi8>) -> i32
    %v24 = arith.constant 1 : i64
    %v25 = memref.get_global @str_252472541 : memref<2xi8>
    %v26 = memref.reinterpret_cast %v25 to offset: [0], sizes: [1], strides: [1] : memref<2xi8> to memref<1xi8>
    %v27 = memref.cast %v26 : memref<1xi8> to memref<?xi8>
    %v28 = memref.extract_aligned_pointer_as_index %v27 : memref<?xi8> -> index
    %v29 = index.casts %v28 : index to i64
    %v30 = arith.constant 0 : index
    %v31 = memref.dim %v27, %v30 : memref<?xi8>
    %v32 = index.casts %v31 : index to i64
    %v33 = func.call @write(%v24, %v29, %v32) : (i64, i64, i64) -> i64
    %v34 = arith.constant 0 : i32
    func.return %v34 : i32
}
  memref.global "private" constant @str_2312110321 : memref<3xi8> = dense<[44, 32, 0]> {clef.obligations = ["storage_comma_space", "view_comma_space", "sentinel_comma_space", "layout_user_strings", "concat_comma_space"]}
  memref.global "private" constant @str_604802540 : memref<2xi8> = dense<[33, 0]> {clef.obligations = ["storage_bang", "view_bang", "sentinel_bang", "layout_user_strings", "concat_bang"]}
  func.func @Examples.HelloWorldFullCurried.greet(%arg0: memref<?xi8>, %arg1: memref<?xi8>) -> i32 {
    %v7 = memref.get_global @str_2312110321 : memref<3xi8>
    %v8 = memref.reinterpret_cast %v7 to offset: [0], sizes: [2], strides: [1] : memref<3xi8> to memref<2xi8>
    %v9 = memref.cast %v8 : memref<2xi8> to memref<?xi8>
    %v10 = arith.constant 0 : index
    %v11 = memref.dim %arg0, %v10 : memref<?xi8>
    %v12 = arith.constant 0 : index
    %v13 = memref.dim %v9, %v12 : memref<?xi8>
    %v14 = arith.addi %v11, %v13 : index
    %v15 = memref.alloc(%v14) : memref<?xi8>
    %v16 = memref.extract_aligned_pointer_as_index %arg0 : memref<?xi8> -> index
    %v17 = memref.extract_aligned_pointer_as_index %v9 : memref<?xi8> -> index
    %v18 = memref.extract_aligned_pointer_as_index %v15 : memref<?xi8> -> index
    %v19 = index.casts %v16 : index to i64
    %v20 = index.casts %v17 : index to i64
    %v21 = index.casts %v18 : index to i64
    %v22 = index.casts %v11 : index to i64
    %v23 = index.casts %v13 : index to i64
    %v24 = func.call @memcpy(%v21, %v19, %v22) : (i64, i64, i64) -> i64
    %v25 = arith.addi %v18, %v11 : index
    %v26 = index.casts %v25 : index to i64
    %v27 = func.call @memcpy(%v26, %v20, %v23) : (i64, i64, i64) -> i64
    %v30 = arith.constant 0 : index
    %v31 = memref.dim %v15, %v30 : memref<?xi8>
    %v32 = arith.constant 0 : index
    %v33 = memref.dim %arg1, %v32 : memref<?xi8>
    %v34 = arith.addi %v31, %v33 : index
    %v35 = memref.alloc(%v34) : memref<?xi8>
    %v36 = memref.extract_aligned_pointer_as_index %v15 : memref<?xi8> -> index
    %v37 = memref.extract_aligned_pointer_as_index %arg1 : memref<?xi8> -> index
    %v38 = memref.extract_aligned_pointer_as_index %v35 : memref<?xi8> -> index
    %v39 = index.casts %v36 : index to i64
    %v40 = index.casts %v37 : index to i64
    %v41 = index.casts %v38 : index to i64
    %v42 = index.casts %v31 : index to i64
    %v43 = index.casts %v33 : index to i64
    %v44 = func.call @memcpy(%v41, %v39, %v42) : (i64, i64, i64) -> i64
    %v45 = arith.addi %v38, %v31 : index
    %v46 = index.casts %v45 : index to i64
    %v47 = func.call @memcpy(%v46, %v40, %v43) : (i64, i64, i64) -> i64
    %v48 = memref.get_global @str_604802540 : memref<2xi8>
    %v49 = memref.reinterpret_cast %v48 to offset: [0], sizes: [1], strides: [1] : memref<2xi8> to memref<1xi8>
    %v50 = memref.cast %v49 : memref<1xi8> to memref<?xi8>
    %v51 = arith.constant 0 : index
    %v52 = memref.dim %v35, %v51 : memref<?xi8>
    %v53 = arith.constant 0 : index
    %v54 = memref.dim %v50, %v53 : memref<?xi8>
    %v55 = arith.addi %v52, %v54 : index
    %v56 = memref.alloc(%v55) : memref<?xi8>
    %v57 = memref.extract_aligned_pointer_as_index %v35 : memref<?xi8> -> index
    %v58 = memref.extract_aligned_pointer_as_index %v50 : memref<?xi8> -> index
    %v59 = memref.extract_aligned_pointer_as_index %v56 : memref<?xi8> -> index
    %v60 = index.casts %v57 : index to i64
    %v61 = index.casts %v58 : index to i64
    %v62 = index.casts %v59 : index to i64
    %v63 = index.casts %v52 : index to i64
    %v64 = index.casts %v54 : index to i64
    %v65 = func.call @memcpy(%v62, %v60, %v63) : (i64, i64, i64) -> i64
    %v66 = arith.addi %v59, %v52 : index
    %v67 = index.casts %v66 : index to i64
    %v68 = func.call @memcpy(%v67, %v61, %v64) : (i64, i64, i64) -> i64
    %v69 = func.call @Console.writeln(%v56) : (memref<?xi8>) -> i32
    func.return %v69 : i32
}
  memref.global "private" constant @str_4116459851 : memref<6xi8> = dense<[72, 101, 108, 108, 111, 0]> {clef.obligations = ["storage_hello", "view_hello", "sentinel_hello", "layout_user_strings"]}
  memref.global "private" constant @str_231668709 : memref<18xi8> = dense<[69, 110, 116, 101, 114, 32, 121, 111, 117, 114, 32, 110, 97, 109, 101, 58, 32, 0]> {clef.obligations = ["storage_enter_your_name", "view_enter_your_name", "sentinel_enter_your_name", "layout_user_strings"]}
  func.func @Console.readln(%arg0: i32) -> memref<?xi8> {
    %v1 = arith.constant 0 : i64
    %v11 = arith.constant 1024 : index
    %v2 = memref.alloc(%v11) : memref<?xi8>
    %v3 = memref.extract_aligned_pointer_as_index %v2 : memref<?xi8> -> index
    %v4 = index.casts %v3 : index to i64
    %v5 = arith.constant 1024 : i64
    %v6 = func.call @read(%v1, %v4, %v5) : (i64, i64, i64) -> i64
    %v7 = index.casts %v6 : i64 to index
    %v8 = arith.constant 1 : index
    %v9 = arith.subi %v7, %v8 : index
    %v12 = arith.constant 0 : index
    %v10_sv = memref.subview %v2[%v12] [%v9] [1] : memref<?xi8> to memref<?xi8, strided<[1], offset: ?>>
    %v10 = memref.alloc(%v9) : memref<?xi8>
    %v10_c0 = arith.constant 0 : index
    %v10_c1 = arith.constant 1 : index
    scf.for %v10_iv = %v10_c0 to %v9 step %v10_c1 {
      %v10_ld = memref.load %v10_sv[%v10_iv] : memref<?xi8, strided<[1], offset: ?>>
      memref.store %v10_ld, %v10[%v10_iv] : memref<?xi8>
    }
    func.return %v10 : memref<?xi8>
}
  memref.global "private" @__clef_module_value_helloGreeter_26020 : memref<1xmemref<2xindex>> = uninitialized
  func.func @main(%arg0: memref<?xi8>) -> i64 {
    %v4097 = memref.get_global @str_231668709 : memref<18xi8>
    %v4098 = memref.reinterpret_cast %v4097 to offset: [0], sizes: [17], strides: [1] : memref<18xi8> to memref<17xi8>
    %v4099 = memref.cast %v4098 : memref<17xi8> to memref<?xi8>
    %v4100 = func.call @Console.write(%v4099) : (memref<?xi8>) -> i32
    %v4121 = arith.constant 0 : i32
    %v4122 = func.call @Console.readln(%v4121) : (i32) -> memref<?xi8>
    %v4141 = memref.get_global @__clef_module_value_helloGreeter_26020 : memref<1xmemref<2xindex>>
    %v4142 = arith.constant 0 : index
    %v4143 = memref.load %v4141[%v4142] : memref<1xmemref<2xindex>>
    %v4070 = memref.get_global @str_4116459851 : memref<6xi8>
    %v4071 = memref.reinterpret_cast %v4070 to offset: [0], sizes: [5], strides: [1] : memref<6xi8> to memref<5xi8>
    %v4072 = memref.cast %v4071 : memref<5xi8> to memref<?xi8>
    %v4146 = func.call @Examples.HelloWorldFullCurried.greet(%v4072, %v4122) : (memref<?xi8>, memref<?xi8>) -> i32
    %v4149 = arith.constant 0 : i64
    func.return %v4149 : i64
}
}