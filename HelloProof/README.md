# HelloProof

HelloProof compiles a simple Clef command line program to a native binary and carries proof obligations all the way to the binary. The compiler records the obligations as it compiles. cvc5 discharges them twice, once from compiler-emitted SMT-LIB and again at build time in MLIR. cvc5 *also* emits a certificate for every proof. Rocq then re-proves the results against the binary's **actual memory map**. One command runs the entire gauntlet, including full compilation, proof exercise, and automated execution to show the console output, all in about seven seconds.

```fsharp
module Examples.HelloWorldFullCurried

open Console

/// Demonstrates FULL CURRYING patterns:
/// - Curried function with multiple parameters
/// - Partial application: binding first argument to create specialized function

/// Curried greeting function - takes prefix then name
let greet prefix =
    fun name ->
        Console.writeln $"{prefix}, {name}!"

/// Partial application: bind "Hello" to create a specialized greeter
let helloGreeter = greet "Hello"

[<EntryPoint>]
let main argv =
    Console.write "Enter your name: "
    let name = Console.readln()

    // Apply remaining argument to the partially applied function
    helloGreeter name

    0
```

The sample is the "enter your name" program from last year's talk: currying, partial application, string interpolation, console input. Same sailor, new ship.

![One run of run.sh: the compile, the interaction, 13 design-time and 18 build-time obligations all unsat, obligation identity preserved, and MemoryMap.v checked by Rocq](images/screenshot-2026-08-08_10-22-40.png)

## The Six Stages

`./run.sh` drives the trail end to end:

1. **Obligations born in the PSG.** During `Composer compile -k`, the ProofObligations nanopass observes the Program Semantic Graph (PSG) and records each obligation together with its source position. `storage_hello` cites `HelloWorld.clef:15:25`, the partial-application site.

2. **Design-time dispatch.** The compiler emits the obligations as solver-ready SMT-LIB (`06b_obligations.smt2`) and cvc5 discharges them. Each obligation is a named Boolean anchor whose negation is asserted, so `unsat` means the obligation holds.

3. **The re-discharge.** The same obligation records travel into MLIR's `smt` dialect as compiler IR (`09_obligations.mlir`), emitted by the same middle-end that emits the program. Stock `mlir-translate --export-smtlib` exports them and cvc5 re-discharges them. The anchor names come through byte-identical, and the summary verifies that identity on every run.

4. **Lowering analysis.** A harness prover derives build-time obligations from the emitted MLIR and the linked ELF: the platform's newline string, the rodata memory map, and the input bounds. Start with `read_copy_bound`, a theorem quantified over every successful outcome of the program's read call.

5. **Certificates.** cvc5 emits an Alethe proof object for every obligation into `targets/certs/`, split into the design-time (PSG) and build-time (lowering) sets. Anyone with an Alethe checker can re-verify them.

6. **The Rocq coda.** The harness extracts the memory map from the ELF and states it as Rocq definitions in `targets/rocq/MemoryMap.v`. The model covers every byte of `.rodata`: glibc's four-byte `_IO_stdin_used` stamp, the string globals, and the zero-filled alignment paddings. Rocq re-proves the obligations against the concrete addresses: storage sizes, terminator sentinels, pairwise disjointness, section containment, and a tiling lemma showing the extents cover the section exactly. A certification lab could run this step with its own tools and reach the same verdicts.

## Reading Order

| artifact | contents |
| --- | --- |
| `sample/HelloWorld.clef` | the program, 25 lines of Clef |
| `sample/targets/intermediates/06a_obligations.json` | the ledger: id, statement, source position, logic fragment, CWE cross-references |
| `sample/targets/intermediates/06b_obligations.smt2` | design-time form, compiler-emitted SMT-LIB |
| `sample/targets/intermediates/09_obligations.mlir` | build-time form, compiler-emitted `smt` dialect IR |
| `targets/exported_compiler.smt2` | the build-time form after `mlir-translate --export-smtlib` |
| `targets/ledger.json` | harness ledger plus the ELF model: extents, addresses, owners |
| `targets/certs/design-time/`, `targets/certs/build-time/` | per-obligation Alethe certificates |
| `targets/rocq/MemoryMap.v` | the ELF memory map as Rocq definitions, obligations reproved under Rocq 9.1 |
| [`proof-trace/`](proof-trace/) | the guided walk: a crib sheet and seven chapters, every claim anchored to these artifacts |

`PINS.md` records the toolchain. The harness is the single file `src/Prover.fsx`, readable top to bottom.

## Deliberate Scope

The obligations are tailored to a specific scope here: string storage discipline, layout disjointness, input-buffer bounds, all in decidable QF_LIA and QF_BV fragments, all running over the compiler's real artifacts. This is the Tier 2 slice of the Fidelity Framework's "proofs for free" architecture, one facet of a larger design.

Three things are demonstrated. Memory-safety evidence arrives with zero developer annotations: the program above carries no assertion and no contract in the source code, and every obligation was generated **by the toolchain**. The framework holds together across design time and build time: the same obligations, under the same names, discharged at both stages of the lowering pipeline. And as a bonus, the Rocq check runs as a separate step on the provided `.v` file, which is the hat-tip toward certification: evidence in a form a third party can substantiate with independent tools.

The demo is a bit over-instrumented at the moment, but should be read as part of an intentional architecture that will make for a smooth, transparent process.
