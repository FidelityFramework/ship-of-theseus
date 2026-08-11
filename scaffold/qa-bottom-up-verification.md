# Q&A preparation: the bottom-up verification audience

Companion to `qa-preparation.md`, which preps the polyglot-developer room. This file
preps a different person: the one who has done solver work in regulated software and
approaches verification bottom-up. CompCert, seL4, translation validation, tool
qualification. They distrust anything not connected to the shipped artifact, they know
where solvers have shipped soundness bugs, and they have been burned by "the type system
guarantees X" before.

**This person is winnable, and worth winning.** They are hostile to overclaim and
generous to precision. The one rule that governs every answer in this file:

> **This audience forgives a named boundary and never forgives a discovered one.**

Draw every line yourself, one clause, before they find it. The full thirty-question
adversarial bank behind this file is in `background/red-team-bottom-up.md`; read it the
week before, read this the morning of.

---

## The spine: lead with the chain, not the apology

The instinct under hostile questioning is to retreat to concessions. Resist it. The
concessions are your armor, but the chain is your story, and as of my reading there is
no system that assembles it end to end. Every neighbor holds one piece:

| system | what it holds | what it lacks |
| --- | --- | --- |
| CompCert (+ Valex) | one machine-checked theorem, all programs, to assembly; Valex validates the linked executable | no per-artifact application obligations, no solver dispatch, C and fixed targets |
| seL4 (Sewell) | binary-level translation validation | one program, post-hoc, external compiler |
| CakeML | theorem reaches the machine-code bytes | global compiler statement; your application's facts are not objects in it |
| Crellvm / Alive2 | per-pass validation inside LLVM | validates compiler transforms, not application obligations; nothing reaches the ELF |
| Proof-carrying code | certificates about machine code | produced once at the end; never became a production pipeline |
| SPARK / GNATprove | source-level VC discharge | then trusts a qualified compiler: the export disconnect itself |

What HelloProof runs, today, in about seven seconds, on a seventeen-line program with
zero annotations: thirteen CWE-tagged obligations discharged on the semantic graph at
design time with source positions; the same obligations transcribed into the compiler's
own IR and re-discharged after lowering; **eighteen** obligations on the build side,
because the lowering introduced strings and read bounds of its own and those were proved
too; an Alethe certificate emitted and committed for every one of the thirty-one; and a
Rocq coda reproving the memory map extracted from the linked ELF.

The sentence to rehearse, exactly at this calibration and never stronger:

> *"As of my reading, I don't know of another system that dispatches the same named
> obligations at multiple points of lowering and ends with a proof assistant reproving
> the memory map of the shipped ELF."*

And the fact to put in front of a translation-validation person specifically, because it
is the one that reframes their whole objection:

> *"Thirteen obligations went in, eighteen came out. The lowering added strings and read
> bounds the source never had, and the pipeline generated and proved obligations for
> them. The proof surface didn't just survive the lowering. It grew with it, and the
> growth got proved."*

Their whole worldview is that the compiler adds hazards the source proof never saw. You
are showing them a pipeline that watched it happen and proved the additions.

**The guided tour is the answer format.** The proof-trace chapters are already the walk:
one string and its three obligations, the memory map, the re-discharge, the input
bounds, the trusted base, the compliance view. When a question corners you, walk the
chain and stop at the station the question is about. Every worked answer below is a
station stop.

### The second spine claim: correctness at its cheapest point

The chain is the trust story. The economics story is that the proof infrastructure is
shifted left into the design-time language server, and this room prices defect escape
for a living, so say it in their currency:

> *"The fragments were chosen cheap enough to settle while you type, because a violated
> bound costs a keystroke there and a review cycle later. And it's shifted left without
> forking: what runs under the cursor isn't a linter's approximation of the release
> check, it's the release obligation itself, dispatched early. The build re-dispatches
> the same named obligations against the emitted artifact and checks that they're the
> same ones. Design time is where correctness is cheapest. Build time is where evidence
> lives. The identity line is what binds the two."*

