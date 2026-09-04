module @obligations {
  // capacity_positive_consolereadln: buffer consoleReadln declares a positive capacity (1024 > 0)
  // origin: cpu-linux-x86_64:consoleReadln
  smt.solver () : () -> () {
    smt.set_logic "QF_LIA"
    %v0 = smt.int.constant 1024
    %v1 = smt.int.constant 0
    %v2 = smt.int.cmp gt %v0, %v1
    %v3 = smt.declare_fun "capacity_positive_consolereadln" : !smt.bool
    %v4 = smt.eq %v3, %v2 : !smt.bool
    smt.assert %v4
    %v5 = smt.not %v3
    smt.assert %v5
    smt.check sat {} unknown {} unsat {}
  }
  // capacity_consolereadln: buffer consoleReadln declares capacity 1024, at most the capacity 4096 of its space arena
  // origin: cpu-linux-x86_64:consoleReadln
  smt.solver () : () -> () {
    smt.set_logic "QF_LIA"
    %v0 = smt.int.constant 1024
    %v1 = smt.int.constant 4096
    %v2 = smt.int.cmp le %v0, %v1
    %v3 = smt.declare_fun "capacity_consolereadln" : !smt.bool
    %v4 = smt.eq %v3, %v2 : !smt.bool
    smt.assert %v4
    %v5 = smt.not %v3
    smt.assert %v5
    smt.check sat {} unknown {} unsat {}
  }
  // input_bound_consolereadln: the count handed to the reader of consoleReadln is its declared capacity (1024), so the reader writes at most the allocation the same declaration sizes (1024)
  // origin: cpu-linux-x86_64:consoleReadln
  smt.solver () : () -> () {
    smt.set_logic "QF_LIA"
    %v0 = smt.int.constant 1024
    %v1 = smt.int.constant 1024
    %v2 = smt.int.cmp le %v0, %v1
    %v3 = smt.declare_fun "input_bound_consolereadln" : !smt.bool
    %v4 = smt.eq %v3, %v2 : !smt.bool
    smt.assert %v4
    %v5 = smt.not %v3
    smt.assert %v5
    smt.check sat {} unknown {} unsat {}
  }
  // input_copy_bound_consolereadln: for any successful read of r bytes into consoleReadln (1 <= r <= 1024), the trimmed copy of r - 1 bytes is within 1023 bytes
  // origin: cpu-linux-x86_64:consoleReadln
  smt.solver () : () -> () {
    smt.set_logic "QF_LIA"
    %v0 = smt.declare_fun "r" : !smt.int
    %v1 = smt.int.constant 1
    %v3 = smt.int.cmp ge %v0, %v1
    smt.assert %v3
    %v2 = smt.int.constant 1024
    %v4 = smt.int.cmp le %v0, %v2
    smt.assert %v4
    %v5 = smt.int.sub %v0, %v1
    %v6 = smt.int.constant 1023
    %v7 = smt.int.cmp le %v5, %v6
    %v8 = smt.declare_fun "input_copy_bound_consolereadln" : !smt.bool
    %v9 = smt.eq %v8, %v7 : !smt.bool
    smt.assert %v9
    %v10 = smt.not %v8
    smt.assert %v10
    smt.check sat {} unknown {} unsat {}
  }
  // storage_comma_space: storage for ", " is exactly its logical length 2 plus one terminator byte (3 = 2 + 1)
  // origin: /home/hhh/repos/ship-of-theseus/HelloProof/sample/HelloWorld.clef:7:33
  smt.solver () : () -> () {
    smt.set_logic "QF_LIA"
    %v0 = smt.int.constant 3
    %v1 = smt.int.constant 2
    %v2 = smt.int.constant 1
    %v3 = smt.int.add %v1, %v2
    %v4 = smt.eq %v0, %v3 : !smt.int
    %v5 = smt.declare_fun "storage_comma_space" : !smt.bool
    %v6 = smt.eq %v5, %v4 : !smt.bool
    smt.assert %v6
    %v7 = smt.not %v5
    smt.assert %v7
    smt.check sat {} unknown {} unsat {}
  }
  // view_comma_space: the view handed to write() for ", " is exactly 2 bytes and strictly inside its 3-byte storage (the terminator is never written)
  // origin: /home/hhh/repos/ship-of-theseus/HelloProof/sample/HelloWorld.clef:7:33
  smt.solver () : () -> () {
    smt.set_logic "QF_LIA"
    %v0 = smt.int.constant 2
    %v1 = smt.int.constant 2
    %v2 = smt.int.constant 3
    %v3 = smt.eq %v0, %v1 : !smt.int
    %v4 = smt.int.cmp lt %v0, %v2
    %v5 = smt.and %v3, %v4
    %v6 = smt.declare_fun "view_comma_space" : !smt.bool
    %v7 = smt.eq %v6, %v5 : !smt.bool
    smt.assert %v7
    %v8 = smt.not %v6
    smt.assert %v8
    smt.check sat {} unknown {} unsat {}
  }
  // sentinel_comma_space: the final storage byte of ", " is the 0x00 terminator
  // origin: /home/hhh/repos/ship-of-theseus/HelloProof/sample/HelloWorld.clef:7:33
  smt.solver () : () -> () {
    smt.set_logic "QF_BV"
    %v0 = smt.bv.constant #smt.bv<0> : !smt.bv<8>
    %v1 = smt.bv.constant #smt.bv<0> : !smt.bv<8>
    %v2 = smt.eq %v0, %v1 : !smt.bv<8>
    %v3 = smt.declare_fun "sentinel_comma_space" : !smt.bool
    %v4 = smt.eq %v3, %v2 : !smt.bool
    smt.assert %v4
    %v5 = smt.not %v3
    smt.assert %v5
    smt.check sat {} unknown {} unsat {}
  }
  // storage_bang: storage for "!" is exactly its logical length 1 plus one terminator byte (2 = 1 + 1)
  // origin: /home/hhh/repos/ship-of-theseus/HelloProof/sample/HelloWorld.clef:7:41
  smt.solver () : () -> () {
    smt.set_logic "QF_LIA"
    %v0 = smt.int.constant 2
    %v1 = smt.int.constant 1
    %v2 = smt.int.constant 1
    %v3 = smt.int.add %v1, %v2
    %v4 = smt.eq %v0, %v3 : !smt.int
    %v5 = smt.declare_fun "storage_bang" : !smt.bool
    %v6 = smt.eq %v5, %v4 : !smt.bool
    smt.assert %v6
    %v7 = smt.not %v5
    smt.assert %v7
    smt.check sat {} unknown {} unsat {}
  }
  // view_bang: the view handed to write() for "!" is exactly 1 bytes and strictly inside its 2-byte storage (the terminator is never written)
  // origin: /home/hhh/repos/ship-of-theseus/HelloProof/sample/HelloWorld.clef:7:41
  smt.solver () : () -> () {
    smt.set_logic "QF_LIA"
    %v0 = smt.int.constant 1
    %v1 = smt.int.constant 1
    %v2 = smt.int.constant 2
    %v3 = smt.eq %v0, %v1 : !smt.int
    %v4 = smt.int.cmp lt %v0, %v2
    %v5 = smt.and %v3, %v4
    %v6 = smt.declare_fun "view_bang" : !smt.bool
    %v7 = smt.eq %v6, %v5 : !smt.bool
    smt.assert %v7
    %v8 = smt.not %v6
    smt.assert %v8
    smt.check sat {} unknown {} unsat {}
  }
  // sentinel_bang: the final storage byte of "!" is the 0x00 terminator
  // origin: /home/hhh/repos/ship-of-theseus/HelloProof/sample/HelloWorld.clef:7:41
  smt.solver () : () -> () {
    smt.set_logic "QF_BV"
    %v0 = smt.bv.constant #smt.bv<0> : !smt.bv<8>
    %v1 = smt.bv.constant #smt.bv<0> : !smt.bv<8>
    %v2 = smt.eq %v0, %v1 : !smt.bv<8>
    %v3 = smt.declare_fun "sentinel_bang" : !smt.bool
    %v4 = smt.eq %v3, %v2 : !smt.bool
    smt.assert %v4
    %v5 = smt.not %v3
    smt.assert %v5
    smt.check sat {} unknown {} unsat {}
  }
  // storage_hello: storage for "Hello" is exactly its logical length 5 plus one terminator byte (6 = 5 + 1)
  // origin: /home/hhh/repos/ship-of-theseus/HelloProof/sample/HelloWorld.clef:9:25
  smt.solver () : () -> () {
    smt.set_logic "QF_LIA"
    %v0 = smt.int.constant 6
    %v1 = smt.int.constant 5
    %v2 = smt.int.constant 1
    %v3 = smt.int.add %v1, %v2
    %v4 = smt.eq %v0, %v3 : !smt.int
    %v5 = smt.declare_fun "storage_hello" : !smt.bool
    %v6 = smt.eq %v5, %v4 : !smt.bool
    smt.assert %v6
    %v7 = smt.not %v5
    smt.assert %v7
    smt.check sat {} unknown {} unsat {}
  }
  // view_hello: the view handed to write() for "Hello" is exactly 5 bytes and strictly inside its 6-byte storage (the terminator is never written)
  // origin: /home/hhh/repos/ship-of-theseus/HelloProof/sample/HelloWorld.clef:9:25
  smt.solver () : () -> () {
    smt.set_logic "QF_LIA"
    %v0 = smt.int.constant 5
    %v1 = smt.int.constant 5
    %v2 = smt.int.constant 6
    %v3 = smt.eq %v0, %v1 : !smt.int
    %v4 = smt.int.cmp lt %v0, %v2
    %v5 = smt.and %v3, %v4
    %v6 = smt.declare_fun "view_hello" : !smt.bool
    %v7 = smt.eq %v6, %v5 : !smt.bool
    smt.assert %v7
    %v8 = smt.not %v6
    smt.assert %v8
    smt.check sat {} unknown {} unsat {}
  }
  // sentinel_hello: the final storage byte of "Hello" is the 0x00 terminator
  // origin: /home/hhh/repos/ship-of-theseus/HelloProof/sample/HelloWorld.clef:9:25
  smt.solver () : () -> () {
    smt.set_logic "QF_BV"
    %v0 = smt.bv.constant #smt.bv<0> : !smt.bv<8>
    %v1 = smt.bv.constant #smt.bv<0> : !smt.bv<8>
    %v2 = smt.eq %v0, %v1 : !smt.bv<8>
    %v3 = smt.declare_fun "sentinel_hello" : !smt.bool
    %v4 = smt.eq %v3, %v2 : !smt.bool
    smt.assert %v4
    %v5 = smt.not %v3
    smt.assert %v5
    smt.check sat {} unknown {} unsat {}
  }
  // storage_enter_your_name: storage for "Enter your name: " is exactly its logical length 17 plus one terminator byte (18 = 17 + 1)
  // origin: /home/hhh/repos/ship-of-theseus/HelloProof/sample/HelloWorld.clef:13:18
  smt.solver () : () -> () {
    smt.set_logic "QF_LIA"
    %v0 = smt.int.constant 18
    %v1 = smt.int.constant 17
    %v2 = smt.int.constant 1
    %v3 = smt.int.add %v1, %v2
    %v4 = smt.eq %v0, %v3 : !smt.int
    %v5 = smt.declare_fun "storage_enter_your_name" : !smt.bool
    %v6 = smt.eq %v5, %v4 : !smt.bool
    smt.assert %v6
    %v7 = smt.not %v5
    smt.assert %v7
    smt.check sat {} unknown {} unsat {}
  }
  // view_enter_your_name: the view handed to write() for "Enter your name: " is exactly 17 bytes and strictly inside its 18-byte storage (the terminator is never written)
  // origin: /home/hhh/repos/ship-of-theseus/HelloProof/sample/HelloWorld.clef:13:18
  smt.solver () : () -> () {
    smt.set_logic "QF_LIA"
    %v0 = smt.int.constant 17
    %v1 = smt.int.constant 17
    %v2 = smt.int.constant 18
    %v3 = smt.eq %v0, %v1 : !smt.int
    %v4 = smt.int.cmp lt %v0, %v2
    %v5 = smt.and %v3, %v4
    %v6 = smt.declare_fun "view_enter_your_name" : !smt.bool
    %v7 = smt.eq %v6, %v5 : !smt.bool
    smt.assert %v7
    %v8 = smt.not %v6
    smt.assert %v8
    smt.check sat {} unknown {} unsat {}
  }
  // sentinel_enter_your_name: the final storage byte of "Enter your name: " is the 0x00 terminator
  // origin: /home/hhh/repos/ship-of-theseus/HelloProof/sample/HelloWorld.clef:13:18
  smt.solver () : () -> () {
    smt.set_logic "QF_BV"
    %v0 = smt.bv.constant #smt.bv<0> : !smt.bv<8>
    %v1 = smt.bv.constant #smt.bv<0> : !smt.bv<8>
    %v2 = smt.eq %v0, %v1 : !smt.bv<8>
    %v3 = smt.declare_fun "sentinel_enter_your_name" : !smt.bool
    %v4 = smt.eq %v3, %v2 : !smt.bool
    smt.assert %v4
    %v5 = smt.not %v3
    smt.assert %v5
    smt.check sat {} unknown {} unsat {}
  }
  // storage_newline: storage for "\n" is exactly its logical length 1 plus one terminator byte (2 = 1 + 1)
  // origin: /home/hhh/repos/Fidelity.Platform/CPU/Linux/x86_64/Console.clef:34:29
  smt.solver () : () -> () {
    smt.set_logic "QF_LIA"
    %v0 = smt.int.constant 2
    %v1 = smt.int.constant 1
    %v2 = smt.int.constant 1
    %v3 = smt.int.add %v1, %v2
    %v4 = smt.eq %v0, %v3 : !smt.int
    %v5 = smt.declare_fun "storage_newline" : !smt.bool
    %v6 = smt.eq %v5, %v4 : !smt.bool
    smt.assert %v6
    %v7 = smt.not %v5
    smt.assert %v7
    smt.check sat {} unknown {} unsat {}
  }
  // view_newline: the view handed to write() for "\n" is exactly 1 bytes and strictly inside its 2-byte storage (the terminator is never written)
  // origin: /home/hhh/repos/Fidelity.Platform/CPU/Linux/x86_64/Console.clef:34:29
  smt.solver () : () -> () {
    smt.set_logic "QF_LIA"
    %v0 = smt.int.constant 1
    %v1 = smt.int.constant 1
    %v2 = smt.int.constant 2
    %v3 = smt.eq %v0, %v1 : !smt.int
    %v4 = smt.int.cmp lt %v0, %v2
    %v5 = smt.and %v3, %v4
    %v6 = smt.declare_fun "view_newline" : !smt.bool
    %v7 = smt.eq %v6, %v5 : !smt.bool
    smt.assert %v7
    %v8 = smt.not %v6
    smt.assert %v8
    smt.check sat {} unknown {} unsat {}
  }
  // sentinel_newline: the final storage byte of "\n" is the 0x00 terminator
  // origin: /home/hhh/repos/Fidelity.Platform/CPU/Linux/x86_64/Console.clef:34:29
  smt.solver () : () -> () {
    smt.set_logic "QF_BV"
    %v0 = smt.bv.constant #smt.bv<0> : !smt.bv<8>
    %v1 = smt.bv.constant #smt.bv<0> : !smt.bv<8>
    %v2 = smt.eq %v0, %v1 : !smt.bv<8>
    %v3 = smt.declare_fun "sentinel_newline" : !smt.bool
    %v4 = smt.eq %v3, %v2 : !smt.bool
    smt.assert %v4
    %v5 = smt.not %v3
    smt.assert %v5
    smt.check sat {} unknown {} unsat {}
  }
  // layout_user_strings: the 5 reachable string storages, laid out consecutively, occupy pairwise-disjoint ranges spanning exactly 31 bytes, within the 4096-byte capacity of the declared space rodata
  // origin: cpu-linux-x86_64:rodata
  smt.solver () : () -> () {
    smt.set_logic "QF_LIA"
    %v0 = smt.declare_fun "b0" : !smt.int
    %v1 = smt.declare_fun "b1" : !smt.int
    %v2 = smt.declare_fun "b2" : !smt.int
    %v3 = smt.declare_fun "b3" : !smt.int
    %v4 = smt.declare_fun "b4" : !smt.int
    %v5 = smt.int.constant 0
    %v6 = smt.int.cmp ge %v0, %v5
    smt.assert %v6
    %v7 = smt.int.constant 3
    %v8 = smt.int.add %v0, %v7
    %v9 = smt.eq %v1, %v8 : !smt.int
    smt.assert %v9
    %v10 = smt.int.constant 2
    %v11 = smt.int.add %v1, %v10
    %v12 = smt.eq %v2, %v11 : !smt.int
    smt.assert %v12
    %v13 = smt.int.constant 6
    %v14 = smt.int.add %v2, %v13
    %v15 = smt.eq %v3, %v14 : !smt.int
    smt.assert %v15
    %v16 = smt.int.constant 18
    %v17 = smt.int.add %v3, %v16
    %v18 = smt.eq %v4, %v17 : !smt.int
    smt.assert %v18
    %v19 = smt.int.constant 3
    %v20 = smt.int.add %v0, %v19
    %v21 = smt.int.cmp le %v20, %v1
    %v22 = smt.int.constant 2
    %v23 = smt.int.add %v1, %v22
    %v24 = smt.int.cmp le %v23, %v0
    %v25 = smt.or %v21, %v24
    %v26 = smt.int.constant 3
    %v27 = smt.int.add %v0, %v26
    %v28 = smt.int.cmp le %v27, %v2
    %v29 = smt.int.constant 6
    %v30 = smt.int.add %v2, %v29
    %v31 = smt.int.cmp le %v30, %v0
    %v32 = smt.or %v28, %v31
    %v33 = smt.int.constant 3
    %v34 = smt.int.add %v0, %v33
    %v35 = smt.int.cmp le %v34, %v3
    %v36 = smt.int.constant 18
    %v37 = smt.int.add %v3, %v36
    %v38 = smt.int.cmp le %v37, %v0
    %v39 = smt.or %v35, %v38
    %v40 = smt.int.constant 3
    %v41 = smt.int.add %v0, %v40
    %v42 = smt.int.cmp le %v41, %v4
    %v43 = smt.int.constant 2
    %v44 = smt.int.add %v4, %v43
    %v45 = smt.int.cmp le %v44, %v0
    %v46 = smt.or %v42, %v45
    %v47 = smt.int.constant 2
    %v48 = smt.int.add %v1, %v47
    %v49 = smt.int.cmp le %v48, %v2
    %v50 = smt.int.constant 6
    %v51 = smt.int.add %v2, %v50
    %v52 = smt.int.cmp le %v51, %v1
    %v53 = smt.or %v49, %v52
    %v54 = smt.int.constant 2
    %v55 = smt.int.add %v1, %v54
    %v56 = smt.int.cmp le %v55, %v3
    %v57 = smt.int.constant 18
    %v58 = smt.int.add %v3, %v57
    %v59 = smt.int.cmp le %v58, %v1
    %v60 = smt.or %v56, %v59
    %v61 = smt.int.constant 2
    %v62 = smt.int.add %v1, %v61
    %v63 = smt.int.cmp le %v62, %v4
    %v64 = smt.int.constant 2
    %v65 = smt.int.add %v4, %v64
    %v66 = smt.int.cmp le %v65, %v1
    %v67 = smt.or %v63, %v66
    %v68 = smt.int.constant 6
    %v69 = smt.int.add %v2, %v68
    %v70 = smt.int.cmp le %v69, %v3
    %v71 = smt.int.constant 18
    %v72 = smt.int.add %v3, %v71
    %v73 = smt.int.cmp le %v72, %v2
    %v74 = smt.or %v70, %v73
    %v75 = smt.int.constant 6
    %v76 = smt.int.add %v2, %v75
    %v77 = smt.int.cmp le %v76, %v4
    %v78 = smt.int.constant 2
    %v79 = smt.int.add %v4, %v78
    %v80 = smt.int.cmp le %v79, %v2
    %v81 = smt.or %v77, %v80
    %v82 = smt.int.constant 18
    %v83 = smt.int.add %v3, %v82
    %v84 = smt.int.cmp le %v83, %v4
    %v85 = smt.int.constant 2
    %v86 = smt.int.add %v4, %v85
    %v87 = smt.int.cmp le %v86, %v3
    %v88 = smt.or %v84, %v87
    %v89 = smt.int.constant 2
    %v90 = smt.int.add %v4, %v89
    %v91 = smt.int.constant 31
    %v92 = smt.int.add %v0, %v91
    %v93 = smt.eq %v90, %v92 : !smt.int
    %v95 = smt.and %v25, %v32, %v39, %v46, %v53, %v60, %v67, %v74, %v81, %v88
    %v96 = smt.int.constant 4096
    %v97 = smt.int.cmp le %v91, %v96
    %v94 = smt.and %v95, %v93, %v97
    %v98 = smt.declare_fun "layout_user_strings" : !smt.bool
    %v99 = smt.eq %v98, %v94 : !smt.bool
    smt.assert %v99
    %v100 = smt.not %v98
    smt.assert %v100
    smt.check sat {} unknown {} unsat {}
  }
  // concat_comma_space: for ANY operand lengths a, b >= 0, with b = 2 (", "), the two copy windows of this concatenation ([0,a) then [a,a+b)) lie within its (a+b)-byte allocation: a symbolic theorem over all runs, not a constant check
  // origin: /home/hhh/repos/ship-of-theseus/HelloProof/sample/HelloWorld.clef:7:24
  smt.solver () : () -> () {
    smt.set_logic "QF_LIA"
    %v0 = smt.declare_fun "len_l" : !smt.int
    %v1 = smt.declare_fun "len_r" : !smt.int
    %v2 = smt.declare_fun "alloc" : !smt.int
    %v3 = smt.int.constant 0
    %v4 = smt.int.cmp ge %v0, %v3
    smt.assert %v4
    %v5 = smt.int.cmp ge %v1, %v3
    smt.assert %v5
    %v11 = smt.int.constant 2
    %v12 = smt.eq %v1, %v11 : !smt.int
    smt.assert %v12
    %v6 = smt.int.add %v0, %v1
    %v7 = smt.eq %v2, %v6 : !smt.int
    smt.assert %v7
    %v8 = smt.int.cmp le %v0, %v2
    %v9 = smt.int.cmp le %v6, %v2
    %v10 = smt.and %v8, %v9
    %v13 = smt.declare_fun "concat_comma_space" : !smt.bool
    %v14 = smt.eq %v13, %v10 : !smt.bool
    smt.assert %v14
    %v15 = smt.not %v13
    smt.assert %v15
    smt.check sat {} unknown {} unsat {}
  }
  // concat_dynamic: for ANY operand lengths a, b >= 0, the two copy windows of this concatenation ([0,a) then [a,a+b)) lie within its (a+b)-byte allocation: a symbolic theorem over all runs, not a constant check
  // origin: /home/hhh/repos/ship-of-theseus/HelloProof/sample/HelloWorld.clef:7:24
  smt.solver () : () -> () {
    smt.set_logic "QF_LIA"
    %v0 = smt.declare_fun "len_l" : !smt.int
    %v1 = smt.declare_fun "len_r" : !smt.int
    %v2 = smt.declare_fun "alloc" : !smt.int
    %v3 = smt.int.constant 0
    %v4 = smt.int.cmp ge %v0, %v3
    smt.assert %v4
    %v5 = smt.int.cmp ge %v1, %v3
    smt.assert %v5
    %v6 = smt.int.add %v0, %v1
    %v7 = smt.eq %v2, %v6 : !smt.int
    smt.assert %v7
    %v8 = smt.int.cmp le %v0, %v2
    %v9 = smt.int.cmp le %v6, %v2
    %v10 = smt.and %v8, %v9
    %v11 = smt.declare_fun "concat_dynamic" : !smt.bool
    %v12 = smt.eq %v11, %v10 : !smt.bool
    smt.assert %v12
    %v13 = smt.not %v11
    smt.assert %v13
    smt.check sat {} unknown {} unsat {}
  }
  // concat_bang: for ANY operand lengths a, b >= 0, with b = 1 ("!"), the two copy windows of this concatenation ([0,a) then [a,a+b)) lie within its (a+b)-byte allocation: a symbolic theorem over all runs, not a constant check
  // origin: /home/hhh/repos/ship-of-theseus/HelloProof/sample/HelloWorld.clef:7:24
  smt.solver () : () -> () {
    smt.set_logic "QF_LIA"
    %v0 = smt.declare_fun "len_l" : !smt.int
    %v1 = smt.declare_fun "len_r" : !smt.int
    %v2 = smt.declare_fun "alloc" : !smt.int
    %v3 = smt.int.constant 0
    %v4 = smt.int.cmp ge %v0, %v3
    smt.assert %v4
    %v5 = smt.int.cmp ge %v1, %v3
    smt.assert %v5
    %v11 = smt.int.constant 1
    %v12 = smt.eq %v1, %v11 : !smt.int
    smt.assert %v12
    %v6 = smt.int.add %v0, %v1
    %v7 = smt.eq %v2, %v6 : !smt.int
    smt.assert %v7
    %v8 = smt.int.cmp le %v0, %v2
    %v9 = smt.int.cmp le %v6, %v2
    %v10 = smt.and %v8, %v9
    %v13 = smt.declare_fun "concat_bang" : !smt.bool
    %v14 = smt.eq %v13, %v10 : !smt.bool
    smt.assert %v14
    %v15 = smt.not %v13
    smt.assert %v15
    smt.check sat {} unknown {} unsat {}
  }
}
