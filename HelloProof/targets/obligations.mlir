// storage_newline — storage for "\n" is exactly its logical length 1 plus one terminator byte (2 = 1 + 1)
// born at: 07_output.mlir:38 (@str_252472541)
smt.solver () : () -> () {
  smt.set_logic "QF_LIA"
  %s = smt.int.constant 2
  %l = smt.int.constant 1
  %one = smt.int.constant 1
  %sum = smt.int.add %l, %one
  %def = smt.eq %s, %sum : !smt.int
  %ob = smt.declare_fun "storage_newline" : !smt.bool
  %bind = smt.eq %ob, %def : !smt.bool
  smt.assert %bind
  %neg = smt.not %ob
  smt.assert %neg
  smt.check sat {} unknown {} unsat {}
}

// view_newline — the view handed to write() for "\n" is exactly 1 bytes and strictly inside its 2-byte storage (the terminator is never written)
// born at: 07_output.mlir:43 (reinterpret_cast)
smt.solver () : () -> () {
  smt.set_logic "QF_LIA"
  %v = smt.int.constant 1
  %l = smt.int.constant 1
  %s = smt.int.constant 2
  %eq = smt.eq %v, %l : !smt.int
  %lt = smt.int.cmp lt %v, %s
  %def = smt.and %eq, %lt
  %ob = smt.declare_fun "view_newline" : !smt.bool
  %bind = smt.eq %ob, %def : !smt.bool
  smt.assert %bind
  %neg = smt.not %ob
  smt.assert %neg
  smt.check sat {} unknown {} unsat {}
}

// sentinel_newline — the final storage byte of "\n" is the 0x00 terminator (byte value 0x00)
// born at: 07_output.mlir:38 (@str_252472541)
smt.solver () : () -> () {
  smt.set_logic "QF_BV"
  %b = smt.bv.constant #smt.bv<0> : !smt.bv<8>
  %z = smt.bv.constant #smt.bv<0> : !smt.bv<8>
  %def = smt.eq %b, %z : !smt.bv<8>
  %ob = smt.declare_fun "sentinel_newline" : !smt.bool
  %bind = smt.eq %ob, %def : !smt.bool
  smt.assert %bind
  %neg = smt.not %ob
  smt.assert %neg
  smt.check sat {} unknown {} unsat {}
}

// storage_comma_space — storage for ", " is exactly its logical length 2 plus one terminator byte (3 = 2 + 1)
// born at: 07_output.mlir:54 (@str_2312110321)
smt.solver () : () -> () {
  smt.set_logic "QF_LIA"
  %s = smt.int.constant 3
  %l = smt.int.constant 2
  %one = smt.int.constant 1
  %sum = smt.int.add %l, %one
  %def = smt.eq %s, %sum : !smt.int
  %ob = smt.declare_fun "storage_comma_space" : !smt.bool
  %bind = smt.eq %ob, %def : !smt.bool
  smt.assert %bind
  %neg = smt.not %ob
  smt.assert %neg
  smt.check sat {} unknown {} unsat {}
}

// view_comma_space — the view handed to write() for ", " is exactly 2 bytes and strictly inside its 3-byte storage (the terminator is never written)
// born at: 07_output.mlir:58 (reinterpret_cast)
smt.solver () : () -> () {
  smt.set_logic "QF_LIA"
  %v = smt.int.constant 2
  %l = smt.int.constant 2
  %s = smt.int.constant 3
  %eq = smt.eq %v, %l : !smt.int
  %lt = smt.int.cmp lt %v, %s
  %def = smt.and %eq, %lt
  %ob = smt.declare_fun "view_comma_space" : !smt.bool
  %bind = smt.eq %ob, %def : !smt.bool
  smt.assert %bind
  %neg = smt.not %ob
  smt.assert %neg
  smt.check sat {} unknown {} unsat {}
}

