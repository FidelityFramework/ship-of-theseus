# Q&A preparation

Worked answers for what the room will actually ask. Rehearse the first sentence of each:
that is the part that determines whether you sound prepared or cornered.

---

## The ones that will definitely come

## The Mojo exchange: rehearse this one as a shape, not a script

**Mojo and MAX are not in the talk.** You are not putting anyone on blast. But you have a
published post about Mojo, and someone who has read it will draw it out, probably warmly,
possibly not. Because you speak extemporaneously, the risk is not that you lack a
position. It is that you have to *construct* a nuanced one live, in front of people, and
construction is where the shoelaces are.

So do not memorize sentences. Memorize **three beats, each with one job.** If you lose
your place, you only need to know which beat you are on.

### The shape

| beat | its one job | roughly |
| --- | --- | --- |
| **1. Credit, specifically** | prove you are not a hater | *"Lattner built MLIR so its reach would be materially beyond his own grasp. That's credible engineering. Very few people design that way."* |
| **2. The divergence, as evidence FOR beat 1** | stay on ground you can hold | *"Which is why I can use dialects he never anticipated together. DCont came from CMU for WebAssembly, INet for accelerator targeting. I wrote neither. The divergence isn't what we each built **on** MLIR; it's how far into it we each reach."* |
| **3. Return to your own work** | don't litigate them | *"That's what lets one renderer reach a CPU, a GPU and an FPGA with its obligations travelling along."* |

Then **stop.** The stop is the part to rehearse hardest: extemporaneous speakers
over-talk, and every extra sentence is a new place to trip.

### Why this shape is unusually safe

Beat 2 is a **compliment continued**, not a pivot into criticism. You are saying: *he
built for reach beyond his grasp, and here I am out past the grasp, which is the proof
the engineering was good.* There is no unkind word anywhere in the answer, and the
technical point still lands fully.

That matters more than it sounds. The failure mode in this exchange is tonal, not factual.
An answer with no edge in it cannot be quoted back as a swipe, which means you can give it
warmly and move on without wondering how it read.

### The one axis, and why only one

**Bifurcation. Not purity, not performance, not corporate ownership.**

You object to picking a *dialect per function* (`def`/`fn`), and then again *per substrate*
(`DeviceContext` / `enqueue_function`). Same root cause: meet the programmer in syntax and
every new capability costs another syntactic fork.

This axis is safe for you specifically because **you are multi-paradigm**. The renderer
that crossed to the GPU is imperative: mutable accumulators, `while` loops, raw indexing.
So nobody can make "you're a functional purist who dislikes mutation" stick. Any other
axis is weaker. Stay on this one even if invited elsewhere.

### If pushed: the escalation ladder

Take these in order. Do not skip ahead. Each rung is only needed if the last did not settle it.

1. **The prediction.** *"I wrote that piece in 2023 and the thing I called was that the
   split might force a re-tooling of the project's goals. Mojo launched as a superset of
   Python. That claim is gone now. I'd rather be right about the mechanism than right
   about the company."*
2. **The second split.** *"And it happened again on a new axis: the device context is
   the same fork, one substrate over."*
3. **MAX, only if they raise it.** The actor line (see below).
4. **Concede the ground you don't need.** *"They're doing something I'm not trying to do,
   for a much larger audience than I have."* This is true, it costs you nothing, and it
   ends the exchange gracefully.

### If MAX comes up

Lead with the hedge. It makes the observation generous rather than a gotcha.

> *"Without knowing the code, I read MAX as something actor-shaped: it owns state, it
> mediates devices, it answers requests. I'd hesitate to call it a runtime in the
> pejorative sense; that job has to be done somewhere. The difference is **when** it's
> done and **who can see it**. When one of our actors waits on another, that's an edge in
> the program graph the compiler reads. MAX's coordination happens at runtime, where
> nothing can prove anything about it."*

Note the built-in distinction: it pre-answers *"so what makes yours different?"* rather
than leaving that hanging, which protects your own precise use of "actor."

### Things that will trip you, named in advance

- **Do not say "Mojo is closed source."** Expiring, and load-bearing for nothing.
- **Do not mention Qualcomm unless they do.** A week-old acquisition is gossip, not
  argument, and it makes you sound like you are tracking the company rather than the design.
