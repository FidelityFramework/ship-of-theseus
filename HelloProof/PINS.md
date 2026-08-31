# HelloProof toolchain pins

The demo runs entirely from this directory. Every external tool is pinned here. If any of these drift, re-verify with `./run.sh` before capturing.

| component | pin | provenance |
| --- | --- | --- |
| Composer | v0.0.2+9a1a60b1 + working tree (ConcatCopyBound obligations; observer totality over all reachable literals; FSharp.Core 10.1.400) | snapshotted into `tools/composer/` 2026-08-31: self-contained, survives Composer rebuilds |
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

Known-good full run: 2026-08-31. 19 compiler obligations (PSG-born: 5 string trios incl. the platform newline, the 5-storage/31-byte layout schema, 3 concat copy bounds) proven at design time and through the `smt`-dialect export, identity preserved, 19/19 cross-checked against the emitted MLIR and linked ELF, artifact checks (2 unverified behaviors + `rodata_map`) all `unsat`, 41 Alethe certificates (obligation certs from compiler artifacts only), `targets/rocq/MemoryMap.v` CHECKED under Rocq 9.1.1. Expected verdict while the `readln` pair stands unverified: FAIL, exit 2. Exit 0 arrives only when the readln discipline moves into graph-visible structure.