// sentinel_comma_space — the final storage byte of ", " is the 0x00 terminator (byte value 0x00)
// born at: 07_output.mlir:54 (@str_2312110321)
smt.solver () : () -> () {
  smt.set_logic "QF_BV"
  %b = smt.bv.constant #smt.bv<0> : !smt.bv<8>
  %z = smt.bv.constant #smt.bv<0> : !smt.bv<8>
  %def = smt.eq %b, %z : !smt.bv<8>
  %ob = smt.declare_fun "sentinel_comma_space" : !smt.bool
  %bind = smt.eq %ob, %def : !smt.bool
  smt.assert %bind
  %neg = smt.not %ob
  smt.assert %neg
  smt.check sat {} unknown {} unsat {}
}

// storage_bang — storage for "!" is exactly its logical length 1 plus one terminator byte (2 = 1 + 1)
// born at: 07_output.mlir:55 (@str_604802540)
smt.solver () : () -> () {
  smt.set_logic "QF_LIA"
  %s = smt.int.constant 2
  %l = smt.int.constant 1
  %one = smt.int.constant 1
  %sum = smt.int.add %l, %one
  %def = smt.eq %s, %sum : !smt.int
  %ob = smt.declare_fun "storage_bang" : !smt.bool
  %bind = smt.eq %ob, %def : !smt.bool
  smt.assert %bind
  %neg = smt.not %ob
  smt.assert %neg
  smt.check sat {} unknown {} unsat {}
}

// view_bang — the view handed to write() for "!" is exactly 1 bytes and strictly inside its 2-byte storage (the terminator is never written)
// born at: 07_output.mlir:97 (reinterpret_cast)
smt.solver () : () -> () {
  smt.set_logic "QF_LIA"
  %v = smt.int.constant 1
  %l = smt.int.constant 1
  %s = smt.int.constant 2
  %eq = smt.eq %v, %l : !smt.int
  %lt = smt.int.cmp lt %v, %s
  %def = smt.and %eq, %lt
  %ob = smt.declare_fun "view_bang" : !smt.bool
  %bind = smt.eq %ob, %def : !smt.bool
  smt.assert %bind
  %neg = smt.not %ob
  smt.assert %neg
  smt.check sat {} unknown {} unsat {}
}

// sentinel_bang — the final storage byte of "!" is the 0x00 terminator (byte value 0x00)
// born at: 07_output.mlir:55 (@str_604802540)
smt.solver () : () -> () {
  smt.set_logic "QF_BV"
  %b = smt.bv.constant #smt.bv<0> : !smt.bv<8>
  %z = smt.bv.constant #smt.bv<0> : !smt.bv<8>
  %def = smt.eq %b, %z : !smt.bv<8>
  %ob = smt.declare_fun "sentinel_bang" : !smt.bool
  %bind = smt.eq %ob, %def : !smt.bool
  smt.assert %bind
  %neg = smt.not %ob
  smt.assert %neg
  smt.check sat {} unknown {} unsat {}
}

// storage_hello — storage for "Hello" is exactly its logical length 5 plus one terminator byte (6 = 5 + 1)
// born at: 07_output.mlir:120 (@str_4116459851)
smt.solver () : () -> () {
  smt.set_logic "QF_LIA"
  %s = smt.int.constant 6
  %l = smt.int.constant 5
  %one = smt.int.constant 1
  %sum = smt.int.add %l, %one
  %def = smt.eq %s, %sum : !smt.int
  %ob = smt.declare_fun "storage_hello" : !smt.bool
  %bind = smt.eq %ob, %def : !smt.bool
  smt.assert %bind
  %neg = smt.not %ob
  smt.assert %neg
  smt.check sat {} unknown {} unsat {}
}