- **Do not claim Mojo can't do CPU+GPU.** It plainly can, there is an SC'25 paper, and
  someone will have read it.
- **Do not say "def/fn shows they don't understand FP."** Wrong axis, and it hands them
  the purity counter.
- **Never phrase the dialect point as being about people.** The technical claim is fair:
  a language whose parallelism is independent work over elements has no slot for
  continuations or net rewriting. The claim about *engineers* is not, and it will cost you
  the room instantly. Say *"their model has no place for it,"* never *"they wouldn't know
  what to do with it."* Same content, opposite reception.
- **Do not compare performance.** You have not benchmarked and neither has the room.
- **Do not let it run past ~45 seconds.** If you are still talking about Mojo after that,
  the room has learned that Mojo is on your mind. Use rung 4 and get out.

### If the question is specifically about MLIR: "aren't you both just MLIR projects?"

This is where the dialect point belongs. Do not lead with it. It is too much machinery for
an opening answer.

> *"MLIR isn't one thing: it's a dialect framework, and the dialects are where the
> semantics actually live. Saying we both use MLIR is a bit like saying two programs both
> use text files. I'm using a delimited-continuations dialect that came out of CMU for
> WebAssembly stack switching, and an interaction-nets dialect built for accelerator
> targeting. I wrote neither. The divergence isn't what we each built on MLIR: it's how
> far into it we each reach."*

If they know the ecosystem well enough to press on verification:

> *"The SMT dialect came out of CIRCT for hardware equivalence checking, and the compiler
> folks now use it for translation validation: checking their own passes. Both of those
> have a fixed target in mind. If your compiler is free to place work on a core, a GPU
> thread or a Mealy machine, then verification tied to one target breaks the moment it
> exercises that freedom. So the obligations have to travel. That generalization is the
> part I'm the only one I know of doing."*

**Keep "the only one I know of" exactly as written.** Never upgrade it.

### "Where did those dialects come from?" / "Are they mature?"

**You are a downstream consumer here, and that is the good news.** Answer as a user, not
as an author.

> *"I didn't write them, and I don't ship them. The delimited-continuation dialect is Kang
> and colleagues at Carnegie Mellon, built for WebAssembly stack switching, which I love as
> a use case. The interaction-net dialect is Martín Coll at Buenos Aires, implementing
> Lafont's interaction combinators as rewrite rules. What I took from both is the
> structure — enumerated shared edges, rules that fire only on a complete source set — and
> I put that structure in the program graph itself, above the compiler's witness boundary,
> so what reaches MLIR is standard dialects. Their dialects are prior art I learned from,
> not a dependency."*

If pressed on what is actually yours:

> *"The duality. That computation expressions split into a continuation path for
> sequential effects and an interaction-net path for the pure parallel part, and that
> each has its own algebra, so the compiler can fuse frames on one side and reorder freely
> on the other. The dialects are theirs. The decomposition is mine."*

Then the part that makes it more than a credit line:

> *"And there's a second benefit that isn't mine. If someone exercises a dialect well
> outside the use it was built for and it holds, that's evidence back to those authors
> that the upstreaming pathway was worth it. I get a working compiler; they get a data
> point that the thing generalizes."*

Then, if it is still live, the substance:

> *"And they'd only make sense inside a model that has continuations and non-trivial
> parallelism in it. They're not a pass you import: they're a commitment to how
> computation comes apart and goes back together."*

If there is room, the deeper compliment (this is the substance, not the office):

> *"And what strikes me from the outside is that twenty years of lessons about running
> that project stayed inside the organization instead of walking out the door. That
> continuity is probably what steadied things after a looser period, when the bar for
> landing contributions was low enough that coherence was at risk. Frameworks that don't
> learn that lesson accumulate dialects until nobody can reason about the whole."*

Two guardrails on that:

- **You never need to name who holds the office.** The argument is about retained
  judgment. A personnel detail adds nothing and invites a reading you did not intend.
- **Frame it as your read** (*"from the outside it looks like…"*) because it is a claim
  about someone else's institutional history. Avoid anything resembling *"they nearly
  wrecked it."* That invites a correction from someone with standing to make it, over a
  point you do not need to win.

