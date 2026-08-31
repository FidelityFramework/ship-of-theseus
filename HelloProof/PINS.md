# HelloProof toolchain pins

The demo runs entirely from this directory. Every external tool is pinned here. If any of these drift, re-verify with `./run.sh` before capturing.

| component | pin | provenance |
| --- | --- | --- |
| Composer | v0.0.2+80c2e6de + Track B working tree (ProofObligations.fs, SMTTransfer.fs, SMTOp dialect) | snapshotted into `tools/composer/`: self-contained, survives Composer rebuilds |
| clef (CCS) | 8768e536e (main, Jul 3) + uncommitted Types.fs array<'T> change | consumed via project reference at Composer build time, baked into the snapshot |
| mlir-opt / mlir-translate | LLVM 22.1.8 (Arch `mlir` 22.1.8-1) | system PATH; `smt` dialect + `--export-smtlib` verified present |
| MLIR pass plugins | ~/repos/mlir-plugins/build (2026-08-04, built against system MLIR 22.1.8) | required by the main-module lowering, resolved via default path |
| llc / clang | LLVM 22.1.8 (Arch) | system PATH |
| cvc5 | 1.3.0 (AUR cvc5-bin) | design-time + build-time dispatch, Alethe certificates |
| rocq + rocq-stdlib | 9.1.1-2 / 9.1.0-2 (Arch extra, installed) | checks `targets/rocq/MemoryMap.v` |
| dotnet | SDK 10.0.101 | drives Prover.fsx and the Composer snapshot |

Machine-specific paths baked into the sample:

- `sample/HelloWorld.fidproj` references `/home/hhh/repos/Fidelity.Platform/...` by absolute path.
- The Composer snapshot resolves MLIR pass plugins at `~/repos/mlir-plugins/build/` (or `$FIDELITY_MLIR_PLUGINS`)

Known-good full run: 2026-08-30 (post course-correction). The 13-obligation record (PSG-born) dispatched at design time and through the `smt`-dialect export, identity preserved, 13/13 reconciled against the emitted MLIR and linked ELF, exception report of 6 artifact-side entries (5 detected leaks + `rodata_map` realization) all `unsat`, 32 Alethe certificates (record certs from compiler artifacts only), `targets/rocq/MemoryMap.v` CHECKED under Rocq 9.1.1.