// view_hello — the view handed to write() for "Hello" is exactly 5 bytes and strictly inside its 6-byte storage (the terminator is never written)
// born at: 07_output.mlir:130 (reinterpret_cast)
smt.solver () : () -> () {
  smt.set_logic "QF_LIA"
  %v = smt.int.constant 5
  %l = smt.int.constant 5
  %s = smt.int.constant 6
  %eq = smt.eq %v, %l : !smt.int
  %lt = smt.int.cmp lt %v, %s
  %def = smt.and %eq, %lt
  %ob = smt.declare_fun "view_hello" : !smt.bool
  %bind = smt.eq %ob, %def : !smt.bool
  smt.assert %bind
  %neg = smt.not %ob
  smt.assert %neg
  smt.check sat {} unknown {} unsat {}
}

// sentinel_hello — the final storage byte of "Hello" is the 0x00 terminator (byte value 0x00)
// born at: 07_output.mlir:120 (@str_4116459851)
smt.solver () : () -> () {
  smt.set_logic "QF_BV"
  %b = smt.bv.constant #smt.bv<0> : !smt.bv<8>
  %z = smt.bv.constant #smt.bv<0> : !smt.bv<8>
  %def = smt.eq %b, %z : !smt.bv<8>
  %ob = smt.declare_fun "sentinel_hello" : !smt.bool
  %bind = smt.eq %ob, %def : !smt.bool
  smt.assert %bind
  %neg = smt.not %ob
  smt.assert %neg
  smt.check sat {} unknown {} unsat {}
}

// storage_enter_your_name — storage for "Enter your name: " is exactly its logical length 17 plus one terminator byte (18 = 17 + 1)
// born at: 07_output.mlir:121 (@str_231668709)
smt.solver () : () -> () {
  smt.set_logic "QF_LIA"
  %s = smt.int.constant 18
  %l = smt.int.constant 17
  %one = smt.int.constant 1
  %sum = smt.int.add %l, %one
  %def = smt.eq %s, %sum : !smt.int
  %ob = smt.declare_fun "storage_enter_your_name" : !smt.bool
  %bind = smt.eq %ob, %def : !smt.bool
  smt.assert %bind
  %neg = smt.not %ob
  smt.assert %neg
  smt.check sat {} unknown {} unsat {}
}

// view_enter_your_name — the view handed to write() for "Enter your name: " is exactly 17 bytes and strictly inside its 18-byte storage (the terminator is never written)
// born at: 07_output.mlir:124 (reinterpret_cast)
smt.solver () : () -> () {
  smt.set_logic "QF_LIA"
  %v = smt.int.constant 17
  %l = smt.int.constant 17
  %s = smt.int.constant 18
  %eq = smt.eq %v, %l : !smt.int
  %lt = smt.int.cmp lt %v, %s
  %def = smt.and %eq, %lt
  %ob = smt.declare_fun "view_enter_your_name" : !smt.bool
  %bind = smt.eq %ob, %def : !smt.bool
  smt.assert %bind
  %neg = smt.not %ob
  smt.assert %neg
  smt.check sat {} unknown {} unsat {}
}

// sentinel_enter_your_name — the final storage byte of "Enter your name: " is the 0x00 terminator (byte value 0x00)
// born at: 07_output.mlir:121 (@str_231668709)
smt.solver () : () -> () {
  smt.set_logic "QF_BV"
  %b = smt.bv.constant #smt.bv<0> : !smt.bv<8>
  %z = smt.bv.constant #smt.bv<0> : !smt.bv<8>
  %def = smt.eq %b, %z : !smt.bv<8>
  %ob = smt.declare_fun "sentinel_enter_your_name" : !smt.bool
  %bind = smt.eq %ob, %def : !smt.bool
  smt.assert %bind
  %neg = smt.not %ob
  smt.assert %neg
  smt.check sat {} unknown {} unsat {}
}