### The 10-second version, if you only get one sentence

> *"Lattner built MLIR so its reach would exceed his own grasp: that's credible
> engineering. I'm out past the grasp: our concurrency dialects aren't upstream. The
> divergence isn't what we built on MLIR, it's what we built into it."*

### "What about MAX? Isn't that a runtime?"

Your own framing, and it is a good one. Stay generous:

> *"Without knowing the code, I read MAX as something actor-shaped: it owns state, it
> mediates devices, it answers requests. I'd hesitate to call it a runtime in the
> pejorative sense; that job has to be done somewhere. The difference is **when** it's
> done and **who can see it**. When one of our actors waits on another, that's an edge in
> the program graph the compiler reads. MAX's coordination happens at runtime, where
> nothing can prove anything about it."*

### "Isn't this just SYCL / Kokkos / OpenMP offload?"

The honest and strong answer:

> *"Those make a **kernel** portable. The program around the kernel is still C++. In this
> demo there is no other language: the Wayland client, the swapchain, the renderer and
> the GPU code object are all Clef. That's a different claim, and it's the one I'd defend."*

Do **not** claim you invented index-parameterized dispatch. Kokkos has done that for
years and someone will know.

### "Why not just use Rust?"

> *"Rust is a good language and it made a deliberate trade I respect: it started in the
> ML family, in OCaml, with a GC and green threads, and gave those up to be a C++
> replacement. I wanted the ML substrate kept. And the specific thing I want that Rust
> declined is liveness: the borrow checker proves things about memory, not about
> progress. A Rust program can pass every check and still deadlock."*

If they mention the new borrow checker: Polonius Alpha landed on nightly 4 Aug 2026.
It improves **precision within** the function-local frame: NLL case #3, lending
iterators. It does not make the analysis interprocedural, and it says nothing about
deadlock. Note the irony gently: it is a *liveness*-based formulation of borrow
checking, where "liveness" means dataflow liveness, not the progress properties
"fearless concurrency" implies.

### "Have you talked to Don Syme about this? What does he think?"

Act I's provenance beat invites this, warmly, from the F# contingent. The boundary: pointers are not endorsement. Never imply his blessing, and never speak for him.

> *"The pointers were real, and naming them is credit given where it's due. What he thinks of where I took them is his to say, not mine."*

If pressed on whether he has seen Clef: answer factually, whatever the fact is that week, and stop there. "I don't know" is a complete answer.

### "Is any of this open source? Can I use it?"

Answer plainly and do not oversell readiness. Open core is the model. Say what is
usable today and what is not. The room forgives "not yet" and punishes "sort of."

---

## The ones that are harder, and more likely from the front row

### "You say concurrency is the centre, but this demo is one core and a kernel dispatch. Where are the actors?"

This is the sharpest question available and you should welcome it.

> *"Fair. This is the **substrate** half of placement. Olivier, the actor layer, is the
> coordination half, and the deadlock work is the proof discipline over the same graph.
> What today shows is that the placement machinery works across a hardware boundary,
> which is the harder of the two and the prerequisite for an actor on a CPU talking to
> logic on an FPGA. HelloArty's `Shared/Contract.clef` is the first inch of that."*

### "How does one person build a compiler that targets CPU, GPU *and* FPGA?"

This will be asked, or it will be thought and not asked, which is worse, because an
unvoiced doubt does not get answered. **Volunteer the answer in Act II** rather than
waiting for it.

> *"I didn't. I built a middle end. The hardware backend is CIRCT: I attached a hardware
> compiler rather than writing one. MLIR-AIE is how AI-engine targets come into view, and
> that isn't mine either. The thing I actually own is the path from Clef down to the point
> where those backends pick it up."*

Claiming less makes the rest believable. And it converts the doubt into the
strongest compliment you pay MLIR all hour: **modularity is leverage, not aesthetics.**

Follow-up (*"so what's genuinely yours?"*):

> *"The type universe, the program graph, the lowering discipline, and the two concurrency
> dialects. And the decision about what gets placed where: that's the part no backend
> makes for you."*

### "How much of the verification story actually runs?"

