# Candid notes

Between us. None of this goes on a slide in this form. It is here so that the public
version is smooth *because* the private version was honest, not because it was vague.

---

## 1. The thing most likely to damage you: shipped vs designed

This is the real risk in the talk, and it is not a competitor.

Reading `fearless-concurrency-gets-real.md` closely, a large share of the concurrency and
verification story is written in the **conditional**: *"the plan is to collect"*,
*"our compiler would report"*, *"this is illustrative dialect, the real attribute names
are still settling"*, *"the closure-capture case in this example is the escape
integration we are building now."*

That is honest in a blog post, where a reader can see the tense. **It is not survivable
on a stage**, because a keynote flattens tense. An audience watching two working demos
will assume everything else is also working, and if one person discovers otherwise
afterwards, the demos get retroactively discounted too.

**The discipline:** every claim in the talk falls into one of three buckets, and you say
which, in one clause, every time.

| bucket | phrasing | examples |
| --- | --- | --- |
| **Running** | "here it is" | CPU + GPU binaries, `.hsaco`, HelloArty bitstream, width inference, interval/bound obligations, **CCS + Baker → PSG → witnessed → MLIR** |
| **Built, not yet general** | "this works for the case I'll show" | escape classification, mutable bindings in scope, **the parallel-saturation primitives** |
| **Designed** | "this is designed, the lowering is specified, I'm building it" | wait-for edges, acyclicity discharge, `CCS8031`, **hypergraph joint constraint resolution**, **incremental compilation scope**, numeric selection, the timing `error`/`strict` policy |

**The below-the-waterline line to keep crisp**, because it is the one an expert will probe:
*the PSG exists and produced both demos; the joint constraint resolution over the
hypergraph — solving multi-way edges together rather than one at a time — is still in
design.* You draw that line yourself, before anyone asks.

One clause. Not a disclaimer slide — those read as weakness. Just *"that tier is designed
and I'm building it"* said in passing, at the moment it comes up. It costs two seconds
and it buys the entire talk's credibility.

> If you take one thing from this folder, take this. The demos are strong enough that
> you do not need to borrow credibility from the roadmap.

---

## 2. On the Mojo post — what to actually do

Do **not** do a fact-refresh pass. Do a **postscript** pass.

The 2023 post's value is that it made a falsifiable prediction and the prediction came
true. Mojo launched as a Python superset; that claim is gone. Your post said the def/fn
split might force *"a re-tooling of the project's goals."* It did.

Three edits, in priority order:

1. **Add a dated postscript.** "Written 2023. Here is what happened." The goalpost move
   is the story, not the compiler's licence.
2. **Add the second split.** Your thesis was that meeting the programmer in *syntax*
   forces bifurcation. `DeviceContext` / `enqueue_function` is the same split again on a
   new axis, from the same root cause. The pattern repeating is the strongest possible
   evidence for the original argument.
3. **Cut the closed-source line.** You have said it is immaterial and you are right —
   and it is now also wrong. Keep a claim only if it is load-bearing.

**One structural problem to fix:** the post closes on *"complementary explorations rather
than competitors."* That is gracious and it directly contradicts anything competitive you
say on stage. Someone will find it. Either soften the keynote or update the post — I
would update the post, moving the disagreement onto the design axis where it is real, and
keeping the generosity toward Lattner's work.

**Also retire "statically-typed functional foundation"** from that post. Given the
multi-paradigm positioning, replace it with the scaffold/structure framing: you and Mojo
stand on the same C++ scaffold (MLIR); the difference is what got built on top.

---

## 3. On the Rust post

`rust-revisited.md` is from **December 2021**. Nearly five years. It is superseded by
`fearless-concurrency-gets-real.md` in every respect that matters. Either mark it as
historical or fold the useful parts forward.

The June 2026 post is strong and needs only a short **Polonius postscript** — see
`competitive-landscape.md` for the two moves (the liveness-word irony, and the
pre-emptive answer that Polonius does not make the analysis interprocedural).

Timing note: Polonius Alpha hit nightly on **4 August 2026**, eleven days before the
talk. If you add that postscript, you will be one of the few people who has connected it
to the liveness argument at all.

---

## 4. On the Python post

