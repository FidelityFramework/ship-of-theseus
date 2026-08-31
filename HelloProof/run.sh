#!/usr/bin/env bash
# HelloProof sidecar: replays the proof-of-concept stages in order.
# The process demonstrated here is designed to run inside the compiler
# and the Lattice language server, not in a shell script.
#
#   compile (pinned Composer snapshot, -k)
#     → compiler generates proof obligations (06a ledger, 06b SMT-LIB, 09 smt-dialect MLIR)
#     → design-time dispatch  (cvc5 on 06b)
#     → build-time dispatch   (mlir-opt / mlir-translate --export-smtlib / cvc5 on 09)
#     → reconciliation: emitted MLIR + linked ELF checked against the record
#     → exception report: artifact facts with no design-time twin = detected leaks
#     → per-obligation Alethe certificates (record certs from compiler artifacts only)
#     → Rocq coda (targets/rocq/MemoryMap.v: obligations reproved in the ELF binary)
#
# Everything is pre-built and captured before travel. Nothing compiles on site.
set -euo pipefail
cd "$(dirname "$0")"

echo "── compile the program ($(tools/composer/Composer --version 2>/dev/null | head -1 | cut -d' ' -f2)) ──"
# Full compiler output (including demoted info diagnostics from unreachable
# platform code) goes to the log; the demo shows one line unless the compile fails.
compile_log=sample/targets/compile.log
mkdir -p sample/targets
if (cd sample && ../tools/composer/Composer compile HelloWorld.fidproj -k > targets/compile.log 2>&1); then
  tail -1 "$compile_log"
else
  cat "$compile_log"
  exit 1
fi

echo
echo "── execute the program ──"
# a pty session via util-linux script(1), with the input fed after a beat so
# the transcript shows the interaction as typed: prompt, echoed name, greeting
(cd sample && (sleep 0.3; cat HelloWorld.stdin) | script -qec ./targets/helloworld /dev/null)

echo
dotnet fsi src/Prover.fsx
