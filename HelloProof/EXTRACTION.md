# The Scaffold Ledger

> Extraction inventory for the harness drift, prior to removal.
> Companion to `Obligation_Residency_Design.md` (Composer repo), which states the law
> and names this repository as the first exercise. This document routes every asset in
> [`src/Prover.fsx`](src/Prover.fsx) to its principled destination, so the scaffold can
> be struck without losing what it proved.

## 1. The Drift, Stated

The design: proof obligations are authored by the graph and dispatched twice; the
artifact-side process is a clerk (extract values, bind, dispatch, reconcile) and a
layout auditor (the ELF model). The demo reality: `Prover.fsx` **authors** 18
obligations from the artifact — including observable-subject propositions the graph
never held — and mints its own anchor names from duplicated slug code.

The scaffold announced itself: [`run.sh`](run.sh) line 3 ("designed to run inside the
compiler and the Lattice language server, not in a shell script"), and the harness
header's own claim ([`src/Prover.fsx:9-10`](src/Prover.fsx#L9-L10)) — "Nothing is
computed that the pipeline did not already know" — which is true of the *pipeline
including witness code* and false of the *graph*. That gap between "pipeline" and
"graph" is the drift, measured at five unpaired observable obligations.

Authorship of an observable proposition by anything below the graph is the same defect
as a witness deciding an observable fact: an entry posted to one book with no account
in the chart. The harness's surplus is therefore not a feature to keep — it is a
finding to bank, and then the authorship goes.

## 2. Extraction Inventory

Every asset in `Prover.fsx`, its class, and its destination. Nothing is deleted before
its row is settled.

| asset | where | class | destination |
| --- | --- | --- | --- |
| Emitted-global extraction (regex over `memref.global`, views) | Prover.fsx:71-97 | clerical extraction | permanent artifact-side re-check tooling |
| ELF extraction (`readelf`/`objdump`, placement search, padding-zero gate) | Prover.fsx:100-127, 537-550 | link-time layout extraction | permanent (residency doc §3, harness job 1) |
| `readln` facts extraction (buffer, read length, trim) | Prover.fsx:173-194 | clerical extraction | permanent, re-pointed at graph-born statements after readln residency lands |
| Authored observable propositions: 12 twins (storage/view/sentinel × 4) | Prover.fsx:196-255 | **drift** | **DONE** — re-authorship removed; clerk reconciles artifact values against the 06a record |
| Authored observable propositions: newline trio | Prover.fsx:196-255 | **drift** (leak record) | **DONE** — observer totality in `ProofObligations.analyze` (all reachable literals); newline trio now compiler-born at Console.clef:34:29, layout schema 5/31 |
| Authored observable propositions: `read_bound`, `read_copy_bound` | Prover.fsx:319-358 | **drift** (leak record) | graph-born once readln buffer discipline moves to platform source (`[<Literal>]` capacity + Clef body; `pSysReadline` deleted) |
| Authored layout schema: `rodata_map` | Prover.fsx:256-313 | lawful artifact-side | stays; schema authorship migrates to the graph's layout obligation, harness binds the linked addresses |
| Slug/uniquify duplication | Prover.fsx:149-169 ≡ ProofObligations.fs slug | **drift** | **DONE** — record names come from 06a only; a local slug remains solely for naming exception-report entries and Rocq extents |
| Harness-authored smt-dialect module (`targets/obligations.mlir`) | Prover.fsx:409-421 | **drift** | **DONE** — removed; build-time certs now derive from the actual `mlir-translate` export of the compiler's 09 |
| Anchor identity check (word-bounded, 06a vs 06b vs export) | Prover.fsx:482-496 | clerical reconciliation | becomes twin-pairing at saturation (residency doc §3); harness keeps artifact-side verification of statements it did not write |
| cvc5 dispatch + Alethe certificate emission | Prover.fsx:403-452, 499-514 | clerical dispatch | permanent |
| Rocq coda generation (`MemoryMap.v`) | Prover.fsx:516-660 | link-time layout audit | permanent (residency doc §3, harness job 2) |
| Summary rendering (Thuja tables) | Prover.fsx:662-745 | demo surface | replaced by compiler diagnostics / LSP surface per README's stated intent |

## 3. Value Already Banked

- The five-leak record is on the books (residency doc §2) and sharpened: the newline
  trio is an **observer-scope** gap (fact graph-resident), the read pair a **witness
  residency** leak (fact not graph-resident). Different defects, different fixes.
- The witness-constant census: the observable-content inventory of the pattern layer
  is the readln discipline plus one borderline (`RTLD_LAZY` dlopen mode,
  PlatformPatterns.fs:738 — open entry pending classification or residency; not waived).
- Concatenation obligations now graph-born (`ConcatCopyBound` in `ProofObligations.fs`
  + `SMTTransfer.fs`, Composer working tree): three sites, operand lengths pinned from
  literal child nodes, 16× unsat both dispatches, anchors preserved. Note the open
  artifact side: no clerk yet extracts the concat alloc/memcpy chain from
  `07_output.mlir` to post the twin — an entry for step 4 below.

## 4. Removal Sequence

Ordered by dependency; no step strikes scaffold whose value has not landed upstream.

1. **Readln residency.** `[<Literal>]` capacity plus a Clef body in
   `Fidelity.Platform/Environments/Linux/x86_64/Console.clef`; delete `pSysReadline`'s decision
   content. The read pair becomes graph-born with build-time twins.
2. **Observer totality.** DONE — `ProofObligations.analyze` observes every reachable
   string literal and concatenation site (entry unit and platform library). The
   newline trio is compiler-born; the layout schema is 5 storages / 31 bytes and
   agrees with `rodata_map`; `proof-trace/02` presents the 29-vs-31 seam
   historically, as the leak the differential caught. Unverified behaviors: 5 → 2.
3. **Ledger-driven clerk.** DONE (course-corrected in place): `Prover.fsx` consumes
   `06a`, extracts artifact values, reconciles entry-by-entry, and posts unpaired
   observable facts to a labeled exception report. The authored twin set, the
   facsimile smt-dialect module, and `targets/obligations.smt2`/`exported.smt2`
   are deleted; leaks are dispatched and certified under `certs/artifact/` as the
   exception record, never presented as the record. The run FAILS
   (exit 2) while any unverified behavior stands: passing proofs with incomplete
   coverage is a failure, and the demo reports it as one.
4. **Artifact-side totality.** The clerk's extraction becomes exhaustive over the
   emitted surface (every constant, every external-call boundary, the concat chains),
   so unknown leaks surface as unreconciled entries by construction, not by inspection.
5. **Twin pairing to saturation.** Pairing hyperedges in the graph per residency doc
   §3; unpaired observable = design-time error. The harness's identity check retires.
6. **Strike.** What remains of `Prover.fsx` is its two permanent jobs — link-time layout
   derivation (ELF model, Rocq coda) and artifact-side re-check — under a name that no
   longer says "prover," because it no longer proves anything it authored.

## 5. Evidence Preservation

The pre-correction state — the 13/18 split, the harness-authored twin set, the
facsimile smt-dialect module — is the primary record of the drift and is cited by
the residency doc. It is preserved in git history at the commit preceding the
course correction (tag it on landing); the `Prover.fsx` line references in §2
address that preserved version. The 29-vs-31 seam remains live in the corrected
artifacts (record span 29; exception-report layout span 31) until steps 1
and 2 land.