`pondering-python.md` (2022) fights on ONNX metadata loss. That is a narrow beachhead and
it invites an argument with people who know that pipeline better than you do.

Promote your private framing instead: **Python is a coordination layer over someone
else's C++.** Every acceleration story leaves the language. That is the same critique you
make of Mojo, one level more severe.

And a tone note: the room mostly writes Python. Punching at it reads as insecurity.
Be generous about its reach — you do not need to win this one, because nobody claims
CPython puts the same code on a CPU and a GPU.

---

## 5. The gap between "concurrency-centred" and what the demos show

Someone sharp will notice that a talk centred on concurrency ends with a raymarcher and
some LEDs — no actors, no mailboxes, no deadlock analysis on screen.

That is a real gap. The bridge is **placement**, and you should build it explicitly in
Act II rather than improvising it in Q&A: an actor's wait-for edge and a pixel's
substrate assignment are the same *kind* of fact — something the compiler derives rather
than something the source declares.

Worked answer is in `scaffold/qa-preparation.md`. Have it ready; it is the best question
you could be asked and you should be visibly pleased if it comes.

---

## 6. Operational risk, stated bluntly

The HelloWayland toolchain has **evaporated three times** and each reconstruction is
20–40 minutes. The build also depends on:

- A pinned Composer that HEAD cannot substitute for
- Two hand-applied clef patches
- MLIR plugins matched to *system* LLVM, not to the pin
- A second, different Composer for the `.hsaco`
- A hand-maintained tree-shake anchor (`KernelMain.clef`) that only the kernel build
  validates

That is five single points of failure between you and the demo that is the centrepiece of
Act III. **Build everything before you travel. Capture everything. Do not touch a
compiler on site.** `scaffold/demo-runbook.md` is the document that matters most in this
whole compendium.

---

## 7. Where I would push back on you

Two places, offered as friction rather than agreement.

**The MAX-as-actor line.** It is good and you should use it — but "actor" is load-bearing
vocabulary in your own framework, with a precise meaning (owns an arena, `PostAndReply`
creates an edge the compiler reads). Using it loosely for MAX invites *"so what
distinguishes yours?"* You want to answer that, not dodge it. The phrasing in
`qa-preparation.md` builds the distinction into the line itself.

**"Negative cost of abstraction."** Strong phrase, and it will get quoted back at you
without its mechanism. Always attach the *why*: these were negative-cost because the
abstraction was the true structure, and the earlier code was paying to simulate a form it
had not named. Without that clause it reads as "abstractions are always free," which is
the version that gets you dismissed by exactly the systems people you most want.

---

## 8. How to represent the Turion Space connection

Handle this deliberately, because the failure mode is *inference*, not misstatement.

**The facts.** You are in platform systems at Turion Space, building in-house AI agentic
support for their teams. You are not doing precision computation as your job. What the
role gives you is **adjacency** — close contact with teams whose work is bound by
precision concerns, and a bird's-eye view of the old-school methods they build with.
That view is what makes you confident about the strategy Fidelity is taking.

**Why this needs care.** There will be aerospace people in this room. If you say "I work
at Turion Space" in a talk about fixed-point arithmetic and verified lowering, the room
will *infer* that you do precision/GNC work there. Nobody will have lied, and the seam
will still be found — and once an audience catches an implied credential that does not
hold, they re-audit everything else you said, including the parts that are airtight.

**The fix is one clause.** Do not omit the connection; frame it as a vantage point rather
than a credential:

> *"I'm at Turion Space in platform systems — I build the in-house AI tooling for the
> teams there, not the flight-critical work. But sitting next to people who compute like
> that gives you a view of the old-school methods they rely on, and it's a large part of
> why I'm confident about the direction here."*

That sentence is stronger than the over-claim would have been. It says you have the
vantage point, it disclaims the credential before anyone tests it, and "the old-school
methods they rely on" is a genuine compliment to the people most likely to be skeptical —
which converts them into allies for the fixed-point and verification material.

**Where it belongs:** the bio moment in Act I, once, in passing. Not on a slide. And keep
it out of the demo narration entirely — the eclipse and the shadow work stand on
measurement, not on employer.