Do not bluff. See `background/candid-notes.md`.

> *"The interval and bound tier discharges today. The wait-for tier, deadlock freedom as
> an acyclicity obligation, is designed, the lowering is specified, and it is being
> built. I'd rather tell you that than have you find out."*

### "What's the performance versus hand-written CUDA/HIP?"

You have not benchmarked against hand-written kernels. Say so.

> *"I haven't measured against a hand-tuned kernel and I won't guess. What I can tell you
> is the GPU build holds vsync at 180 fps at about a third of the device busy, and the
> image is measurably identical to the CPU path."*

### "You're at Turion Space. Do they use this?" / "Is this flight software?"

Flat no, no hedging. Anything softer is heard as "not yet, but soon," which is a claim
you cannot make on someone else's behalf.

> *"No. I'm in platform systems there: I build the in-house AI tooling for the teams,
> not the flight-critical work. What it gives me is a view of how people who compute
> under those constraints actually build, and that's informed the direction here. But
> this is Braidpoint's work, not theirs."*

See `background/candid-notes.md` §8. The risk is not misstatement. It is the inference
the room draws if you leave the boundary unstated.

### "Why fixed-point? Why no floats?"

Good question, real answer, and it ties to Act I:

> *"Partly discipline: it forces the dimensional types to do real work. Partly reach:
> the same renderer has to be plausible on a device with no FPU. And partly Bob Moog's
> encyclopedia entry, which is where I first learned that floating-point accuracy is not
> an abstract concern."*

That last clause closes a loop from last year's talk. Use it.

### "How do you talk to GTK, WebKit, Wayland? Where's the FFI story?"

Zero slides carry it on purpose: the talk's flagship claim points the other way ("no host language"). WrenHello is the concrete exhibit if it comes up:

> *"Declared externs, resolved by symbol name. WrenHello's backend binds webkit2gtk with `FidelityExtern` declarations, and its message handler is a top-level Clef function the C side finds via dlsym, the same callback pattern HelloWayland uses for its Wayland listeners. Farscape is the tool that generates that class of binding from C headers, so the bridge meets C where it is. It's phase one of the BAREWire connector story."*

If they push on "so there IS C underneath": the libraries are the platform's (GTK, WebKit, libwayland, ROCm). The claim was never "no C in the address space." It is "no host language and no runtime underneath the program." The vendor's stack is linked because every desktop program on earth links it, and the "whole program" slide already says so about HIP.

### "Does this help with certification?" (the automotive / aerospace follow-up)

The Ada/VHDL beat in Act I will bring this person to you afterward. The answer has a spine and a hard boundary, in that order:

> *"Designed with that world's constraints in mind, not qualified for it. Three things point that way. Every dimensional category lives in a decidable fragment, so the solver always answers yes or no: no fuel heuristics, no 'unknown'. Obligations carry source positions, so the evidence traces back to the line of intent. And the division of authority is explicit: the compiler owns structural facts, the qualified tool owns its verdicts, you declare the policy connecting them. That last one is the posture your world already runs on."*

Then the boundary, unprompted, because this audience trusts boundaries more than claims: *"Nothing here is qualified, and I'm not going to imply otherwise. Tool qualification is its own multi-year discipline. What I can show you is the shape of evidence the build already produces."* Point at HelloProof if it has been shown, and at the proof-trace chapters for the deep read.

---

## Questions you should hope for

- *"What broke when you replaced the type universe?"*: the best question available;
  you have a year of concrete answers.
- *"What does the compiler do when it can't prove the placement?"*: downgrade to
  supervised execution with a visible label. Strong answer, shows the design is honest.
- *"Why is the shadow budget the same on both substrates?"*: because a shorter march is
  a different picture, not a cheaper rendering of the same one. Converged at
  12 steps, shipped at 16, measured against a 64-step reference.

---

## The rule for anything you do not know

> *"I don't know. As of my reading of their work this month, here's what I believe, but
> I'd want to check before I told you something wrong."*

This is the same "as of this date" device that protects the competitive claims. Using it
in Q&A signals that you track the field rather than having taken one snapshot, and it
converts a potential adversary into someone who will send you a link afterwards.
