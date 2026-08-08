# The yabuts

Anticipated objections with worked answers. Read this the morning of, as a refresher.

These are not slide content. Each one is a thing a sharp listener may raise, and the
difference between a good and a bad hour is whether the answer was already there.

> **The general rule.** Where the answer is a *status*, say the status. Where the answer is a
> *design position*, hold it — do not concede a deliberate choice as though it were a
> shortcoming. Several of the objections below are attempts, usually unintentional, to make
> you apologize for something you meant.

---

## 1. "Your demo barely uses your language."

**The observation is true and the inference is wrong**, so separate them immediately.

`Trace.pixel` is `while` loops over mutable accumulators, raw array indexing, `malloc` with
hand-computed offsets, fixed-point integers. No `let rec`, no lambdas, no collections.

**That is the multi-paradigm claim, not a way around it.**

> *"That's the point, and I'd rather you noticed. A raymarcher wants a tight mutable loop —
> so that's what I wrote. A purist language couldn't have produced that picture, and that
> imperative loop is exactly what crossed to the GPU unchanged. If I'd had to reach for a
> functional idiom to make the language look good, that would be the language failing, not
> succeeding."*

**And mutability is not a compromise in this family.** SML has `ref` and arrays. OCaml has
mutable record fields. F# has `let mutable`. **Haskell is the outlier**, and even there the
answer is `ST` and `IO`. If someone frames mutability as un-ML, that is a Haskell assumption
wearing an ML label.

### The separate, real status

Do not let the above bleed into a claim that the language is finished. It is not, and the
honest line is short:

> *"Closures are in progress. Higher-order functions, collections, the actor layer — planned
> and partly built. The demo doesn't exercise them because it doesn't need them, not because
> they'd fail."*

Two different facts. One is a feature, one is a status. Say which is which.

### And there is a third thing to say, which turns the status into a plan

> *"I'll rewrite this renderer when the functional structures are in and tested — and I'll
> show you the diff. Same image, measured against this one. If naming the abstraction doesn't
> make it shorter **and** at least as fast, that's a result too, and I'd want to know."*

This is not a promise to improve. It is a **commitment to measure**, and it is credible
because the instrument already exists — see `demo-as-instrument.md`. The imperative version
you are looking at today is the **control condition**.

> **Speaker note.** This is the strongest available answer to §1 and §2 together, because it
> converts "the language isn't finished" from a hedge into an experiment with a baseline. Do
> not oversell it — no dates, no predicted numbers. *"I'd want to know"* is the whole tone.

---

## 2. "You're promising formalism and shipping mutable ephemera. Which is it?"

The sharpest version of the above, and it deserves a real answer rather than a deflection.
**Take the ground rather than splitting the difference.**

> *"Both, deliberately. I wrote a piece on P versus NP where the operative line is that we
> don't fight the worst case — we work in the fragment where the decision procedure is
> complete. That's a claim about solvers, and it's the same claim about language design. Be
> formal where formalism pays: widths, ranges, placement, obligations that ride the lowering.
> Be pragmatic where it doesn't: the inner loop of a raymarcher. Choosing the fragment isn't
> having it both ways — it's the whole method."*

**Then the comparison that lands, offered without malice:**

> *"The tradition that can't do this is the pure one. Haskell has to apologize when
> practicality intrudes, or route around it. I don't, because I never claimed the whole
> program was a proof — only the parts where a proof is cheap enough to be worth having."*

> **Speaker note.** This is a *strong* position and should be delivered as one. The failure
> mode is hedging — "well, ideally everything would be pure, but…" — which concedes a frame
> you do not hold. You are not falling short of purity. You are declining it on purpose, in
> the specific places where it costs more than it returns.

---

## 3. "Will you build a game engine?" / "Could this be one?"

Four beats. Full treatment is in `qa-preparation.md`; the compressed form:

1. **Credit, and make it current.** Real-time rendering is the most disciplined performance
   engineering in software. Triangle count stopped being the interesting number years ago;
   shading, bandwidth and temporal stability are the hard problems now, and they are not
   easier than yours.
2. **Disqualify the demo before they do.** HelloWayland is not an engine and not a
   proto-engine. No input, no audio, no physics, no scene graph, no asset pipeline, no
   editor, no job system. The camera is three constants in a source file.
3. **Name the one thing it proves — and stop.** One function, no annotation saying CPU or
   GPU, compiled into both, images agreeing to within capture noise. *"That's not an engine
   result. It's a **placement** result, and placement is the one layer you can't build from
   outside the compiler."*