One clause of bucket honesty rides along, per `candid-notes.md` §1: the interval and
bound tier discharges today; the full proof surface in the editor is being built. And
never offer the editor's green as the audit record: design-time discharge earns
ergonomics, build-time regeneration earns evidence, and conflating the two loci is the
trap the solver-trust questioner is holding (bank, solverTrust Q6).

### Where the shift-left claim sits in the landscape

Someone in this room uses Dafny or SPARK, and someone was in last year's talk watching
F*'s language server. Know the landscape precisely, because underselling their tools
loses the room and overselling yours loses it faster. As of my reading:

| toolchain | design-time surface | who writes the spec | far end |
| --- | --- | --- | --- |
| CompCert (+ Valex) | none for your program: the theorem is the compiler's, paid once | nobody: no per-program properties exist | strong, within its scope |
| CakeML | none: HOL4 theorem-prover work | proof engineers | theorem reaches the bytes; your properties are not in it |
| seL4 / Isabelle | PIDE is a real prover IDE | a proof team, on a parallel artifact | binary validated, one program |
| SPARK / GNATprove | editor-invoked prove-region, seconds to minutes | developer contracts and invariants | qualified, unproven compiler |
| Dafny | genuinely strong: continuous caret verification | developer specs, heavy | extraction to C#/Java/Go, unverified |
| F* | strong LSP, shown on this stage last year | heaviest: refinements, patterns, tactics | KaRaMeL extraction: the export gap |

The pattern, stated as the answer shape: **the verified-compiler family has nothing
per-program to shift left; the auto-active family shifted an annotation artifact left
and left the export gap at its far end.** The claim here differs on both axes at once,
and only both together are new.

The question to expect from last year's audience: *"F* already gave you design-time
proofs. What changed?"*

> *"F*'s language server is the part I kept: I showed it here because the experience of
> proofs arriving while you type is the right experience. Two things undid it for me.
> The annotation burden: the proofs were about a specification artifact I had to write
> and maintain beside the program. And the far end: what shipped left through an
> extraction the proofs never followed. The design keeps the surface and removes both:
> the obligations arise from the type substrate, with no annotation artifact beside the
> program, and the same named obligations ride into the build and are re-discharged
> against what was actually emitted. Dispatch through lowering is the part I could not
> have had with F*, and it's the part this whole demo is about."*

Deliver the Dafny and SPARK credit warmly if they come up: continuous verification in
Dafny's IDE is the best in the field and SPARK is the industrial standard for this
audience. The divergence is the same both times: their developer writes the
specification; here the specification language was folded into the type system so the
obligations exist without being authored, and that is also the honest answer to why the
property classes are narrower than theirs.

If the F*-and-Dafny kinship comes up, your discovery story is the sayable, not a
lineage lecture. (Scan-only background, never delivered as your scholarship: the two
are children of one MSR school, Eiffel's contract vocabulary automated by ESC/Java and
given the weakest-precondition discipline by Spec# and Boogie, with F* joining from the
ML refinement-type line. You did not walk that history and should not narrate it.)

> *"Someone once attributed F*'s annotation pattern to Dafny inspiration. I have no
> idea whether that's true, but it's how I found Dafny. And what I found was Leino's
> school arriving at a conclusion I'd already reached on my own: automated discharge as
> the only mode, no proof session as the escape hatch. That was a nice stamp on the
> thesis. The step I take past it is enforcement: Dafny commits to automation, but its
> specs can still wander to where the solver gives up; I restricted the property
> language until discharge is decidable. Convergent direction, different strength."*

The accuracy guard inside that answer: never say Dafny is decidable-only. Its spec
language admits quantifiers and nonlinear arithmetic, and its users know its
brittleness under quantifier instantiation firsthand. Automation-first is theirs;
decidability-enforced is yours; the stamp is real at exactly that width.

The structural contrast stands on its own, no history required:

