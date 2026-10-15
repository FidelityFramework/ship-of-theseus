module @obligations {
  // capacity_positive_consolereadln: buffer consoleReadln declares a positive capacity (1024 > 0)
  // origin: cpu-linux-x86_64:consoleReadln
  smt.solver () : () -> () {
    smt.set_logic "QF_LIA"
    %v0_0 = smt.int.constant 1024
    %v0_1 = smt.int.constant 0
    %v0_2 = smt.int.cmp gt %v0_0, %v0_1
    %v0_3 = smt.declare_fun "capacity_positive_consolereadln" : !smt.bool
    %v0_4 = smt.eq %v0_3, %v0_2 : !smt.bool
    smt.assert %v0_4
    %v0_5 = smt.not %v0_3
    smt.assert %v0_5
    smt.check sat {} unknown {} unsat {}
  }
  // capacity_consolereadln: buffer consoleReadln declares capacity 1024, at most the capacity 4096 of its space arena
  // origin: cpu-linux-x86_64:consoleReadln
  smt.solver () : () -> () {
    smt.set_logic "QF_LIA"
    %v0_0 = smt.int.constant 1024
    %v0_1 = smt.int.constant 4096
    %v0_2 = smt.int.cmp le %v0_0, %v0_1
    %v0_3 = smt.declare_fun "capacity_consolereadln" : !smt.bool
    %v0_4 = smt.eq %v0_3, %v0_2 : !smt.bool
    smt.assert %v0_4
    %v0_5 = smt.not %v0_3
    smt.assert %v0_5
    smt.check sat {} unknown {} unsat {}
  }
  // input_bound_consolereadln: the count handed to the reader of consoleReadln is its declared capacity (1024), so the reader writes at most the allocation the same declaration sizes (1024)
  // origin: cpu-linux-x86_64:consoleReadln
  smt.solver () : () -> () {
    smt.set_logic "QF_LIA"
    %v0_0 = smt.int.constant 1024
    %v0_1 = smt.int.constant 1024
    %v0_2 = smt.int.cmp le %v0_0, %v0_1
    %v0_3 = smt.declare_fun "input_bound_consolereadln" : !smt.bool
    %v0_4 = smt.eq %v0_3, %v0_2 : !smt.bool
    smt.assert %v0_4
    %v0_5 = smt.not %v0_3
    smt.assert %v0_5
    smt.check sat {} unknown {} unsat {}
  }
  // input_copy_bound_consolereadln: for any successful read of r bytes into consoleReadln (1 <= r <= 1024), the trimmed copy of r - 1 bytes is within 1023 bytes
  // origin: cpu-linux-x86_64:consoleReadln
  smt.solver () : () -> () {
    smt.set_logic "QF_LIA"
    %v0_0 = smt.declare_fun "r" : !smt.int
    %v0_1 = smt.int.constant 1
    %v0_3 = smt.int.cmp ge %v0_0, %v0_1
    smt.assert %v0_3
    %v0_2 = smt.int.constant 1024
    %v0_4 = smt.int.cmp le %v0_0, %v0_2
    smt.assert %v0_4
    %v0_5 = smt.int.sub %v0_0, %v0_1
    %v0_6 = smt.int.constant 1023
    %v0_7 = smt.int.cmp le %v0_5, %v0_6
    %v0_8 = smt.declare_fun "input_copy_bound_consolereadln" : !smt.bool
    %v0_9 = smt.eq %v0_8, %v0_7 : !smt.bool
    smt.assert %v0_9
    %v0_10 = smt.not %v0_8
    smt.assert %v0_10
    smt.check sat {} unknown {} unsat {}
  }
  // storage_comma_space: storage for ", " is exactly its logical length 2 plus one terminator byte (3 = 2 + 1)
  // origin: /home/hhh/repos/ship-of-theseus/HelloProof/sample/HelloWorld.clef:7:33
  smt.solver () : () -> () {
    smt.set_logic "QF_LIA"
    %v0_0 = smt.int.constant 3
    %v0_1 = smt.int.constant 2
    %v0_2 = smt.int.constant 1
    %v0_3 = smt.int.add %v0_1, %v0_2
    %v0_4 = smt.eq %v0_0, %v0_3 : !smt.int
    %v0_5 = smt.declare_fun "storage_comma_space" : !smt.bool
    %v0_6 = smt.eq %v0_5, %v0_4 : !smt.bool
    smt.assert %v0_6
    %v0_7 = smt.not %v0_5
    smt.assert %v0_7
    smt.check sat {} unknown {} unsat {}
  }
  // view_comma_space: the view handed to write() for ", " is exactly 2 bytes and strictly inside its 3-byte storage (the terminator is never written)
  // origin: /home/hhh/repos/ship-of-theseus/HelloProof/sample/HelloWorld.clef:7:33
  smt.solver () : () -> () {
    smt.set_logic "QF_LIA"
    %v0_0 = smt.int.constant 2
    %v0_1 = smt.int.constant 2
    %v0_2 = smt.int.constant 3
    %v0_3 = smt.eq %v0_0, %v0_1 : !smt.int
    %v0_4 = smt.int.cmp lt %v0_0, %v0_2
    %v0_5 = smt.and %v0_3, %v0_4
    %v0_6 = smt.declare_fun "view_comma_space" : !smt.bool
    %v0_7 = smt.eq %v0_6, %v0_5 : !smt.bool
    smt.assert %v0_7
    %v0_8 = smt.not %v0_6
    smt.assert %v0_8
    smt.check sat {} unknown {} unsat {}
  }
  // sentinel_comma_space: the final storage byte of ", " is the 0x00 terminator
  // origin: /home/hhh/repos/ship-of-theseus/HelloProof/sample/HelloWorld.clef:7:33
  smt.solver () : () -> () {
    smt.set_logic "QF_BV"
    %v0_0 = smt.bv.constant #smt.bv<0> : !smt.bv<8>
    %v0_1 = smt.bv.constant #smt.bv<0> : !smt.bv<8>
    %v0_2 = smt.eq %v0_0, %v0_1 : !smt.bv<8>
    %v0_3 = smt.declare_fun "sentinel_comma_space" : !smt.bool
    %v0_4 = smt.eq %v0_3, %v0_2 : !smt.bool
    smt.assert %v0_4
    %v0_5 = smt.not %v0_3
    smt.assert %v0_5
    smt.check sat {} unknown {} unsat {}
  }
  // storage_bang: storage for "!" is exactly its logical length 1 plus one terminator byte (2 = 1 + 1)
  // origin: /home/hhh/repos/ship-of-theseus/HelloProof/sample/HelloWorld.clef:7:41
  smt.solver () : () -> () {
    smt.set_logic "QF_LIA"
    %v0_0 = smt.int.constant 2
    %v0_1 = smt.int.constant 1
    %v0_2 = smt.int.constant 1
    %v0_3 = smt.int.add %v0_1, %v0_2
    %v0_4 = smt.eq %v0_0, %v0_3 : !smt.int
    %v0_5 = smt.declare_fun "storage_bang" : !smt.bool
    %v0_6 = smt.eq %v0_5, %v0_4 : !smt.bool
    smt.assert %v0_6
    %v0_7 = smt.not %v0_5
    smt.assert %v0_7
    smt.check sat {} unknown {} unsat {}
  }
  // view_bang: the view handed to write() for "!" is exactly 1 bytes and strictly inside its 2-byte storage (the terminator is never written)
  // origin: /home/hhh/repos/ship-of-theseus/HelloProof/sample/HelloWorld.clef:7:41
  smt.solver () : () -> () {
    smt.set_logic "QF_LIA"
    %v0_0 = smt.int.constant 1
    %v0_1 = smt.int.constant 1
    %v0_2 = smt.int.constant 2
    %v0_3 = smt.eq %v0_0, %v0_1 : !smt.int
    %v0_4 = smt.int.cmp lt %v0_0, %v0_2
    %v0_5 = smt.and %v0_3, %v0_4
    %v0_6 = smt.declare_fun "view_bang" : !smt.bool
    %v0_7 = smt.eq %v0_6, %v0_5 : !smt.bool
    smt.assert %v0_7
    %v0_8 = smt.not %v0_6
    smt.assert %v0_8
    smt.check sat {} unknown {} unsat {}
  }
  // sentinel_bang: the final storage byte of "!" is the 0x00 terminator
  // origin: /home/hhh/repos/ship-of-theseus/HelloProof/sample/HelloWorld.clef:7:41
  smt.solver () : () -> () {
    smt.set_logic "QF_BV"
    %v0_0 = smt.bv.constant #smt.bv<0> : !smt.bv<8>
    %v0_1 = smt.bv.constant #smt.bv<0> : !smt.bv<8>
    %v0_2 = smt.eq %v0_0, %v0_1 : !smt.bv<8>
    %v0_3 = smt.declare_fun "sentinel_bang" : !smt.bool
    %v0_4 = smt.eq %v0_3, %v0_2 : !smt.bool
    smt.assert %v0_4
    %v0_5 = smt.not %v0_3
    smt.assert %v0_5
    smt.check sat {} unknown {} unsat {}
  }
  // storage_hello: storage for "Hello" is exactly its logical length 5 plus one terminator byte (6 = 5 + 1)
  // origin: /home/hhh/repos/ship-of-theseus/HelloProof/sample/HelloWorld.clef:9:25
  smt.solver () : () -> () {
    smt.set_logic "QF_LIA"
    %v0_0 = smt.int.constant 6
    %v0_1 = smt.int.constant 5
    %v0_2 = smt.int.constant 1
    %v0_3 = smt.int.add %v0_1, %v0_2
    %v0_4 = smt.eq %v0_0, %v0_3 : !smt.int
    %v0_5 = smt.declare_fun "storage_hello" : !smt.bool
    %v0_6 = smt.eq %v0_5, %v0_4 : !smt.bool
    smt.assert %v0_6
    %v0_7 = smt.not %v0_5
    smt.assert %v0_7
    smt.check sat {} unknown {} unsat {}
  }
  // view_hello: the view handed to write() for "Hello" is exactly 5 bytes and strictly inside its 6-byte storage (the terminator is never written)
  // origin: /home/hhh/repos/ship-of-theseus/HelloProof/sample/HelloWorld.clef:9:25
  smt.solver () : () -> () {
    smt.set_logic "QF_LIA"
    %v0_0 = smt.int.constant 5
    %v0_1 = smt.int.constant 5
    %v0_2 = smt.int.constant 6
    %v0_3 = smt.eq %v0_0, %v0_1 : !smt.int
    %v0_4 = smt.int.cmp lt %v0_0, %v0_2
    %v0_5 = smt.and %v0_3, %v0_4
    %v0_6 = smt.declare_fun "view_hello" : !smt.bool
    %v0_7 = smt.eq %v0_6, %v0_5 : !smt.bool
    smt.assert %v0_7
    %v0_8 = smt.not %v0_6
    smt.assert %v0_8
    smt.check sat {} unknown {} unsat {}
  }
  // sentinel_hello: the final storage byte of "Hello" is the 0x00 terminator
  // origin: /home/hhh/repos/ship-of-theseus/HelloProof/sample/HelloWorld.clef:9:25
  smt.solver () : () -> () {
    smt.set_logic "QF_BV"
    %v0_0 = smt.bv.constant #smt.bv<0> : !smt.bv<8>
    %v0_1 = smt.bv.constant #smt.bv<0> : !smt.bv<8>
    %v0_2 = smt.eq %v0_0, %v0_1 : !smt.bv<8>
    %v0_3 = smt.declare_fun "sentinel_hello" : !smt.bool
    %v0_4 = smt.eq %v0_3, %v0_2 : !smt.bool
    smt.assert %v0_4
    %v0_5 = smt.not %v0_3
    smt.assert %v0_5
    smt.check sat {} unknown {} unsat {}
  }
  // storage_enter_your_name: storage for "Enter your name: " is exactly its logical length 17 plus one terminator byte (18 = 17 + 1)
  // origin: /home/hhh/repos/ship-of-theseus/HelloProof/sample/HelloWorld.clef:13:18
  smt.solver () : () -> () {
    smt.set_logic "QF_LIA"
    %v0_0 = smt.int.constant 18
    %v0_1 = smt.int.constant 17
    %v0_2 = smt.int.constant 1
    %v0_3 = smt.int.add %v0_1, %v0_2
    %v0_4 = smt.eq %v0_0, %v0_3 : !smt.int
    %v0_5 = smt.declare_fun "storage_enter_your_name" : !smt.bool
    %v0_6 = smt.eq %v0_5, %v0_4 : !smt.bool
    smt.assert %v0_6
    %v0_7 = smt.not %v0_5
    smt.assert %v0_7
    smt.check sat {} unknown {} unsat {}
  }
  // view_enter_your_name: the view handed to write() for "Enter your name: " is exactly 17 bytes and strictly inside its 18-byte storage (the terminator is never written)
  // origin: /home/hhh/repos/ship-of-theseus/HelloProof/sample/HelloWorld.clef:13:18
  smt.solver () : () -> () {
    smt.set_logic "QF_LIA"
    %v0_0 = smt.int.constant 17
    %v0_1 = smt.int.constant 17
    %v0_2 = smt.int.constant 18
    %v0_3 = smt.eq %v0_0, %v0_1 : !smt.int
    %v0_4 = smt.int.cmp lt %v0_0, %v0_2
    %v0_5 = smt.and %v0_3, %v0_4
    %v0_6 = smt.declare_fun "view_enter_your_name" : !smt.bool
    %v0_7 = smt.eq %v0_6, %v0_5 : !smt.bool
    smt.assert %v0_7
    %v0_8 = smt.not %v0_6
    smt.assert %v0_8
    smt.check sat {} unknown {} unsat {}
  }
  // sentinel_enter_your_name: the final storage byte of "Enter your name: " is the 0x00 terminator
  // origin: /home/hhh/repos/ship-of-theseus/HelloProof/sample/HelloWorld.clef:13:18
  smt.solver () : () -> () {
    smt.set_logic "QF_BV"
    %v0_0 = smt.bv.constant #smt.bv<0> : !smt.bv<8>
    %v0_1 = smt.bv.constant #smt.bv<0> : !smt.bv<8>
    %v0_2 = smt.eq %v0_0, %v0_1 : !smt.bv<8>
    %v0_3 = smt.declare_fun "sentinel_enter_your_name" : !smt.bool
    %v0_4 = smt.eq %v0_3, %v0_2 : !smt.bool
    smt.assert %v0_4
    %v0_5 = smt.not %v0_3
    smt.assert %v0_5
    smt.check sat {} unknown {} unsat {}
  }
  // storage_newline: storage for "\n" is exactly its logical length 1 plus one terminator byte (2 = 1 + 1)
  // origin: /home/hhh/repos/Fidelity.Platform/CPU/Linux/x86_64/Console.clef:34:29
  smt.solver () : () -> () {
    smt.set_logic "QF_LIA"
    %v0_0 = smt.int.constant 2
    %v0_1 = smt.int.constant 1
    %v0_2 = smt.int.constant 1
    %v0_3 = smt.int.add %v0_1, %v0_2
    %v0_4 = smt.eq %v0_0, %v0_3 : !smt.int
    %v0_5 = smt.declare_fun "storage_newline" : !smt.bool
    %v0_6 = smt.eq %v0_5, %v0_4 : !smt.bool
    smt.assert %v0_6
    %v0_7 = smt.not %v0_5
    smt.assert %v0_7
    smt.check sat {} unknown {} unsat {}
  }
  // view_newline: the view handed to write() for "\n" is exactly 1 bytes and strictly inside its 2-byte storage (the terminator is never written)
  // origin: /home/hhh/repos/Fidelity.Platform/CPU/Linux/x86_64/Console.clef:34:29
  smt.solver () : () -> () {
    smt.set_logic "QF_LIA"
    %v0_0 = smt.int.constant 1
    %v0_1 = smt.int.constant 1
    %v0_2 = smt.int.constant 2
    %v0_3 = smt.eq %v0_0, %v0_1 : !smt.int
    %v0_4 = smt.int.cmp lt %v0_0, %v0_2
    %v0_5 = smt.and %v0_3, %v0_4
    %v0_6 = smt.declare_fun "view_newline" : !smt.bool
    %v0_7 = smt.eq %v0_6, %v0_5 : !smt.bool
    smt.assert %v0_7
    %v0_8 = smt.not %v0_6
    smt.assert %v0_8
    smt.check sat {} unknown {} unsat {}
  }
  // sentinel_newline: the final storage byte of "\n" is the 0x00 terminator
  // origin: /home/hhh/repos/Fidelity.Platform/CPU/Linux/x86_64/Console.clef:34:29
  smt.solver () : () -> () {
    smt.set_logic "QF_BV"
    %v0_0 = smt.bv.constant #smt.bv<0> : !smt.bv<8>
    %v0_1 = smt.bv.constant #smt.bv<0> : !smt.bv<8>
    %v0_2 = smt.eq %v0_0, %v0_1 : !smt.bv<8>
    %v0_3 = smt.declare_fun "sentinel_newline" : !smt.bool
    %v0_4 = smt.eq %v0_3, %v0_2 : !smt.bool
    smt.assert %v0_4
    %v0_5 = smt.not %v0_3
    smt.assert %v0_5
    smt.check sat {} unknown {} unsat {}
  }
  // layout_user_strings: the 5 reachable string storages, laid out consecutively, occupy pairwise-disjoint ranges spanning exactly 31 bytes, within the 4096-byte capacity of the declared space rodata
  // origin: cpu-linux-x86_64:rodata
  smt.solver () : () -> () {
    smt.set_logic "QF_LIA"
    %v0_0 = smt.declare_fun "b0" : !smt.int
    %v0_1 = smt.declare_fun "b1" : !smt.int
    %v0_2 = smt.declare_fun "b2" : !smt.int
    %v0_3 = smt.declare_fun "b3" : !smt.int
    %v0_4 = smt.declare_fun "b4" : !smt.int
    %v0_5 = smt.int.constant 0
    %v0_6 = smt.int.cmp ge %v0_0, %v0_5
    smt.assert %v0_6
    %v0_7 = smt.int.constant 3
    %v0_8 = smt.int.add %v0_0, %v0_7
    %v0_9 = smt.eq %v0_1, %v0_8 : !smt.int
    smt.assert %v0_9
    %v0_10 = smt.int.constant 2
    %v0_11 = smt.int.add %v0_1, %v0_10
    %v0_12 = smt.eq %v0_2, %v0_11 : !smt.int
    smt.assert %v0_12
    %v0_13 = smt.int.constant 6
    %v0_14 = smt.int.add %v0_2, %v0_13
    %v0_15 = smt.eq %v0_3, %v0_14 : !smt.int
    smt.assert %v0_15
    %v0_16 = smt.int.constant 18
    %v0_17 = smt.int.add %v0_3, %v0_16
    %v0_18 = smt.eq %v0_4, %v0_17 : !smt.int
    smt.assert %v0_18
    %v0_19 = smt.int.constant 3
    %v0_20 = smt.int.add %v0_0, %v0_19
    %v0_21 = smt.int.cmp le %v0_20, %v0_1
    %v0_22 = smt.int.constant 2
    %v0_23 = smt.int.add %v0_1, %v0_22
    %v0_24 = smt.int.cmp le %v0_23, %v0_0
    %v0_25 = smt.or %v0_21, %v0_24
    %v0_26 = smt.int.constant 3
    %v0_27 = smt.int.add %v0_0, %v0_26
    %v0_28 = smt.int.cmp le %v0_27, %v0_2
    %v0_29 = smt.int.constant 6
    %v0_30 = smt.int.add %v0_2, %v0_29
    %v0_31 = smt.int.cmp le %v0_30, %v0_0
    %v0_32 = smt.or %v0_28, %v0_31
    %v0_33 = smt.int.constant 3
    %v0_34 = smt.int.add %v0_0, %v0_33
    %v0_35 = smt.int.cmp le %v0_34, %v0_3
    %v0_36 = smt.int.constant 18
    %v0_37 = smt.int.add %v0_3, %v0_36
    %v0_38 = smt.int.cmp le %v0_37, %v0_0
    %v0_39 = smt.or %v0_35, %v0_38
    %v0_40 = smt.int.constant 3
    %v0_41 = smt.int.add %v0_0, %v0_40
    %v0_42 = smt.int.cmp le %v0_41, %v0_4
    %v0_43 = smt.int.constant 2
    %v0_44 = smt.int.add %v0_4, %v0_43
    %v0_45 = smt.int.cmp le %v0_44, %v0_0
    %v0_46 = smt.or %v0_42, %v0_45
    %v0_47 = smt.int.constant 2
    %v0_48 = smt.int.add %v0_1, %v0_47
    %v0_49 = smt.int.cmp le %v0_48, %v0_2
    %v0_50 = smt.int.constant 6
    %v0_51 = smt.int.add %v0_2, %v0_50
    %v0_52 = smt.int.cmp le %v0_51, %v0_1
    %v0_53 = smt.or %v0_49, %v0_52
    %v0_54 = smt.int.constant 2
    %v0_55 = smt.int.add %v0_1, %v0_54
    %v0_56 = smt.int.cmp le %v0_55, %v0_3
    %v0_57 = smt.int.constant 18
    %v0_58 = smt.int.add %v0_3, %v0_57
    %v0_59 = smt.int.cmp le %v0_58, %v0_1
    %v0_60 = smt.or %v0_56, %v0_59
    %v0_61 = smt.int.constant 2
    %v0_62 = smt.int.add %v0_1, %v0_61
    %v0_63 = smt.int.cmp le %v0_62, %v0_4
    %v0_64 = smt.int.constant 2
    %v0_65 = smt.int.add %v0_4, %v0_64
    %v0_66 = smt.int.cmp le %v0_65, %v0_1
    %v0_67 = smt.or %v0_63, %v0_66
    %v0_68 = smt.int.constant 6
    %v0_69 = smt.int.add %v0_2, %v0_68
    %v0_70 = smt.int.cmp le %v0_69, %v0_3
    %v0_71 = smt.int.constant 18
    %v0_72 = smt.int.add %v0_3, %v0_71
    %v0_73 = smt.int.cmp le %v0_72, %v0_2
    %v0_74 = smt.or %v0_70, %v0_73
    %v0_75 = smt.int.constant 6
    %v0_76 = smt.int.add %v0_2, %v0_75
    %v0_77 = smt.int.cmp le %v0_76, %v0_4
    %v0_78 = smt.int.constant 2
    %v0_79 = smt.int.add %v0_4, %v0_78
    %v0_80 = smt.int.cmp le %v0_79, %v0_2
    %v0_81 = smt.or %v0_77, %v0_80
    %v0_82 = smt.int.constant 18
    %v0_83 = smt.int.add %v0_3, %v0_82
    %v0_84 = smt.int.cmp le %v0_83, %v0_4
    %v0_85 = smt.int.constant 2
    %v0_86 = smt.int.add %v0_4, %v0_85
    %v0_87 = smt.int.cmp le %v0_86, %v0_3
    %v0_88 = smt.or %v0_84, %v0_87
    %v0_89 = smt.int.constant 2
    %v0_90 = smt.int.add %v0_4, %v0_89
    %v0_91 = smt.int.constant 31
    %v0_92 = smt.int.add %v0_0, %v0_91
    %v0_93 = smt.eq %v0_90, %v0_92 : !smt.int
    %v0_95 = smt.and %v0_25, %v0_32, %v0_39, %v0_46, %v0_53, %v0_60, %v0_67, %v0_74, %v0_81, %v0_88
    %v0_96 = smt.int.constant 4096
    %v0_97 = smt.int.cmp le %v0_91, %v0_96
    %v0_94 = smt.and %v0_95, %v0_93, %v0_97
    %v0_98 = smt.declare_fun "layout_user_strings" : !smt.bool
    %v0_99 = smt.eq %v0_98, %v0_94 : !smt.bool
    smt.assert %v0_99
    %v0_100 = smt.not %v0_98
    smt.assert %v0_100
    smt.check sat {} unknown {} unsat {}
  }
  // concat_comma_space: for ANY operand lengths a, b >= 0, with b = 2 (", "), the two copy windows of this concatenation ([0,a) then [a,a+b)) lie within its (a+b)-byte allocation: a symbolic theorem over all runs, not a constant check
  // origin: /home/hhh/repos/ship-of-theseus/HelloProof/sample/HelloWorld.clef:7:24
  smt.solver () : () -> () {
    smt.set_logic "QF_LIA"
    %v0_0 = smt.declare_fun "len_l" : !smt.int
    %v0_1 = smt.declare_fun "len_r" : !smt.int
    %v0_2 = smt.declare_fun "alloc" : !smt.int
    %v0_3 = smt.int.constant 0
    %v0_4 = smt.int.cmp ge %v0_0, %v0_3
    smt.assert %v0_4
    %v0_5 = smt.int.cmp ge %v0_1, %v0_3
    smt.assert %v0_5
    %v0_11 = smt.int.constant 2
    %v0_12 = smt.eq %v0_1, %v0_11 : !smt.int
    smt.assert %v0_12
    %v0_6 = smt.int.add %v0_0, %v0_1
    %v0_7 = smt.eq %v0_2, %v0_6 : !smt.int
    smt.assert %v0_7
    %v0_8 = smt.int.cmp le %v0_0, %v0_2
    %v0_9 = smt.int.cmp le %v0_6, %v0_2
    %v0_10 = smt.and %v0_8, %v0_9
    %v0_13 = smt.declare_fun "concat_comma_space" : !smt.bool
    %v0_14 = smt.eq %v0_13, %v0_10 : !smt.bool
    smt.assert %v0_14
    %v0_15 = smt.not %v0_13
    smt.assert %v0_15
    smt.check sat {} unknown {} unsat {}
  }
  // concat_dynamic: for ANY operand lengths a, b >= 0, the two copy windows of this concatenation ([0,a) then [a,a+b)) lie within its (a+b)-byte allocation: a symbolic theorem over all runs, not a constant check
  // origin: /home/hhh/repos/ship-of-theseus/HelloProof/sample/HelloWorld.clef:7:24
  smt.solver () : () -> () {
    smt.set_logic "QF_LIA"
    %v0_0 = smt.declare_fun "len_l" : !smt.int
    %v0_1 = smt.declare_fun "len_r" : !smt.int
    %v0_2 = smt.declare_fun "alloc" : !smt.int
    %v0_3 = smt.int.constant 0
    %v0_4 = smt.int.cmp ge %v0_0, %v0_3
    smt.assert %v0_4
    %v0_5 = smt.int.cmp ge %v0_1, %v0_3
    smt.assert %v0_5
    %v0_6 = smt.int.add %v0_0, %v0_1
    %v0_7 = smt.eq %v0_2, %v0_6 : !smt.int
    smt.assert %v0_7
    %v0_8 = smt.int.cmp le %v0_0, %v0_2
    %v0_9 = smt.int.cmp le %v0_6, %v0_2
    %v0_10 = smt.and %v0_8, %v0_9
    %v0_11 = smt.declare_fun "concat_dynamic" : !smt.bool
    %v0_12 = smt.eq %v0_11, %v0_10 : !smt.bool
    smt.assert %v0_12
    %v0_13 = smt.not %v0_11
    smt.assert %v0_13
    smt.check sat {} unknown {} unsat {}
  }
  // concat_bang: for ANY operand lengths a, b >= 0, with b = 1 ("!"), the two copy windows of this concatenation ([0,a) then [a,a+b)) lie within its (a+b)-byte allocation: a symbolic theorem over all runs, not a constant check
  // origin: /home/hhh/repos/ship-of-theseus/HelloProof/sample/HelloWorld.clef:7:24
  smt.solver () : () -> () {
    smt.set_logic "QF_LIA"
    %v0_0 = smt.declare_fun "len_l" : !smt.int
    %v0_1 = smt.declare_fun "len_r" : !smt.int
    %v0_2 = smt.declare_fun "alloc" : !smt.int
    %v0_3 = smt.int.constant 0
    %v0_4 = smt.int.cmp ge %v0_0, %v0_3
    smt.assert %v0_4
    %v0_5 = smt.int.cmp ge %v0_1, %v0_3
    smt.assert %v0_5
    %v0_11 = smt.int.constant 1
    %v0_12 = smt.eq %v0_1, %v0_11 : !smt.int
    smt.assert %v0_12
    %v0_6 = smt.int.add %v0_0, %v0_1
    %v0_7 = smt.eq %v0_2, %v0_6 : !smt.int
    smt.assert %v0_7
    %v0_8 = smt.int.cmp le %v0_0, %v0_2
    %v0_9 = smt.int.cmp le %v0_6, %v0_2
    %v0_10 = smt.and %v0_8, %v0_9
    %v0_13 = smt.declare_fun "concat_bang" : !smt.bool
    %v0_14 = smt.eq %v0_13, %v0_10 : !smt.bool
    smt.assert %v0_14
    %v0_15 = smt.not %v0_13
    smt.assert %v0_15
    smt.check sat {} unknown {} unsat {}
  }
}