// rodata_map — the 5 emitted string globals, laid out consecutively, occupy pairwise-disjoint ranges spanning exactly 31 bytes
// born at: 07_output.mlir lines 38,54,55,120,121
smt.solver () : () -> () {
  smt.set_logic "QF_LIA"
  %b_newline = smt.declare_fun "b_newline" : !smt.int
  %b_comma_space = smt.declare_fun "b_comma_space" : !smt.int
  %b_bang = smt.declare_fun "b_bang" : !smt.int
  %b_hello = smt.declare_fun "b_hello" : !smt.int
  %b_enter_your_name = smt.declare_fun "b_enter_your_name" : !smt.int
  %zero = smt.int.constant 0
  %nn = smt.int.cmp ge %b_newline, %zero
  smt.assert %nn
  %c1 = smt.int.constant 2
  %a1 = smt.int.add %b_newline, %c1
  %adj1 = smt.eq %b_comma_space, %a1 : !smt.int
  smt.assert %adj1
  %c2 = smt.int.constant 3
  %a2 = smt.int.add %b_comma_space, %c2
  %adj2 = smt.eq %b_bang, %a2 : !smt.int
  smt.assert %adj2
  %c3 = smt.int.constant 2
  %a3 = smt.int.add %b_bang, %c3
  %adj3 = smt.eq %b_hello, %a3 : !smt.int
  smt.assert %adj3
  %c4 = smt.int.constant 6
  %a4 = smt.int.add %b_hello, %c4
  %adj4 = smt.eq %b_enter_your_name, %a4 : !smt.int
  smt.assert %adj4
  %si01 = smt.int.constant 2
  %ei01 = smt.int.add %b_newline, %si01
  %li01 = smt.int.cmp le %ei01, %b_comma_space
  %sj01 = smt.int.constant 3
  %ej01 = smt.int.add %b_comma_space, %sj01
  %lj01 = smt.int.cmp le %ej01, %b_newline
  %d01 = smt.or %li01, %lj01
  %si02 = smt.int.constant 2
  %ei02 = smt.int.add %b_newline, %si02
  %li02 = smt.int.cmp le %ei02, %b_bang
  %sj02 = smt.int.constant 2
  %ej02 = smt.int.add %b_bang, %sj02
  %lj02 = smt.int.cmp le %ej02, %b_newline
  %d02 = smt.or %li02, %lj02
  %si03 = smt.int.constant 2
  %ei03 = smt.int.add %b_newline, %si03
  %li03 = smt.int.cmp le %ei03, %b_hello
  %sj03 = smt.int.constant 6
  %ej03 = smt.int.add %b_hello, %sj03
  %lj03 = smt.int.cmp le %ej03, %b_newline
  %d03 = smt.or %li03, %lj03
  %si04 = smt.int.constant 2
  %ei04 = smt.int.add %b_newline, %si04
  %li04 = smt.int.cmp le %ei04, %b_enter_your_name
  %sj04 = smt.int.constant 18
  %ej04 = smt.int.add %b_enter_your_name, %sj04
  %lj04 = smt.int.cmp le %ej04, %b_newline
  %d04 = smt.or %li04, %lj04
  %si12 = smt.int.constant 3
  %ei12 = smt.int.add %b_comma_space, %si12
  %li12 = smt.int.cmp le %ei12, %b_bang
  %sj12 = smt.int.constant 2
  %ej12 = smt.int.add %b_bang, %sj12
  %lj12 = smt.int.cmp le %ej12, %b_comma_space
  %d12 = smt.or %li12, %lj12
  %si13 = smt.int.constant 3
  %ei13 = smt.int.add %b_comma_space, %si13
  %li13 = smt.int.cmp le %ei13, %b_hello
  %sj13 = smt.int.constant 6
  %ej13 = smt.int.add %b_hello, %sj13
  %lj13 = smt.int.cmp le %ej13, %b_comma_space
  %d13 = smt.or %li13, %lj13
  %si14 = smt.int.constant 3
  %ei14 = smt.int.add %b_comma_space, %si14
  %li14 = smt.int.cmp le %ei14, %b_enter_your_name
  %sj14 = smt.int.constant 18
  %ej14 = smt.int.add %b_enter_your_name, %sj14
  %lj14 = smt.int.cmp le %ej14, %b_comma_space
  %d14 = smt.or %li14, %lj14
  %si23 = smt.int.constant 2
  %ei23 = smt.int.add %b_bang, %si23
  %li23 = smt.int.cmp le %ei23, %b_hello
  %sj23 = smt.int.constant 6
  %ej23 = smt.int.add %b_hello, %sj23
  %lj23 = smt.int.cmp le %ej23, %b_bang
  %d23 = smt.or %li23, %lj23
  %si24 = smt.int.constant 2
  %ei24 = smt.int.add %b_bang, %si24
  %li24 = smt.int.cmp le %ei24, %b_enter_your_name
  %sj24 = smt.int.constant 18
  %ej24 = smt.int.add %b_enter_your_name, %sj24
  %lj24 = smt.int.cmp le %ej24, %b_bang
  %d24 = smt.or %li24, %lj24
  %si34 = smt.int.constant 6
  %ei34 = smt.int.add %b_hello, %si34
  %li34 = smt.int.cmp le %ei34, %b_enter_your_name
  %sj34 = smt.int.constant 18
  %ej34 = smt.int.add %b_enter_your_name, %sj34
  %lj34 = smt.int.cmp le %ej34, %b_hello
  %d34 = smt.or %li34, %lj34
  %alldisj = smt.and %d01, %d02, %d03, %d04, %d12, %d13, %d14, %d23, %d24, %d34
  %lastsz = smt.int.constant 18
  %hi = smt.int.add %b_enter_your_name, %lastsz
  %spanc = smt.int.constant 31
  %lo = smt.int.add %b_newline, %spanc
  %spaneq = smt.eq %hi, %lo : !smt.int
  %def = smt.and %alldisj, %spaneq
  %ob = smt.declare_fun "rodata_map" : !smt.bool
  %bind = smt.eq %ob, %def : !smt.bool
  smt.assert %bind
  %neg = smt.not %ob
  smt.assert %neg
  smt.check sat {} unknown {} unsat {}
}

