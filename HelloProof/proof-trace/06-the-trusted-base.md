# The Trusted Base

When a test suite goes green, the trust sits in the test runner: a bug there would mean a green run over broken code, and nobody re-checks the runner on every run. Proof tooling has the same shape and a name for it. The trusted base is everything you are relying on without proof (the literature says trusted computing base, or TCB). A proof moves trust rather than removing it, into fewer and smaller components, each simple enough to inspect.

Each verdict in the demo output rests on a component of that kind.

| stage | verdict shown | trusted component |
| --- | --- | --- |
| design-time dispatch | 13 × `unsat` | cvc5 |
| build-time dispatch | 13 × `unsat` (the record re-discharged from the exported `smt` dialect) | cvc5 and `mlir-translate --export-smtlib` |
| obligation identity | `PRESERVED` | the clerk's word-boundary match of ledger ids in both texts |
| reconciliation | 13 × `OK` | the clerk's extraction of artifact values (regex over 07, readelf/objdump) |
| exception report | 6 × `unsat` (5 detected leaks, 1 realization schema) | cvc5, and the leak classification itself |
| certificates | 32 `.alethe` files | an Alethe proof checker, in place of cvc5 |
| Rocq coda | `CHECKED` | the Rocq kernel, plus the clerk's ELF extraction |

## The Solver

QF_LIA and QF_BV are decidable fragments of logic: questions asked in them always have computable answers. A solver for them is sound and complete, meaning it never reports a wrong verdict and never fails to reach one, so `unsat` is a fact about the mathematics rather than a best effort. The obligations were designed into these fragments for that reason. cvc5 is still a large program to trust, which is what the certificates address.

## The Exporter

The build-time route adds `mlir-translate`. Two checks narrow that trust: the exported formulas are re-discharged, and the anchor names are verified present on both sides. Formula-level equivalence between the two forms can be read by eye, scope against scope. No machine checks it today.

## The Certificates

Each `.alethe` file is the proof itself: a chain of inference steps from the scope's assumptions to a contradiction. Checking one replaces trust in cvc5 with trust in a checker far smaller than a solver. The certificates are committed so anyone can run a checker against them. Machine-checked import into a proof assistant (the SMTCoq lineage) is unbuilt.

## The Rocq Step

Rocq reproves the obligations against the memory map extracted from the ELF. Rocq checks each proof in its kernel, a deliberately small core that every accepted proof must pass through. The extraction that produced the statements (readelf and objdump output, parsed by the harness into definitions) is trusted, unverified code. A certification lab would replace that extraction with its own tooling and re-derive the model. The artifacts are committed to keep that re-derivation cheap.

## The Compiler

A compiler correctness proof is on our roadmap: it comes after self-hosting. What runs today is the per-artifact check: each compilation's outputs are validated at design time and through the build, with obligations whose identity survives the trip, so a compiler bug that broke the string discipline would surface as a failing obligation in the artifacts. Our verification docs call this pattern verification as a compilation byproduct, and this repository is its smallest working instance as an initial proof of concept.

## Deeper Formalization

The work ahead: the obligation vocabulary will grow through all four 'tiers' of proofs we have designed (loop bounds, the `r = 0` path, allocation discipline), the design-time dispatch obligations mostly likely will be re-validated at each lowering pass rather than exported once, and certificate import into a proof assistant in a cohesive flow would close the last trust gap the table above leaves open.

For a technical executive the table above is the audit plan: the components to examine are enumerated, each is replaceable by something smaller, and the list shrinks on a concrete roadmap. Trust becomes a quantity with named parts.

## Checking This Chapter

```sh
ls ../targets/certs/design-time ../targets/certs/build-time | grep -c alethe
head -8 ../targets/certs/design-time/storage_hello.alethe
(cd ../targets/rocq && rocq compile MemoryMap.v && echo kernel-accepted)
```