**In Q&A:** if asked "does Turion use this?" the answer is a flat no with no hedging.
Anything softer will be heard as "not yet, but soon," which is a claim you cannot make on
someone else's behalf.

---

## 9. Backend adoption is your credibility argument — use it early

The doubt this talk invites is not "is MLIR the right choice." It is **"how is one person
doing all of this?"** A solo founder claiming CPU, GPU and FPGA in one hour is exactly the
shape of claim an experienced engineer discounts on principle.

The answer defuses it completely, and it costs you nothing you actually own:

- **CIRCT** is the hardware backend. You attached a hardware compiler; you did not write one.
- **MLIR-AIE** is how AI-engine targets come into view. Also not yours.
- What *is* yours: the type universe, the PSG, the lowering discipline, the DCont/INet
  dialects, and the placement decision.

**Claiming less makes the rest believable.** Put it in Act II at plank 3, not in Q&A —
an unvoiced doubt never gets answered, and it quietly discounts everything after it.

It is also the strongest form of the MLIR compliment: modularity is not an aesthetic
property, it is **leverage**. Lattner built for reach beyond his own grasp; the payoff is
that people he never met can attach to it. You did, three times. That pairs the
"credible engineering" line with evidence instead of sentiment.

---

## 10. The unifying pattern — you adopt, and you generalize

This is the biggest structural improvement to the talk and it deserves stating once,
plainly, because it reorganizes everything else.

**Nearly every component is someone else's, built for a narrower purpose than you put it
to:**

| component | built by, for | what you do with it |
| --- | --- | --- |
| CIRCT | hardware compilation | the FPGA backend |
| MLIR-AIE | AI-engine targets | the accelerator path |
| **DCont** | Kang et al., CMU — WebAssembly stack switching | the sequential strand, on every target |
| **Inet** | Martín Coll, UBA — Lafont's interaction combinators | the parallel strand, everywhere |
| **SMT** | CIRCT, for hardware equivalence checking | an application language's obligations, any target |
| *Triton* | GPU kernels | *contemplated — fine-tuning* |

The pattern is identical in every row: **someone built it for one purpose; you use it
generally.** That, and the middle end that makes them cohere, is the contribution.

**Why this is a stronger position than the one it replaces.** "I wrote dialects nobody
else has" is an authorship claim — impressive-sounding, hard to verify, and it invites
"so it's all bespoke and unreviewed." "I use other people's dialects further than they
were built to go" is a *breadth* claim. It is checkable, it is humble, it explains how a
small team reaches five substrates, and it makes every component's provenance an asset
rather than something to account for.

It also makes the SMT generalization claim stop being a one-off boast and start being an
instance of a habit.

**And it has a second beneficiary, which is worth saying out loud.** When a dialect gets
exercised well outside its original purpose and holds up, that is evidence back to its
authors that the upstreaming pathway was worth the effort. You get a working compiler;
they get a data point that the thing generalizes. Both of those depend on the authors
having been disciplined about shared edges in the first place — which is the concrete
version of the compliment you keep paying the ecosystem.

> **Where this belongs:** Act II plank 3 (backend adoption), the dialect slide, and the
> close. Do not let it read as modesty. It is a claim about *leverage*, and leverage is
> the reason the demos exist at all.

---

## 11. The burden argument — the honest version and the sayable version

Worth getting right, because it is the one claim in the talk that an experienced room
will *want* to disbelieve, having been promised "easy" many times before.

**The candid version.** There is fool's gold in the Python ecosystem: it presents as
"everything is easier" when what actually happens is that you are inured to constant,
low-grade friction until you carry it yourself as a Pavlovian response. The burden is not
removed. It is *distributed* — into runtime failures, into convention, into "you'll learn
the gotchas," into a stack of C++ someone else maintains. Diffuse friction is harder to
notice than concentrated friction, which is exactly why it reads as ease.

**Do not say that from a stage.** Most of the room writes Python, the critique sounds like
contempt for their daily work, and you will spend the rest of the hour with an audience
that has decided you look down on them.

**The sayable version keeps the whole argument:**

> *"Every domain carries its own frame and its own irreducible burden. Nothing removes
> that. What a language can do is avoid adding a **second** burden on top — a different
> syntax, a different mental model, a different toolchain, once per domain. One consistent
> ML-family syntax spanning a CPU renderer, a GPU kernel and a Mealy machine is plausibly
> as light as the varying burdens of domain specificity can be."*