> *"Dafny keeps the specification in contracts beside the code. F* moves it into the
> types, and you author it there. The move here is one rung further: the specification
> folds into the type algebra itself, so for the core disciplines there is nothing to
> author at all. Three rungs: contracts beside the code, specs in the types, specs in
> the algebra. Each rung trades expressiveness for burden, and the third rung is why
> the surface can be a language server instead of a proof session."*

Two footnotes for accuracy under fire: Dafny does have subset types (predicate-
constrained, with witnesses), so say "keeps specification in contracts," never "has no
refinements." And your published Dafny commentary lives in the blog record (the rocq
post makes the compiler-boundary point about it); the whitepapers' comparison set is
F*, Idris, Agda, Lean, so credit the blog, not the papers, if asked where you've
treated it.

---

## House positions: hold these consistently across every answer

1. **Checker, not solver.** Today one pinned cvc5 binary is trusted, full stop. The
   Alethe certificates are emitted and committed so that a small checker can replace
   that trust; the import is unbuilt and you say so. Z3 was set aside on exactly this
   test: a trusted component bigger than the Rocq kernel, slower than cvc5, and a proof
   path that serves the checker plan worse. Never say "unsat is a fact about the
   mathematics." Decidability belongs to the fragment; the verdict belongs to a binary.
2. **Property-scoped preservation, not simulation.** The re-check is preservation
   checking of a named, narrow property set. It is not Necula-Pnueli simulation-based
   translation validation, and you keep those words apart before they make you.
3. **Per-artifact versus once-for-all.** CompCert proved the compiler once for all
   programs. You produce evidence per artifact, in decidable fragments cheap enough for
   every build, on targets no verified compiler serves. That is a trade, you name it as
   one, and you never disrespect the other side of it.
4. **The fence is named unprompted.** The verified region ends at the emission boundary,
   at the handoff to LLVM and CIRCT. Below it, those backends are trusted and pinned.
5. **The three buckets apply to every verification sentence.** Running, built-not-general,
   designed. One clause, every time, per `candid-notes.md` §1. In this room the bucket
   discipline is not hygiene, it is the argument.
6. **Plumbing before model, structure before physics.** Verified training verifies the
   plumbing. Physics-aware types foreclose unphysical structure. Neither certifies a
   correct model or correct physics, and you say both before they do.
7. **Shifted left, without forking.** The obligations that settle under the cursor are
   the same objects that re-discharge at build time; the identity check is what makes
   that one obligation set, not an editor approximation plus a real check later. Design
   time is the economics, build time is the evidence, and the editor's green is never
   offered as the audit record.

---

## The vocabulary card: solver, checker, prover, verifier

Four words the room uses precisely. Position 1 depends on keeping them apart.

- **Solver** (cvc5): a search engine. Hunts for a satisfying assignment; answers sat or
  unsat. The answers are asymmetric: sat arrives with a model anyone can plug in and
  confirm; unsat is a bare claim that the search was exhaustive. Your discharge is
  refutation-based, so every passing verdict sits on the evidence-free side. That
  asymmetry is the entire reason proof production exists; say it unprompted.
- **Checker** (Carcara-class, for Alethe): verifies a found object. Walks a given
  derivation step by step against a fixed rule set. No search, linear in proof size,
  small enough to audit, qualify, or formally verify. This is what the trust story is
  designed to bottom out in.
- **Prover**: ambiguous, split it when you use it. An automated prover (Vampire, E) is
  proof search, solver-shaped, big and untrusted. A proof assistant (Rocq, Isabelle,
  Lean) is a construction environment wrapped around a checker: tactics may be
  arbitrarily wild because a small kernel re-verifies everything they produce. That is
  the de Bruijn criterion, and it is why "Rocq checked it" and "cvc5 said unsat" are
  different species of sentence: the Rocq coda already lives on the checker side.
- **Verifier**, in the eBPF sense: neither of the above. An analyzer that re-derives
  properties itself from the delivered artifact, no certificate handed to it. That is
  why eBPF is your model for independent re-judgment of the shipped thing, not for
  certificate checking.

