# HelloProof

HelloProof compiles a simple Clef command line program to a native binary and carries proof obligations all the way to the binary. The compiler authors the obligations — once, in the Program Semantic Graph — and emits them in two forms: solver-ready SMT-LIB at design time, and `smt` dialect MLIR carried through the middle end. cvc5 discharges both forms, and emits a certificate for every proof. A reconciliation pass then checks the emitted program and the linked ELF against the compiler's ledger, entry by entry, and Rocq re-proves the results against the binary's **actual memory map**. Every obligation dispatched here is the compiler's own artifact: the sidecar script authors nothing that has a graph-side account. The demo runs the gauntlet, including full compilation, execution of the app, and the full proof exercise in about seven seconds.

```fsharp
module Examples.HelloWorldFullCurried

open Console

let greet prefix =                            // Curried greeting
    fun name ->
        Console.writeln $"{prefix}, {name}!"

let helloGreeter = greet "Hello"              // Partial application

[<EntryPoint>]
let main argv =
    Console.write "Enter your name: "
    let name = Console.readln()

    helloGreeter name
    0
```

The sample is the "enter your name" program from last year's talk: currying, partial application, string interpolation, console input. Same sailor, new ship.

![One run of run.sh: the compile, the interaction, 19 compiler obligations proven at both stages, cross-checked against the artifact, the two remaining coverage failures, and MemoryMap.v checked by Rocq](images/screenshot.png)
*(screenshot predates the reconciliation summary; recapture pending)*

## The Six Stages

`./run.sh` provides a coherent process to demonstrate the proof of concept:

1. **Obligations born in the PSG.** During `Composer compile -k`, the ProofObligations nanopass observes the Program Semantic Graph (PSG) and authors each obligation with its source position. This is the record: the single point of authorship. `storage_hello` cites `HelloWorld.clef:9:25`, the partial-application site.

2. **Design-time dispatch.** The compiler emits the obligations as solver-ready SMT-LIB (`06b_obligations.smt2`) and cvc5 discharges them. Each obligation is a named Boolean anchor whose negation is asserted, so `unsat` means the obligation holds.

3. **The re-discharge.** The same obligation records travel into MLIR's `smt` dialect as compiler IR (`09_obligations.mlir`), emitted by the same middle-end that emits the program. Stock `mlir-translate --export-smtlib` exports them and cvc5 re-discharges them. The anchor names come through byte-identical, and the summary verifies that identity on every run.

4. **Reconciliation.** A clerk pass extracts the artifact's values — emitted `memref.global` storages, view-cast sizes, sentinel bytes, the ELF placement — and checks them against the record, entry by entry. Extraction is clerical, not authorial: the propositions come from the ledger, the values from the artifact. Observable facts found in the artifact with **no design-time twin** are posted to an exception report as **detected leaks** — semantic content that reached the artifact from below the graph (today: the `readln` input bounds, fabricated by the `pSysReadline` witness instead of witnessed from graph structure). Layout facts (`rodata_map`) are about where the linker placed bytes — not observable behavior, and checkable only after linking — so they are artifact-side by nature, not by defect.

5. **Certificates.** cvc5 emits an Alethe proof object into `targets/certs/`: `design-time/` from the compiler's 06b scopes, `build-time/` from the actual exported `smt`-dialect scopes — both compiler artifacts — and `artifact/` for the exception report's own checks. Anyone with an Alethe checker can re-verify them.

6. **The Rocq coda.** The clerk extracts the memory map from the ELF and states it as Rocq definitions in `targets/rocq/MemoryMap.v`. The model covers every byte of `.rodata`: glibc's four-byte `_IO_stdin_used` stamp, the string globals, and the zero-filled alignment paddings. Rocq re-proves the obligations against the concrete addresses: storage sizes, terminator sentinels, pairwise disjointness, section containment, and a tiling lemma showing the extents cover the section exactly. A certification lab could run this step with its own tools and reach the same verdicts.

## Reading Order

| artifact | contents |
| --- | --- |
| `sample/HelloWorld.clef` | the program, 17 lines of Clef |
| `sample/targets/intermediates/06a_obligations.json` | the ledger: id, statement, source position, logic fragment, CWE cross-references |
| `sample/targets/intermediates/06b_obligations.smt2` | design-time form, compiler-emitted SMT-LIB |
| `sample/targets/intermediates/09_obligations.mlir` | build-time form, compiler-emitted `smt` dialect IR |
| `targets/exported_compiler.smt2` | the build-time form after `mlir-translate --export-smtlib` |
| `targets/artifact_checks.smt2` | the exception report's checks: detected leaks and the layout schema |
| `targets/ledger.json` | the reconciliation ledger: the record with verdicts and artifact facts, the exceptions, the ELF model |
| `targets/certs/{design-time,build-time,artifact}/` | per-obligation Alethe certificates (both record forms are compiler artifacts) |
| `targets/rocq/MemoryMap.v` | the ELF memory map as Rocq definitions, obligations reproved under Rocq 9.1 |
| [`proof-trace/`](proof-trace/) | the guided walk: a primer and seven chapters, every claim anchored to these artifacts |

`PINS.md` records the toolchain. The reconciliation clerk is the single file `src/Prover.fsx`, readable top to bottom; it authors no obligation that has a graph-side account.

## Deliberate Scope

The obligations are tailored to a specific scope here: string storage discipline, layout disjointness, input-buffer bounds, all in decidable QF_LIA and QF_BV fragments, all directly using compiler artifacts. This is the Tier 2 slice of the Fidelity Framework's "proofs for free" architecture, one facet of a larger design.

Three things are demonstrated in 'tier 2' here.

- Memory-safety evidence arrives with zero developer annotations: the program above carries no assertion and no contract in the source code, and every obligation in the record was authored **by the compiler, from the PSG**.
- The framework holds together across design time and build time: the same obligations, under the same names, discharged at both stages of the lowering pipeline, then reconciled against the emitted program and the linked ELF.
- The exception report is the specification-completeness check doing its job in public. The PSG is the specification of the program's observable behavior, and lowering is refinement: representation is the backend's to choose, observable behavior is not. An observable fact in the artifact with no design-time obligation is a detected leak — an incompleteness witness, behavior entering the implementation below its specification — and a leak is never OK: it is unprovable at design time and invisible to regression. Every generated proof holds, but proof coverage of observable behavior is incomplete, and the run FAILS on it: exit 2, `FAIL: 2 observable behaviors are unverified`, until each item's compiler/platform work lands. Exit 0 requires every proof to hold AND every observable behavior covered; exit 1 means a proof did not hold.
- And as a bonus, the Rocq check runs as a separate step directly against the binary 'ELF' using the generated `.v` file. While it's *not* directly part of the Fidelity Framework toolchain, it is a hat-tip toward supporting independent verification and certification: providing artifacts that a third party can substantiate with independent tools and process ceremonies.

In the developer's course of business, the output and tool ceremony wouldn't normally be this verbose. The demo is a bit over-instrumented by design. The output should be viewed as part of an intentional architecture that will make for a smooth, transparent process. The proof mechanism that runs during design-time should be relatively quiet and take its place in the LSP and related tooling and surface compiler diagnostics along with other Clef Compiler Services such as type checking and width inference.