4. **The offer, not the deferral.** *"I'm building the layer nobody can build without me, and
   I want the engine to be somebody else's — not because it's a lesser job, because it's a
   **product**, and products need a maintainer who wants that job."*

**Never say "gaming is one application of a broader remit."** True, and it lands as a
demotion every time. Use §4 instead.

---

## 4. "So is this for games or for science?"

The formulation worth memorizing, because it ranks nothing and hands the substrate to both:

> *"They converge on the same last mile — projection, transform hierarchy, spatial
> acceleration, and the continuity ladder that decides whether a surface reads as a surface.
> Where they split is what the frame is **for**. **A game frame is a percept, and it's allowed
> to be an estimate** — which is why the last decade of engine work is temporal
> reconstruction, and that's sophisticated engineering, not a shortcut. **A scientific frame
> is a measurement, and its error has to be bounded and attributable.** Same last mile,
> different contract."*

Then the part that makes it an offer rather than a distinction:

> *"My differentiators are load-bearing on the measurement side and merely nice on the percept
> side. So serving the measurement case gives you a credible engine substrate for free."*

See `background/approximation-contracts.md` for why this is more than a rhetorical device —
it is the same bounded-approximation argument as FMM and as the renderer's own derived
tolerances.

---

## 5. "Aren't games just cheating, though?"

Do **not** accept this, even when it is offered as agreement. It is the fastest way to lose
the room's respect, and it is also wrong.

> *"No — and the distinction I'd draw isn't honest-versus-cheating. Frustum culling is
> perfectly rigorous: provably outside the frustum, therefore provably invisible, therefore
> skipped. Nobody calls that cheating. What engines also have is the unbounded kind — LOD
> thresholds, screen-space approximations — tuned by eye and validated by profiling. Both
> live in every engine. What I'm offering is making the second kind derivable, not replacing
> the first."*

That is Wigderson's point, and it is worth attributing: approximation is a legitimate and
**bounded** strategy. Beating 7/8 on the canonical constraint problem is itself NP-hard.
Approximation has a ceiling, and knowing where the ceiling is *is the contribution.*

---

## 6. "Can I build this? Does it build from your compiler?"

**Volunteer this before it is found.** It is checkable and being caught is far worse than
saying it.

> *"Not from HEAD today. HelloWayland needs a pinned March Composer, a pinned front end, two
> backported patches, and a second compiler for the GPU leg. That's my problem, not a
> community's, and it's the thing I'd fix before inviting anyone in."*

Saying this yourself converts the single most damaging discoverable fact into evidence that
you know where you stand.

---

## 7. "Isn't this just SYCL / Kokkos / OpenMP offload?"

> *"Those make a **kernel** portable. The program around the kernel is still C++. Here there's
> no other language — the Wayland client, the swapchain, the renderer and the GPU code object
> are all one language. That's a different claim, and it's the one I'd defend."*

Do **not** claim index-parameterized dispatch as novel. Kokkos has done it for a decade.

---

## 8. "How does one person target CPU, GPU and FPGA?"

**Answer before it is asked** — see Act II plank 3.

> *"I didn't. I built a middle end. The hardware backend is CIRCT — I attached a hardware
> compiler rather than writing one. MLIR-AIE is how AI-engine targets come into view, and
> that isn't mine either. What I own is the path from Clef down to where those backends pick
> it up, plus the decision about what gets placed where."*

Claiming less is what makes the rest believable.

---

## 9. "Your dialects aren't upstream."

Answer as a compliment to the stewardship, never defensively.

> *"They're not, and I'd argue that's the ecosystem behaving well. The LLVM Foundation is
> deliberately conservative about what lands — coherence is why MLIR is worth attaching to at
> all. And they're not mine: the delimited-continuations dialect came out of CMU for
> WebAssembly stack switching, the interaction-nets work from Buenos Aires. I use both far
> more generally than either was built for."*

---

## 10. "What about performance versus hand-written CUDA/HIP?"

You have not benchmarked it. Say so.

> *"I haven't measured against a hand-tuned kernel and I won't guess. What I can tell you is
> the GPU build holds vsync at 180 with the device about a third busy, and the image is
> measurably identical to the CPU path."*

---

## The two failure modes, in one line each

- **Conceding a design position as though it were a shortcoming.** §1, §2 and §5 are all
  attempts at this, usually unintentional. Hold them.
- **Defending a status as though it were finished.** §1's second half and §6 are the
  opposite risk. Say the status plainly and move on.