The one-sentence version, and it is stage-worthy: *"Finding is exponential, checking is
linear, and the whole trust strategy is arbitraging that asymmetry: do the hard search
with a big untrusted engine, keep the trust in a small checker. Proof-carrying code,
the de Bruijn criterion, and the qualify-a-small-checker move under DO-330 are the same
insight in three literatures."*

**The Rorschach rule.** Which term a questioner polices tells you their school before
they tell you their employer. Treat a vocabulary objection as a diagnostic, not an
attack, and answer from the matching station in their dialect:

| the word they push on | their school | reach for |
| --- | --- | --- |
| "proof" for solver output | proof assistants (de Bruijn) | checker-not-solver; the Rocq coda |
| "verified" | CompCert / seL4 / certification | the claim-shape trade; bucket discipline |
| "certificate" | PCC and proof-production lineage | Alethe as terminal artifact; never in-flight |
| "sound and complete" | logic and solver internals | fragment versus implementation, split cleanly |
| "decidable," "polynomial" | complexity-aware | fragments chosen cheap; the latency budget |
| "credit," "qualification" | DO-178C / ISO 26262 auditors | zero claimed today; the DO-330 map |
| "witness" | PL and type theory | artifact terms; verification conditions in flight |

It cuts the other way too: your nouns are being read the same way. The noun discipline
in this file is not pedantry; it is what each school hears as a membership signal.

---

## The ones that will decide the hour

### "Your last owned pass is above LLVM. What catches a miscompile below it?"

The fence question. First sentence: *"The verified region ends at the emission boundary,
and I'll draw that line before you ask."*

> *"The chain I own runs from the semantic graph through the MLIR levels I control, and
> it ends at the handoff to LLVM and CIRCT. Below that line those backends are trusted
> and version-pinned, and I say so. What I can show you is the direction of travel: the
> build-time obligations are generated from the emitted MLIR and the linked ELF, and the
> Rocq step reproves the memory map read out of the actual binary. Narrow today, but it
> is artifact-side evidence, not IR-side. And on one target, eBPF, the final artifact is
> re-judged by a verifier I don't control, which is the shape I want everywhere."*

Concede plainly: hashing a binary next to an IR-level witness is integrity binding, not
semantic correspondence. Retire "every stage of compilation" from anything you say on
stage; a blog line saying it will be quoted at you (see the stale-lines list).

Follow-up they will land: *"So your TCB includes LLVM's optimizer and CompCert's does
not. Why your chain, for a regulated buyer?"* Answer with position 3: CompCert where
CompCert's scope fits, and this chain where it cannot reach: GPU code objects, FPGA
netlists, AI engines, and obligation classes (dimensional, grade, bounds with source
anchors) that no verified compiler carries. The trade is named, not hidden.

### "Re-proving the same formula twice tells me nothing. Where is the checked correspondence?"

First sentence: *"It's property-scoped preservation checking, not simulation-based
translation validation, and I'll keep those words apart."*

Then separate machine-checked from eyeballed, unprompted:

> *"Machine-checked today: thirteen obligations generated on the semantic graph, eighteen
> generated independently by the harness from the emitted MLIR and linked ELF, all
> thirty-one discharged. The build-time set is evidence about the output artifact. Not
> machine-checked: the correspondence between the design-time and build-time formula
> forms. The anchor identity line is an alignment check, and the formula-level match is
> read by eye today. The fix under design is deriving both forms from a single obligation
> definition so there is nothing left to match."*

His own published formulation is the close: preservation by re-check, not a fresh audit
of the artifact, offered with its limits attached.

### "The same unverified compiler emits the program and the obligations about it. That's circular."

**Hope for this question.** It is the sharpest one available and the honest answer is
strong. First sentence: *"Correct, and I'll name the trusted base before you do."*

