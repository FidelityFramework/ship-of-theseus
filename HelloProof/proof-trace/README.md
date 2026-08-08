# The Proof Trace

This directory steps through a small interactive program to a machine-checked statement about the binary it compiled. Every number, line reference, and address below comes from artifacts committed in this repository, and every chapter closes with commands that re-derive its claims with established tools.

The program is 25 lines of Clef ([`../sample/HelloWorld.clef`](../sample/HelloWorld.clef)). It contains no assertion, no contract, and no proof annotation. All 31 proof obligations in this repository were generated: 13 by the compiler itself while compiling, 18 by a harness analyzing what the compiler and linker produced. Our tier architecture treats verification as a compilation byproduct, and this repository runs that idea end to end at hello-world scale. The obligations sit in decidable logic fragments (QF_LIA and QF_BV), dispatched by cvc5, with the storage, sentinel, layout, and input-bound facts reproved in Rocq against the linked ELF binary.

The nanopass that generates these obligations, the `smt` dialect emission, and the harness are recent updates but coherent to our larger design. For now, the obligation vocabulary is deliberately small, and the in-editor surface is aspirational. That aside, what actually compiles and runs, executes end to end in about seven seconds. We see that as a good early sign.

## The Artifact Policy

A production repository would `.gitignore` the `targets/` directories. This one commits them by design. They are the evidence for every claim in these chapters.

| artifact | role in the walk |
| --- | --- |
| [`../sample/HelloWorld.clef`](../sample/HelloWorld.clef) | the program |
| [`../sample/targets/intermediates/06a_obligations.json`](../sample/targets/intermediates/06a_obligations.json) | the compiler's obligation ledger, with CWE cross-references |
| [`../sample/targets/intermediates/06b_obligations.smt2`](../sample/targets/intermediates/06b_obligations.smt2) | design-time form, solver-ready |
| [`../sample/targets/intermediates/09_obligations.mlir`](../sample/targets/intermediates/09_obligations.mlir) | build-time form, `smt` dialect IR |
| [`../sample/targets/intermediates/07_output.mlir`](../sample/targets/intermediates/07_output.mlir) | the lowered program the backend consumed |
| [`../targets/exported_compiler.smt2`](../targets/exported_compiler.smt2) | the build-time form after export |
| [`../targets/certs/`](../targets/certs/) | 31 Alethe proof certificates |
| [`../targets/rocq/MemoryMap.v`](../targets/rocq/MemoryMap.v) | the ELF memory map as Rocq definitions, obligations reproved |
| [`../targets/ledger.json`](../targets/ledger.json) | the harness ledger and the extracted ELF model |

## The Chapters

0. [The Crib Sheet](00-crib-sheet.md). The vocabulary, defined from zero, with a proper sidebar on why `unsat` is the ***good*** verdict.
1. [One String, Three Obligations](01-one-string-three-obligations.md). The composition unit: what `storage_hello`, `view_hello`, and `sentinel_hello` each state, and the small theorem the three form together.
2. [The Memory Map](02-the-memory-map.md). From a layout schema over symbolic base addresses to concrete addresses in `.rodata`, with every byte of the section accounted for.
3. [The Re-Discharge](03-the-re-discharge.md). The same obligation dispatched from two forms: compiler-emitted SMT-LIB at design time and `smt` dialect IR through the build, with anchor identity verified between them.
4. [The Input Bounds](04-the-input-bounds.md). The two obligations on the interactive path, including a theorem quantified over every successful read, and the precise boundary of what it proves.
5. [Memory Safety](05-memory-safety.md). What the language excludes by construction, what the obligations verify about the artifacts, what the hardware enforces at runtime, and what is not claimed.
6. [The Trusted Base](06-the-trusted-base.md). What you trust at each stage of the trail, what the certificates change, and where the formalization deepens from here.
7. [The Compliance View](07-the-compliance-view.md). The obligations pivoted by CWE, and how row-level proofs aggregate into class-level substantiation with the edges stated.

## Checking the Claims

`../run.sh` regenerates and re-dispatches everything 'from a cold start'. `cvc5` on either SMT file returns one `unsat` per obligation, and `rocq compile MemoryMap.v` re-checks the binary's memory map from first principles. The chapters assume nothing beyond the pinned toolchain in [`../PINS.md`](../PINS.md). Line anchors in the chapters cite the committed artifacts, so regenerating the artifacts calls for re-checking the anchors.
