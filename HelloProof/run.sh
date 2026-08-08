#!/usr/bin/env bash
# HelloProof — one command, the whole trail.
#
#   compile (pinned Composer snapshot, -k)
#     → compiler generates proof obligations (06a ledger, 06b SMT-LIB, 09 smt-dialect MLIR)
#     → design-time dispatch  (cvc5 on 06b)
#     → build-time dispatch   (mlir-opt / mlir-translate --export-smtlib / cvc5 on 09)
#     → harness extended obligations (emitted MLIR + ELF analysis)
#     → per-obligation Alethe certificates
#     → Rocq coda (targets/rocq/MemoryMap.v — obligations reproved in the ELF binary)
#
# Everything is pre-built and captured before travel. Nothing compiles on site.
set -euo pipefail
cd "$(dirname "$0")"

echo "── compile (pinned snapshot: $(tools/composer/Composer --version 2>/dev/null | head -1 | cut -d' ' -f2)) ──"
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
echo "── the program itself ──"
# a pty-driven session, so the transcript shows the interaction as typed:
# the prompt, the echoed name, then the greeting
(cd sample && python3 ../tools/interact.py HelloWorld.stdin ./targets/helloworld)

echo
dotnet fsi src/Prover.fsx
