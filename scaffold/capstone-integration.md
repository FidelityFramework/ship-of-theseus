# Capstone Integration

The plan for absorbing HelloProof into the talk, consolidated from a four-way review (running order, narrative arc, claims ledger, demo operations). Every item cites its file. Items marked APPLY are mechanical and I can land them on your word. Items marked YOUR HAND are spoken words or governance calls.

## The Decision

HelloProof goes in the Close, and the paradox resolution lands on it. Act III's own rule forbids a third demo there ("Two demos, one claim", 03-act-iii-the-voyage.md:5), and the capstone answers the Close's question, "So is it the same ship?", with the identity exhibit: the same obligations, under the same names, discharged at design time and again from MLIR, anchors byte-identical. The thesis has three verbs (place, prove, lower; 01-act-i:74-79) and only two are demonstrated on stage today. The capstone completes the third. It plays as an embedded capture, adds no input switch, and the sample being last year's enter-your-name program makes it the bookend beat the close was missing.

## The New Running Order

| slot | content |
| --- | --- |
| 0:00 to 0:03 | Cold open, board breathing (unchanged) |
| 0:03 to 0:06 | Title (unchanged) |
| 0:06 to 0:16:30 | Act I, 10.5 min: lineage diagram pre-cut (cut-list #1), thesis lands ~0:10, WrenHello live at ~0:11 (90 s hard cap) |
| 0:16:30 to 0:32:30 | Act II, 16 min: plank 4 compressed, ends on the promissory note toward the capstone |
| 0:32:30 to 0:41 | Act III demo 1: HelloWayland, eclipse narration pre-cut (cut-list #3) |
| 0:41 to 0:44 | Act III demo 2: HelloArty, the three-slide spine |
| 0:44 to 0:45 | Close: the whole ship, struck through (never-cut) |
| 0:45 to 0:46 | The wrong-question turn, now ending on the pivot into the demo |
| 0:46 to 0:47 | Capstone setup: last year's program full-screen (17 lines), zero annotations, "Same sailor, new ship" |
| 0:47 to 0:49 | The capture plays, narrated over the six stages |
| 0:49 to 0:50:30 | Freeze on the summary frame; the resolution lands here |
| 0:50:30 to 0:51:30 | Thesis slide upgraded: place, prove, lower, all three demonstrated |
| 0:51:30 to 0:52:30 | ThreeBody, compressed (bridge cut) |
| 0:52:30 to 0:54 | Softening claim + invitation (protected 90s) |
| 0:54 to 0:55 | Final line + contact |
| 0:55 to 1:00 | Overrun absorber (unchanged) |

Funding: 1:00 from Act I (cut-list #1, and the unbuilt lineage-diagram asset at slide-materials.md:19-22 is struck from the build list), 2:00 from plank 4's connective tissue (the 2025-to-2026 fragment table dwell compresses to the correction beat plus one sentence), 1:00 from cutting "What is next" (cut-list #5; its wait-for line survives inside capstone narration). WrenHello (landed 2026-08-11) adds 2:00 in Act I, funded by promoting cut-list #3 (the eclipse detail narration, 1:30; the render still shows) and compressing "Last year's ship" by 0:30 now that the 2025 stack appears alive two slides later. Net zero: the Close block holds at 0:44 to 0:55. Close-internal: round cone and the negative-cost table move to appendix slides, the bridge slide and the Triton one-liner leave the spoken order (Triton relocates to plank 3). Round cone stays in-deck as the demo-failure absorber per timing:89-92. APPLY: 00-running-order.md budget table and switch points, 03-act-iii header re-time, timing-and-contingency.md checkpoint card (which is stale today: 04-close.md:3 says 5 min while timing:8-13 already granted 8).

## Narrative Changes

- Act I plant (01-act-i:42-49): the current promise says "it's the wrong question", which the new close makes false. Replacement preserves surprise: "You'd expect me to pick one of those. I'm not going to, and at the end, I'm not going to be the one who answers. Hold that." YOUR HAND (spoken).
- Act I bookend plant (01-act-i:63-67): one spoken line at the F*/Z3 bullet: "Two things from that talk to hold on to: a little demo that asked for your name, and proof obligations discharged by a solver. Both are coming back at the very end, and neither looks the way it did." YOUR HAND (spoken).
- Plank 4 seed (02-act-ii:283-288): replace the illustrative `#tier2.acyclic_wait` block with the real `storage_hello` scope from 09_obligations.mlir:96-111, including the origin comment and the declare_fun anchor line. The current block depicts the designed tier with unsettled names. The replacement is real output from this build. APPLY.
- Plank 4 forward reference (02-act-ii:308-319): mirror the plank-2 promise pattern: "That block on screen is real output from this build. At the end I'll run the whole gauntlet: the same obligation discharged at design time and again at build time, certified, and re-proved against the linked binary, in about seven seconds." YOUR HAND (spoken).
- Plank 4 accuracy fix (02-act-ii:303): the 2026 column says obligations ride "as MLIR attributes"; the real artifact carries them as smt-dialect IR in a dedicated module. Change to "as smt-dialect IR emitted by the same middle-end". APPLY.
- Close final line (04-close:298-302, never-cut, YOUR HAND). Two drafted variants to pick from or rewrite:
  1. "I replaced every plank in this ship over one year. It is still the same ship, and this year that is not a metaphor I am asking you to accept. It is a property the compiler carries and a proof checker confirms, all the way down to the binary."
  2. "I replaced every plank in this ship over one year. I know she is the same ship because she keeps a log: the same little program that asked your name last year sailed across, and every commitment it carries is machine-checked against the wood she is actually made of."
- ThreeBody inheritance (04-close:117-123): add one row to "Where she is sailing": open item "the obligation ledger, past Tier 2", tested on "wait-for and deadlock obligations over the three-body actor system". The capstone then reads as the first entries in a ledger the voyage grows. APPLY.
- Compendium spine (README.md:49-51): "decline to answer it" becomes answer-then-dissolve: identity is the ledger of machine-checked commitments that survives plank replacement, demonstrated. Once identity is checked rather than argued, the interesting question is still where she is going. APPLY.

## The Why-Now Beat (keynote close)

This is a keynote, and the close should say why the room's world cares. Two external anchors make that beat claim-free: the EU Cyber Resilience Act applies fully December 2027, requiring every product with digital elements sold in the EU to demonstrate integrity and carry technical evidence, and the contested-future post (with its March 2026 update: compressed quantum timelines, Google's 2029 migration deadline, signature roots that cannot be rotated after the fact) supplies the threat side of the same pincer. Slot: inside the softening-claim and invitation segment (0:52:30 to 0:54), about twenty seconds. YOUR HAND, drafted candidate:

"One date for your calendar: December 2027. The EU's Cyber Resilience Act starts requiring every product with digital elements sold there to demonstrate integrity and carry evidence. I wrote last year that every environment is becoming a contested environment. Put those together and the world is writing a demand for exactly this kind of artifact. The build you watched generates its evidence in seven seconds. I am not doing this for my own grins and giggles."

Honesty edge: the CRA requires integrity protection and technical documentation, and it nowhere requires proofs. "Evidence of exactly this kind" and "demand for this kind of artifact" stay on the right side of that line; "the CRA requires proof certificates" would not. Post-record reading: the contested-future post and the code-signing post are the deep links for this beat.

## Claims and Honesty

- claims-ledger.md Green: four new rows (annotation-free compiler-generated obligations with source positions; dual dispatch with byte-identical anchors; Alethe certificate per obligation plus independent Rocq reproof of the ELF map; seven seconds end to end). APPLY.
- claims-ledger.md Amber rewrites: deadlock freedom now points at the running exhibit while keeping the wait-for hedge verbatim; units-of-measure explicitly splits "obligations survive lowering (demonstrated)" from "units ride that channel (designed, not running)". APPLY.
- claims-ledger.md Red additions: "the binary is verified / proved memory-safe" (scope is storage, layout, input bounds; proof-trace ch.5 bounds it), "Rocq checks cvc5's certificates" (SMTCoq import unbuilt), "this proves the compiler correct" (sequenced after self-hosting), any unhedged "first". APPLY.
- candid-notes.md section 13: "there is no proof infrastructure standing yet" is now false. Replace with current status at hello-world scale. Section 1 buckets: obligation generation, dual dispatch, certificates, and Rocq reproof move to Running; SMTCoq import, the dimensional tier, the in-editor surface, and compiler correctness sit in Designed. APPLY.
- the-yabuts.md: new capstone section with prepared answers: "is that all it proves" (Deliberate Scope, channel versus theorem), "most are ground facts" (concede the structure, point at the two symbolic obligations, identity is the value), "grading its own homework" (Rocq works from ELF bytes, certificates are third-party checkable, compiler proof comes after self-hosting). APPLY.
- The inversion framing (governs the whole segment): the external harness is the demo's escape hatch, and the architecture is graph-resident. In the full design the proofs are exercised in the PSG itself, the PSG carries the certificates, and liveness is incremental: a code change updates the graph and re-exercises exactly the affected obligations, continuously, under the Lattice LSP at design time. The stage excuse is "first-phase proof of concept," and the seven seconds is the full-rebuild ceiling, never the experience. Do not sell the batch run as the architecture: it demonstrates that the channel exists, on a march toward proving code as it is written.
- Narration vocabulary for the segment: sanctioned is "obligations discharged", "certificates emitted", "independently reproved against the binary's memory map", "I don't know of another". Banned on stage: "verified binary", "proved memory-safe", "Rocq checks the certificates", "proves the compiler correct", bare "first".

## Demo Operations

- Runbook Part 8 (drafted in full by the ops review as "Part 7"; renumber on landing, since WrenHello now occupies Part 7 and fallback asset #5): record `./run.sh` at presentation resolution on the presenting machine (~40-60s natural speed including the typed name), embed in-deck in position, screenshot as fallback asset #6, four stills as asset #7 (interaction, design-time table with PRESERVED, build-time table, ROCQ CHECKED with legend), pins verification from PINS.md, freeze-updates warning, six-item pre-travel checklist including "certs count = 31" and "cold-boot run green". APPLY.
- slide-materials.md:37: the obligations-in-band row points at a file that does not exist in this repo; replace with the real 09_obligations.mlir citation, status [have]. Add five capstone asset rows to the Close table ([make]: video, four stills). APPLY.
- qa-preparation.md: rewrite the "how much actually runs" answer to lead with "thirty-one obligations, end to end, in about seven seconds, and you watched it", keeping the wait-for honesty clause verbatim. Add entries for unsat-is-good (primer), who-checks-the-checker (trusted base ch.6), and the hoped-for question "what happens when a proof fails?" (sat arrives with a counterexample. The demo is falsifiable by a one-character edit). APPLY.

## The Annotation Prop (sample/HelloWorld.fst)

Two tabs in one folder: HelloWorld.fst, the 2025 shape (refinement types and contracts at every site, each tagged with the obligation id and CWE reference the 2026 build now generates for the same fact), and HelloWorld.clef, bare. The technical line the prop carries: dependent and refinement types force annotations because general inference is undecidable there, so the annotation burden is structural, and it undoes ML-style inference. Clef keeps full inference because the properties travel as generated obligations in decidable fragments beside the type system. The expressive-flow argument the still carries, countable on screen: all 17 lines of the .clef are the program, while the .fst holds two program lines inside 26, and its interactive half (main, readln) is absent entirely because stating IO under contracts drags in effect machinery. The properties did not vanish from the Clef side: they moved into the ledger, still checked, with the origin column as the thread back to the line of intent. Staging per the runbook rule: prefer a side-by-side still of the two files as a deck asset; a live editor flip is an extra rehearsed switch if wanted. Slot: the plank-4 correction beat ("I said you'd need dependent types; you don't") or the capstone setup slide. The spoken line is YOUR HAND.

## Targets Beyond CPU (Q&A ammunition)

The generalization answer, grounded. Obligation generation is in CCS/PSG before targeting. The re-discharge is Alex in the Composer MiddleEnd, a parallel residual, also target-independent. Per target the work is one obligation vocabulary and one artifact extractor.

- GPU: an AMD code object is an ELF file. `readelf` works on the `.hsaco` today, and the metadata note carries kernarg layout, LDS, scratch, and register counts, which is a memory map. Nearest obligation family: the host/device kernarg ABI contract, pure QF_LIA, both sides from our own compiler. Thread-index bounds are the GPUVerify-class step after that (literature real, integration unbuilt).
- eBPF: BPF object files are ELF (map definitions, BTF, program sections). The kernel verifier is an independent adversarial checker shipping in every Linux kernel, so the reproof leg composes with a gate we do not control: the strongest third-party-substantiation story of any target. Windows eBPF uses the same ELF objects.
- MCU: freestanding ELF with the richest map vocabulary: FLASH/RAM regions from the linker script, vector table at a fixed address, the .data LMA/VMA copy-down, .bss and stack tiling RAM. All QF_LIA over section addresses, and the certification audience (DO-178C, IEC 62304) sits exactly here. The Composer MCU path already emits this artifact class.
- NPU: the `aie` dialect carries buffer addresses and DMA descriptor sizes explicitly, so per-tile disjointness and tiling obligations at the MLIR level are near. Container parsing (xclbin/PDI) is far.
- FPGA: `ArtifactVerification.fs` (SV ports vs XDC pins) and `IntervalAnalysis` already run. Restating them as ledger obligations reproved from the SV and XDC text is near. Timing stays a qualified-tool verdict (STA) recorded in the trusted base, the DO-254 posture. Bitstream-level models via prjxray-class databases are far.

The trusted-base framing carries over unchanged: per target, the extractor is the piece that joins the TCB, and the piece a certification lab would swap for its own.

## Sequencing

The prose sweep and gate over these same files are in flight. APPLY items land after the gate settles, in one pass, for your review as a single diff. The capture (runbook Part 7) happens after the deck absorbs the slide changes, so the recorded terminal matches what the slides promise.