> *"There is no mechanized semantics of Clef today; the encoding is the de facto
> semantics, and the elaborator is in the trusted base, full stop. What breaks the
> perfect circle today is partial independence: the build-time obligations come from the
> emitted artifact on a separate code path, and the Rocq step re-derives the layout facts
> through a foreign toolchain, readelf and objdump. A consistent compiler bug has to
> survive extractions it doesn't control to escape, and only for the narrow fact classes
> covered, and those extractors are themselves trusted, unverified parsers. The exit is a
> semantics document and a conformance suite, and that is prerequisite work I can name,
> not hand-wave."*

Do not reach for "two independent verification passes agreed." That framing is in an old
post and it is wrong twice: the independence is partial, and the corpus's own seam
framing says it is one graph, not two auditors.

### "CompCert proves every pass, for every program, machine-checked. State your theorem."

First sentence: *"CompCert gets its flowers first, and precisely."* Three beats, same
craft as the Mojo shape:

1. **Credit, specifically.** Once, for all programs, semantic preservation to assembly,
   machine-checked; Valex at the executable; Sewell carried seL4 to the binary; CakeML's
   theorem reaches the bytes. Say these accurately. Fumbling the credit is disqualifying.
2. **The different claim shape.** Per-artifact, property-scoped evidence about the
   shipped binary, in decidable fragments cheap enough to run inside every build, on
   targets where no verified compiler exists to reach for.
3. **The concessions that make beat 2 believable.** No Clef pass is certified today, so
   every edge sits in the safety-net case. Per-edge re-checks are not pass-correctness
   proofs. The compiler proof is roadmapped, sequenced after self-hosting.

Retire any "verification bolted beside the compiler" phrasing: CompCert is beside the
compiler and proven, so the line aims at the wrong target. The honest opponent is
source-only verification whose proofs die at extraction: the export disconnect, the hax
ML-DSA audit, the eBPF verifier asking its questions after the build. That is your
published ground and it is the ground this audience already stands on.

Follow-up: *"Self-hosting makes the proof harder, not easier. Why that sequencing?"*
Have your real reason ready in one sentence, and if you do not have one you believe,
say "fair," take it offline, and win the candor point instead of improvising a rationale.

### "Define 'witness.' What artifact, what type, which checker, what fails if it's wrong?"

A vocabulary audit, and it will come from the front row. First sentence: *"In artifact
terms: what exists today is verification conditions carried in-band with source anchors,
discharged by cvc5 at the seam."*

> *"The Huet framing is about the zipper keeping enough context to re-anchor obligations
> after a rewrite. That's real bookkeeping, not proof. There is no per-rewrite witness
> artifact with an independent checker today; the Alethe output is provenance, not
> assurance, because nothing checks it in the loop yet. What fails today if a rewrite is
> wrong is the downstream re-discharge or an anchor mismatch, and I'll say plainly that
> that is an indirect detector. The destination is Ohori-style: a rewrite ships a
> checkable transformation of its obligations. No pass has reached it."*

Discipline for the whole talk: "witness" only where an artifact exists; "certificate"
only for the terminal Alethe objects; "verification conditions" or "obligations" in
flight. This room audits nouns.

### "Which tools need qualification, at what TQL, and what credit do 31 unsats buy?"

First sentence, the flat concession that is already in your own docs: *"No qualified
toolchain exists and no certification credit is claimed today."* Then demonstrate the
map, because fluency is what converts this questioner:

> *"Under DO-330 the solver and harness sit as verification tools; Composer, MLIR, and
> LLVM are development tools, and the moment carried proofs substitute for downstream
> verification of object code, the compiler walks toward the stricter classification,
> and I'd rather name that trade than hide it. Nobody qualifies a large solver; the
> known move is qualifying a small proof-format checker in its place, and that is
> exactly why every obligation already emits an Alethe certificate even though nothing
> checks them in the loop yet. The evidence shape is aimed at a qualifiable
> architecture. The credit today is zero, and I'll say that number myself."*