**Why this framing is unusually strong:** it is a **lower-bound** claim, not a marketing
one. You are not promising ease. You are claiming the language does not *exceed* the
irreducible cost — which is falsifiable, modest, and therefore believable. Engineers who
have been sold "easy" three times will notice that you did not say it.

**Where it belongs:** on the `Behavior.clef` slide in Act III, immediately after three
slides that have been making the compiler sound clever. It is the counterweight, and the
concrete anchor is exact — *the compiler infers the widths; it does not infer that you
wanted a Mealy machine.*

It also pairs with the sovereignty rule from `numeric-selection.md`: a developer who names
a precision and a range gets exactly that. Both say the same thing — the compiler assists,
it does not pretend to know your domain.

---

## 12. Put every comparison at the depth it lives at

A one-line discipline that resolves most of the tonal risk in the talk.

| depth | comparison | why |
| --- | --- | --- |
| **above the waterline** | **F#** | syntax, the handle, ergonomics. Warm, lineage-respecting. This is where the room's affection lives. |
| **below the waterline** | **Rust** | analysis scope — what the checker can actually see. Technical, evidence-led. |
| **masthead** | none | the concurrency substrate is its own thing; there is no natural peer to name. |

**The below-water claim against Rust is the strongest technical comparison in the talk**,
and Act III now supplies the evidence rather than the assertion: a timing property whose
path crosses three functions, which a function-local analysis cannot compute. Ryhl's own
words — *"just looking at a single function"* — make the comparison for you.

Deliver it as evidence, never as a verdict. *"Here's a property that crosses three
functions"* lands; *"our analysis is better than Rust's"* invites a fight you do not need.

**And keep F# out of the below-water sections entirely.** It never attempted
cross-boundary analysis of this kind, so comparing it there is a category error — and it
reads as ungracious to a room that came partly for F#. The honest summary is that on these
properties F# is not a competitor at all; it is the lineage. Say nothing rather than
something faintly diminishing.

---

## 13. The proof story — how far to go, and one word to avoid

You have written about this extensively, and the temptation on stage is to draw on that
depth. **Don't.** You said it yourself: there is no proof infrastructure standing yet, and
this is the single easiest place in the talk to get caught borrowing credibility from a
design.

**What is fair game — design framing, one or two sentences:**

> *"The discipline is to choose obligations that live in fragments cheap enough to settle
> while you type, and largely without annotation. That's what makes verification something
> the editor can do rather than a batch pass at the end."*

That is honest, it is genuinely your design position, and it is enough.

**One precision flag, because it is the kind of thing that gets corrected publicly.**

Be careful with the word **"polynomial."** Said flatly about SMT it invites a correction —
QF_LIA is NP-complete in general, and someone in a room with formal-methods people will
know that. What is actually true, and stronger, is that **you deliberately choose the
fragments**: interval and bound checks, difference-logic-shaped constraints, and the
rank-function acyclicity test for wait-for edges. Those are cheap because they were picked
to be, not because SMT is cheap.

| ❌ | ✅ |
| --- | --- |
| "resolution is polynomial, so it settles in microseconds" | "these obligations sit in fragments chosen to be cheap to decide — which is why they can run at design time" |

The second version credits the *design decision*, which is the interesting part anyway.
"It's fast because I chose decidable, cheap fragments" is engineering. "It's fast because
proofs are polynomial" is a claim about someone else's field.

**The connective tissue this supplies for last year's talk** is worth the slide it now has
in plank 4: the Firefly talk promised dependent types and two Z3 runs. An audience member
who was there will wonder what happened to that. The answer — it narrowed to cheap
fragments carried in-band, and that is *why* it can run while you type — turns an apparent
retreat into the actual advance.

---

## 14. The Triton / Unsloth idea — how to talk about it without overclaiming

The idea: skip Unsloth's Python scaffold, attach to **Triton's MLIR lowering** as a fresh
backend, and bring model fine-tuning inside the same discipline as everything else.

