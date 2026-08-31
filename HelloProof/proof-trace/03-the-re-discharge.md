# The Re-Discharge

A compiler turns source code into a program through a long series of rewrites, and the final result looks nothing like what you wrote. Prove a fact about the program before those rewrites begin and a fair question remains: why believe the fact survived them? The answer this repository gives is that the obligations travel with the program, written into the compiler's intermediate representation (the notation a compiler uses internally, between your source and the final machine code): checked once at the start, checked again on the far side, and in the full design re-validated at every rewrite along the way. This chapter follows `storage_hello` through both checks and the machinery that keeps its identity intact between them.

## The Design-Time Form

The compiler emits [`../sample/targets/intermediates/06b_obligations.smt2`](../sample/targets/intermediates/06b_obligations.smt2) during compilation. The [`storage_hello` scope](../sample/targets/intermediates/06b_obligations.smt2#L55), verbatim:

```smt2
; storage_hello: storage for "Hello" is exactly its logical length 5 plus one terminator byte (6 = 5 + 1)
; origin: /home/hhh/repos/ship-of-theseus/HelloProof/sample/HelloWorld.clef:9:25
(set-logic QF_LIA)
(declare-const storage_hello Bool)
(assert (= storage_hello (= 6 (+ 5 1))))
(assert (not storage_hello))
(check-sat)
```

Read it bottom-up. The anchor `storage_hello` is declared as a Boolean, bound by assertion to the fact it names, and then asserted false. At `(check-sat)`, cvc5 searches for a world in which the negation holds and answers `unsat`: no such world exists, so the obligation holds. The same refutation form serves all 31 obligations, and it is falsifiable: change the 6 to a 7 in a scratch copy and cvc5 answers `sat` for that scope.

## The Build-Time Form

The same obligation record was also transcribed into MLIR's `smt` dialect by the compiler's SMTTransfer, at [lines 96 through 110](../sample/targets/intermediates/09_obligations.mlir#L96-L110) of the verification module:

```mlir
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
```

The obligation is now compiler IR, in the same MLIR module system that carries the program itself. Stock `mlir-translate --export-smtlib` turns it back into SMT-LIB ([solver scope 6](../targets/exported_compiler.smt2#L67) of the exported file), and cvc5 discharges it a second time. Note `%v5`: the `smt.declare_fun` carries the anchor name through the dialect, and the exporter emits it verbatim.

## The Identity Check

The cross-check verifies, on every run, that each of the 19 anchor names in the compiler's ledger appears word-for-word in both the design-time SMT-LIB and the exported build-time form. The demo output line

```text
obligation identity (design-time SMT-LIB ≡ SMT-dialect export): PRESERVED
```

is that check reporting.

## The Certificates

cvc5 also emitted a proof object for every obligation, in the Alethe format: 19 under [`../targets/certs/design-time/`](../targets/certs/design-time/) from the compiler's 06b scopes, and 19 under [`../targets/certs/build-time/`](../targets/certs/build-time/) from the actual exported `smt`-dialect scopes — both certificate sets derive from compiler artifacts, never from a re-authored copy. The exception report's own checks are certified separately under [`../targets/certs/artifact/`](../targets/certs/artifact/). The first lines of [`storage_hello.alethe`](../targets/certs/design-time/storage_hello.alethe) show the shape: the two assumptions, then derivation steps (`equiv_pos2`, `refl`, resolution) ending in the empty clause. A certificate is the difference between "the solver said unsat" and "here is a derivation you can check without trusting the solver." Chapter 6 covers what checking them changes and what still depends on trust.

Each of these queries is a check over a few integers, with no objective to optimize and no space to search, and cvc5 settles the full set faster than the linker runs. Re-checking after every rewrite therefore stays affordable as a default. Trust in the output stops depending on distance from the source: the same named fact, checked at both ends, gives the bottom of the toolchain the same standing the type checker gives the top.

## Checking This Chapter

```sh
cvc5 ../sample/targets/intermediates/06b_obligations.smt2       # 19 x unsat
mlir-opt ../sample/targets/intermediates/09_obligations.mlir -o /dev/null
mlir-translate --export-smtlib ../sample/targets/intermediates/09_obligations.mlir | cvc5 --lang smt2 -
head -8 ../targets/certs/design-time/storage_hello.alethe
```