If ISO 26262 comes up: the TI/TD analysis lands the harness at a high TCL precisely
because a generator bug can produce a vacuously true formula; the mitigation road is the
same checker, plus the independence inventory from the circularity answer.

### "Is 'physics-aware' just 'unit-consistent'? F = 2ma type-checks."

First sentence: *"F equals two m a type-checks, and I'll say that before you do."*

> *"What the types carry is an inventory I can state in one breath: dimensional
> consistency, grade and blade support, the rotor unit-norm obligation, exact
> accumulation. Those are invariant screens: necessary conditions that foreclose a class
> of unphysical models. They do not certify a physical one. The one genuine physics
> claim in the stack is structural: a model that holds its grade discipline transforms
> correctly under the symmetry group of its algebra's metric, and holding that
> structurally means it still transforms correctly on inputs the test set never covered.
> No conservation law, no PDE residual is checked today; that class would live at Tier 3
> and Tier 3 is immature. The declaration itself, whether your units and your algebra
> match nature, is validation work, outside the formal system, the same way requirements
> validity sits outside DO-178C."*

That last sentence is the one this audience will quote approvingly afterwards. Say it
unprompted.

### "Is 'verified training' a claim about the model or the plumbing?"

First sentence: *"The plumbing, and I'll tell you exactly what the plumbing buys."*

> *"What's verified: the model cannot leave its declared structure, gradients accumulate
> exactly, training memory is bounded, and the deployed weights are the trained weights,
> signed. None of that bounds task error. How wrong, how often, stays statistical, and
> these systems still get evaluated. What the structure buys that testing cannot:
> equivariance by construction holds under distribution shift, where an IEEE-trained
> network's approximate equivariance is a regularity the test set happened to confirm.
> That moves one error class from testing into types, the way type safety removes a
> fault class without proving a program correct."*

If they place your evidence in the tool-qualification and data-integrity columns of a
certification package instead of the performance column: accept the placement. It is
correct, and accepting it fast is the credibility play.

And if asked whether any Clifford network has trained under this stack end to end, the
winning answer is *"No, not yet,"* said fast, with the falsifier already designed: the
first end-to-end run, operation count of the emitted kernel against the dense count.

---

## Shorter stations: first sentences and the one concession each

- **Reproducibility five years out.** *"Re-checking is the audit path, not re-solving."*
  An archived certificate checked by a small deterministic checker reproduces forever; a
  fresh solver run is budget-bounded and does not. Concede: today there is a pinned
  solver version and committed certificates; no option-and-seed manifest, no archived
  solver binary, no checker in the loop.
- **Solver timeout policy.** Split by tier: Tier 1 terminates by construction; Tier 2 is
  decidable but budget-bound, timeout means undischarged, not unknowable; Tier 3 is
  semi-decidable and Not-determined is a steady state there. The policy shape: an
  undischarged obligation degrades the claim visibly, never silently, like the placement
  downgrade to supervised execution. Concede: the release-gate policy is unwritten.
- **MLIR can shed attributes.** Concede immediately: MLIR guarantees nothing for
  discardable attributes, which is exactly why the safety net exists, and the net's mesh
  is honest too: regenerated obligations catch loss that changes what is provable and
  miss loss that does not. Decisions already lowered into structure (widths baked into
  types) are safe; decisions riding as metadata are the exposed class. The FPS proposal
  makes obligations IR structure a pass must handle; it is not running.
- **Free theorems over what semantics?** The abstraction theorem is a paper meta-theorem
  over the ML-family core, not mechanized for Clef; parametricity is the design rationale
  for why Tier 1 carries no per-program proof burden, the operational trust story is the
  re-check, and FPS's own sentence applies: none of this makes a Clef program a proof.