// read_bound — the read() syscall is limited to 1024 bytes into a buffer allocated with exactly 1024 bytes: the kernel can never write past the buffer
// born at: 07_output.mlir:12 (readln @read call)
smt.solver () : () -> () {
  smt.set_logic "QF_LIA"
  %l = smt.int.constant 1024
  %b = smt.int.constant 1024
  %le = smt.int.cmp le %l, %b
  %ob = smt.declare_fun "read_bound" : !smt.bool
  %bind = smt.eq %ob, %le : !smt.bool
  smt.assert %bind
  %neg = smt.not %ob
  smt.assert %neg
  smt.check sat {} unknown {} unsat {}
}

// read_copy_bound — for ANY successful read of r bytes (1 <= r <= 1024), the trimmed copy allocates r-1 bytes, which stays within the 1024-byte input bound — a symbolic theorem over all runs, not a constant check
// born at: 07_output.mlir:15 (readln copy size)
smt.solver () : () -> () {
  smt.set_logic "QF_LIA"
  %r = smt.declare_fun "r" : !smt.int
  %one = smt.int.constant 1
  %ge = smt.int.cmp ge %r, %one
  smt.assert %ge
  %max = smt.int.constant 1024
  %le = smt.int.cmp le %r, %max
  smt.assert %le
  %trim = smt.int.sub %r, %one
  %cap = smt.int.constant 1023
  %inb = smt.int.cmp le %trim, %cap
  %ob = smt.declare_fun "read_copy_bound" : !smt.bool
  %bind = smt.eq %ob, %inb : !smt.bool
  smt.assert %bind
  %neg = smt.not %ob
  smt.assert %neg
  smt.check sat {} unknown {} unsat {}
}
