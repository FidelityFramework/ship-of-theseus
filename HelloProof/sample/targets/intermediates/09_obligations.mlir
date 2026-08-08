module @obligations {
  // storage_comma_space — storage for ", " is exactly its logical length 2 plus one terminator byte (3 = 2 + 1)
  // born at: /home/hhh/repos/ship-of-theseus/HelloProof/sample/HelloWorld.clef:12:33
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
  // view_comma_space — the view handed to write() for ", " is exactly 2 bytes and strictly inside its 3-byte storage (the terminator is never written)
  // born at: /home/hhh/repos/ship-of-theseus/HelloProof/sample/HelloWorld.clef:12:33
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
  // sentinel_comma_space — the final storage byte of ", " is the 0x00 terminator
  // born at: /home/hhh/repos/ship-of-theseus/HelloProof/sample/HelloWorld.clef:12:33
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
  // storage_bang — storage for "!" is exactly its logical length 1 plus one terminator byte (2 = 1 + 1)
  // born at: /home/hhh/repos/ship-of-theseus/HelloProof/sample/HelloWorld.clef:12:41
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
  // view_bang — the view handed to write() for "!" is exactly 1 bytes and strictly inside its 2-byte storage (the terminator is never written)
  // born at: /home/hhh/repos/ship-of-theseus/HelloProof/sample/HelloWorld.clef:12:41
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
  // sentinel_bang — the final storage byte of "!" is the 0x00 terminator
  // born at: /home/hhh/repos/ship-of-theseus/HelloProof/sample/HelloWorld.clef:12:41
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
  // storage_hello — storage for "Hello" is exactly its logical length 5 plus one terminator byte (6 = 5 + 1)
  // born at: /home/hhh/repos/ship-of-theseus/HelloProof/sample/HelloWorld.clef:15:25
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
  // view_hello — the view handed to write() for "Hello" is exactly 5 bytes and strictly inside its 6-byte storage (the terminator is never written)
  // born at: /home/hhh/repos/ship-of-theseus/HelloProof/sample/HelloWorld.clef:15:25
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
  // sentinel_hello — the final storage byte of "Hello" is the 0x00 terminator
  // born at: /home/hhh/repos/ship-of-theseus/HelloProof/sample/HelloWorld.clef:15:25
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
  // storage_enter_your_name — storage for "Enter your name: " is exactly its logical length 17 plus one terminator byte (18 = 17 + 1)
  // born at: /home/hhh/repos/ship-of-theseus/HelloProof/sample/HelloWorld.clef:19:18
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
  // view_enter_your_name — the view handed to write() for "Enter your name: " is exactly 17 bytes and strictly inside its 18-byte storage (the terminator is never written)
  // born at: /home/hhh/repos/ship-of-theseus/HelloProof/sample/HelloWorld.clef:19:18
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
  // sentinel_enter_your_name — the final storage byte of "Enter your name: " is the 0x00 terminator
  // born at: /home/hhh/repos/ship-of-theseus/HelloProof/sample/HelloWorld.clef:19:18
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
  // layout_user_strings — the 4 user string storages, laid out consecutively, occupy pairwise-disjoint ranges spanning exactly 29 bytes
  // born at: HelloWorld.clef (all reachable string literals)
  smt.solver () : () -> () {
    smt.set_logic "QF_LIA"
    %v0 = smt.declare_fun "b0" : !smt.int
    %v1 = smt.declare_fun "b1" : !smt.int
    %v2 = smt.declare_fun "b2" : !smt.int
    %v3 = smt.declare_fun "b3" : !smt.int
    %v4 = smt.int.constant 0
    %v5 = smt.int.cmp ge %v0, %v4
    smt.assert %v5
    %v6 = smt.int.constant 3
    %v7 = smt.int.add %v0, %v6
    %v8 = smt.eq %v1, %v7 : !smt.int
    smt.assert %v8
    %v9 = smt.int.constant 2
    %v10 = smt.int.add %v1, %v9
    %v11 = smt.eq %v2, %v10 : !smt.int
    smt.assert %v11
    %v12 = smt.int.constant 6
    %v13 = smt.int.add %v2, %v12
    %v14 = smt.eq %v3, %v13 : !smt.int
    smt.assert %v14
    %v15 = smt.int.constant 3
    %v16 = smt.int.add %v0, %v15
    %v17 = smt.int.cmp le %v16, %v1
    %v18 = smt.int.constant 2
    %v19 = smt.int.add %v1, %v18
    %v20 = smt.int.cmp le %v19, %v0
    %v21 = smt.or %v17, %v20
    %v22 = smt.int.constant 3
    %v23 = smt.int.add %v0, %v22
    %v24 = smt.int.cmp le %v23, %v2
    %v25 = smt.int.constant 6
    %v26 = smt.int.add %v2, %v25
    %v27 = smt.int.cmp le %v26, %v0
    %v28 = smt.or %v24, %v27
    %v29 = smt.int.constant 3
    %v30 = smt.int.add %v0, %v29
    %v31 = smt.int.cmp le %v30, %v3
    %v32 = smt.int.constant 18
    %v33 = smt.int.add %v3, %v32
    %v34 = smt.int.cmp le %v33, %v0
    %v35 = smt.or %v31, %v34
    %v36 = smt.int.constant 2
    %v37 = smt.int.add %v1, %v36
    %v38 = smt.int.cmp le %v37, %v2
    %v39 = smt.int.constant 6
    %v40 = smt.int.add %v2, %v39
    %v41 = smt.int.cmp le %v40, %v1
    %v42 = smt.or %v38, %v41
    %v43 = smt.int.constant 2
    %v44 = smt.int.add %v1, %v43
    %v45 = smt.int.cmp le %v44, %v3
    %v46 = smt.int.constant 18
    %v47 = smt.int.add %v3, %v46
    %v48 = smt.int.cmp le %v47, %v1
    %v49 = smt.or %v45, %v48
    %v50 = smt.int.constant 6
    %v51 = smt.int.add %v2, %v50
    %v52 = smt.int.cmp le %v51, %v3
    %v53 = smt.int.constant 18
    %v54 = smt.int.add %v3, %v53
    %v55 = smt.int.cmp le %v54, %v2
    %v56 = smt.or %v52, %v55
    %v57 = smt.int.constant 18
    %v58 = smt.int.add %v3, %v57
    %v59 = smt.int.constant 29
    %v60 = smt.int.add %v0, %v59
    %v61 = smt.eq %v58, %v60 : !smt.int
    %v63 = smt.and %v21, %v28, %v35, %v42, %v49, %v56
    %v62 = smt.and %v63, %v61
    %v64 = smt.declare_fun "layout_user_strings" : !smt.bool
    %v65 = smt.eq %v64, %v62 : !smt.bool
    smt.assert %v65
    %v66 = smt.not %v64
    smt.assert %v66
    smt.check sat {} unknown {} unsat {}
  }
}