- **"Decidable by construction" of what?** Own it: decidability is enforced, not
  discovered; the specification language was restricted until the leftover was decidable,
  and the leftover is the class of structural failures that today are caught by nothing
  at all. Then give the restriction its engineering rationale: the fragments were sized
  to a latency budget, cheap enough to dispatch inside the keystroke loop, which is what
  shifting proof to the cheapest point of correction costs and buys. Do not claim it
  covers what kills people. Range premises from profiling are hypotheses; the verdict is
  conditional on them, and the annotation is the developer-owned contract.
- **The 85 to 95 percent.** Classify it in their taxonomy: a property of the mathematics
  (computable from the signature by anyone), layered with a design claim (elaboration
  forecloses those entries and support invariance keeps them foreclosed through
  training), and no measured Fidelity artifact yet. Give the falsifier yourself.
- **Posit quantum bounds.** Forward error analysis is representation-independent; the
  posit claim is a smaller per-operation epsilon where amplitudes sit in the taper's
  band, and the quire deletes the accumulation term outright, an old Kulisch result the
  standard made compulsory. No fidelity bound has been machine-proved in this framework
  for either representation. Say so before the room does.
- **"Does any quantum Clef exist?"** *"No."* Early and unqualified. Then the exit
  criterion that makes optionality falsifiable: the verified-emulation path needs no
  hardware, so the first artifact is a small emulator with one discharged unitarity
  obligation, and until it exists this stays in the would-column.

---

## Do not say, consolidated

- "Unsat is a fact about the mathematics." (Fragment decidability is not solver
  correctness.)
- "The certificate covers every stage of compilation." (The fence.)
- "Two independent verification passes agreed." (Partial independence; and the seam is
  one graph.)
- "Global SMT theorem" for the release object. (What runs is per-obligation discharge;
  the defensible release object is a manifest.)
- "Translation validation" for the re-check, unqualified. (Property-scoped preservation.)
- "Certified" near any pass. "Witness" where no artifact exists. "Proof" where the
  bucket is designed.
- "Polynomial" said flatly about SMT (see `candid-notes.md` §13: fragments chosen to be
  cheap).
- Any sentence that treats emitted-but-unchecked Alethe files as assurance rather than
  provenance and roadmap.
- Anything unkind about CompCert, seL4, or SPARK. Credit precisely, diverge on claim
  shape.

---

## Stale lines an expert can quote back: the postscript pass

The same discipline as the Mojo post applies (see `candid-notes.md` §2: postscript, not
fact-refresh). Before the talk, sweep these published lines, because this audience reads:

1. Present-tense proof-shipping claims for designed machinery ("the proof ships with the
   artifact"; "verified through every stage by two independent processes").
2. "Closes the gap" beside the deferred artifact-level pass in the same post.
3. The eBPF optimizer "contractually bound... never raise an issue" absolute.
4. Solver naming: posts that say Z3 predate the cvc5 decision; roughly twenty site files
   carry it. The papers are already solver-generic.
5. "Gaussian elimination over Z^n" survivals: superseded by abelian-group unification.
6. The posit "cannot match" superiority absolute in the quantum post.
7. SpeakEZ attributions: companion posts now live on the Braidpoint site.

Each is one dated postscript, and every one converts a gotcha into evidence that you
track your own claims. That conversion is the entire game with this room.

---

## From lockdown to reach: the weave, and where it belongs

Deliver the reach material only after a scope concession has landed, never before. The
order matters: concede the boundary, then extend the chain.

> *"Everything you just watched is one mechanism: obligations as first-class structure
> on one graph, riding the lowering, re-checked where a pass isn't yet certified. The
> reach claims are that same mechanism carrying more invariant classes. Dimensional
> structure through code generation. Grade masks through training, so the sparsity you
> initialize is the sparsity you ship. Rotor norms as discharge obligations. And, held
> deliberately in the conditional, unitarity through a gate pipeline. The physics and ML
> story isn't a pivot away from the verification story. It's the verification story with
> more to verify."*

That paragraph is the talk's answer to the pivot-suspicion question before it is asked,
and it is true at every calibration this file has set: each added invariant class
inherits both the chain and the chain's named boundaries.