**Why it is genuinely exciting.** Triton's pipeline is MLIR-native (Triton IR →
TritonGPU → LLVM/PTX). An integration point at the dialect level would give you their
kernel machinery without inheriting their frontend — which is the same move you already
made twice with CIRCT and MLIR-AIE. It is not a fantasy; it is the pattern you have
executed before.

**Three honest caveats to hold in mind, even if you do not say them all:**

1. **Triton's dialects carry a programming model** — block/tile-level, with its own
   assumptions about how work decomposes. Attaching means accepting some of that model,
   the same way adopting CIRCT means accepting its hardware abstractions. Not free.
2. **Fine-tuning is a numerics story**, and your discipline is fixed-point and dimensional.
   That is an interesting collision, not an obvious fit, and someone in an ML room will
   ask about it before they ask about anything else.
3. **You have not started it.** Say so plainly.

**The framing that works:**

> *"I haven't built that. What I'm telling you is that it's contemplatable — and that it
> wouldn't be, without MLIR's modularity. Five years ago the answer to 'can you reach
> that' was 'rewrite a compiler.' Now it's 'attach to a dialect.'"*

**What not to do:** do not put a timeline on it, do not imply work is underway, and do not
let it drift from *third horizon* into *roadmap*. It belongs in the close, as evidence
that the strategy has legs past the two demos — which is a different claim from promising
the next demo.

> Your own phrase for this from earlier work is the right one: these speculative reaches
> are about **orientation, not destination**. Say it that way and nobody mistakes it for
> a commitment.

---

## 15. ThreeBody, BAREWire, and the framing to keep private

Two things here are strategy, not slide content.

### The ThreeBody slide is a door, not a demo

Its job is narrow: **let specific people recognise their own problem and come find you.**
It is not to explain ThreeBody, and it must not read as running.

Who you are actually addressing, and with what:

| audience | the sentence that reaches them |
| --- | --- |
| Turion / SpaceX / astrodynamics | *softening is wrong for point-mass exactness; regularization is the honest alternative* |
| numerics and posit people | *b-posit and the quire, with Gustafson's direct guidance* |
| life sciences, healthcare | *precision is the problem, not throughput* |
| quant finance | *exactness under accumulation* |

**The Jane Street line is already drawn for you** and it is worth knowing it is there.
Act II credits their Incremental as where the cold half matured industrially. If those
people hear about this talk, it already speaks their vocabulary in one register and their
precision concern in another. You do not need to court them; you need to not fumble it if
they call.

The forward-backward return is the demo hook. Anyone who has done orbital work knows both
what softening costs and that reversal is the honest test — so **name it and stop.**
Explaining it to that audience is the one way to lose them.

### "Trojan Horse" stays in this document

Your private framing for the BAREWire connectors is a Trojan Horse — bridge to .NET,
TypeScript, Rust, Go, Zig, Odin, and the Atelier plan to eventually port those languages
*to* Clef. Farscape is phase one. It is a good strategy and the Odyssey reference is
culturally live right now.

**Do not say it from a stage.** A Trojan Horse deceives the people who accept it. Said out
loud to a room containing .NET and Rust developers — while pitching interop *to* them —
it converts a generous offer into a declared intent to absorb their ecosystem. You would
be handing the exact objection to the exact people.

| ❌ private framing | ✅ public framing |
| --- | --- |
| "a Trojan Horse into those ecosystems" | "a bridge — you don't have to adopt anything to talk to it" |
| "eventually port those languages to Clef" | "meet low-level code where it already is" |

The public version is not a softening of the truth. **It is the near-term truth**: the
immediate value genuinely is that a team keeps its stack and still gets a structured
contract across the boundary. The longer play does not need saying, and saying it costs
you the near-term one.

> Keep the Atelier porting plan out of the talk entirely. It is the most interesting thing
> in this section and the least sayable.

---

## 16. What is genuinely strongest, in case you need to choose

If the talk collapses to one claim, make it this one — not the MLIR claim, not the
lineage claim:

> **There is no host language.** Performance-portability frameworks make a *kernel*
> portable; the program around it stays C++ or Python. Here the Wayland client, the
> swapchain, the renderer and the GPU code object are all the same language, and the
> renderer crosses to the device unannotated.

It is demonstrable, it is uncontested, it is visible on stage, and it is the one thing in
this landscape I could not find a peer for.
