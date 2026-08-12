# Act I: The Ship

**0:03–0:16 (13 min).** Answers: *What was the ship, and what was it for?*

---

## Slide: Cold open (no slide: the board)

The Arty A7-100T is already breathing. Four green LEDs in a sinusoidal chasing wave,
RGB following.

> **Speaker note.** Do not explain it yet. Let it run while you say your name.
> One line only: *"That board is running a functional program. No Verilog, no VHDL, no
> hardware-specific syntax in the source. I'll come back to it at the end."*
> Then switch to slides. Total: twenty seconds. Resist elaborating: the value is
> the unanswered question you leave hanging for the next forty minutes.

---

## Slide: Title

**The Clef Programming Language: A Ship of Theseus Story**
Houston Haynes · Braidpoint · Carolina Code Conference 2026

> **Speaker note.** "Last year I stood here and showed you Firefly, an F# compiler
> going native to CPU, GPU and beyond. This year almost none of that code still exists."
> Pause. "And it's the same project. That's the talk."

---

## Slide: The paradox, stated plainly

> A ship's planks are replaced one at a time until none of the original remain.
> Is it the same ship?

The expected answers:

- **Identity is in the material.** Then no: last year's talk was about something that no
  longer exists.
- **Identity is in the form.** Then yes: the planks were always the negotiable part.

> **Speaker note.** Plant it and **promise not to settle it**. That is the setup for the
> close, and it is deliberately against expectation:
>
> *"You'd expect me to pick one of those. I'm going to argue at the end that it's the
> wrong question, and that if you're standing on the dock arguing about it, you're
> looking at the wrong thing entirely. Hold that."*
>
> Do not explain further. The refusal has to arrive in the close, not here.

---

## Slide: Last year's ship

What I showed in August 2025:

- **F#** as the surface language
- **F# Compiler Services** as the front end
- **F\*** for proof obligations, discharged by Z3
- **MLIR → LLVM** as the lowering path
- A 5.5 KB native `hello world` against .NET AOT's 3.5 MB
- The promise of *"and beyond"*: GPU, and dataflow architectures past von Neumann

> **Speaker note.** Move fast. The room that was here last year remembers. The room that
> wasn't only needs the shape. Do **not** re-run the hello-world size comparison: it
> was last year's punchline and repeating it spends three minutes buying nothing.
>
> Compress harder now that WrenHello lands two slides later: the 2025 stack is about to be on screen, alive, so this slide only needs the list. Thirty seconds of the savings fund the demo.

---

## Slide: What the thesis actually was

Strip the technology names off and the 2025 thesis reads:

> A language in the ML tradition should be able to describe work **without** describing
> where that work runs, and a compiler should be able to place it, prove the placement,
> and lower it to whatever the silicon happens to be.

That sentence contains no F#, no F\*, no Firefly. **That is the form.** Everything
else was a plank.

> **Speaker note.** This is the hinge of the talk. Deliver it slowly. Everything
> in Act II is "we replaced a plank". Everything in Act III is "the form held."

---

## Slide: The long shared edge

Last year's framing: a clear break from .NET with a *"long shared edge"* with the .NET
and Fable ecosystems.

A year on, that edge is **longer, and it is a different kind of edge**:

- It is no longer *"F# that compiles elsewhere."* Clef has its own grammar, its own
  semantics, its own type universe.
- The shared edge is **conceptual lineage**: Hindley–Milner inference, algebraic data types, computation expressions, `MailboxProcessor`'s actor shape by way of Erlang.
- And this year it is also an **operational seam**: the next ninety seconds have Fable on one side of it and Clef on the other.
- OCaml is still upstream of all of it. So is Gabriel's LISP, further back.

> **Speaker note.** For the F# people in the room, this is the emotionally loaded slide.
> Be generous and be honest: *"I did not leave because F# was wrong. I left because I
> wanted something F# was never trying to be, and the .NET runtime is load-bearing for
> almost everything F# is good at."* Do not disparage. Several people in that room have
> shipped more F# than you have.

---

### Demo: WrenHello (~0:11, hard cap 90 seconds)

Switch: slides → desktop. One window: a counter, with the web inspector console already docked beneath it.

State the claim before the first click, same rule as Act III:

> One contract file, two compilers. The buttons are F#, compiled by Fable into SolidJS. The counter lives in a native binary compiled by Composer. `src/Shared/Protocol.fs` is compiled by **both**, so the two worlds agree by construction.

The ninety seconds:

1. Click **+5**, **+5**, **+1**. The number moves, and the console shows every round trip: `→ Adjust`, `← CounterChanged`. The sum is computed in the native binary, not in the page.
2. The weld, and what the size means: *"There is no web server here and no files on disk. The UI is welded into the binary's `.rodata`, and the whole application is a 77-kilobyte executable on the system WebView. That is not compression: the binary carries the compute graph this program reaches. What you never call never ships."*
3. The plant, one sentence, then switch back to slides: *"File that contract away: one file, owned by neither side, compiled by both. It comes back near the end with a hardware boundary in the middle."*

> **Speaker note.** This is an exhibit you point at, not a demo you explore. If it cannot be done in ninety rehearsed seconds, it is the fallback still (runbook part 7). Last year's overrun came from a web demo eating the middle of the talk, and this is the same genus of demo: the cap is the discipline that makes it safe here.
>
> For the F# room, this is the warmest evidence in the act: *"Fable is not a museum piece in this story. It is load-bearing, this year, in this app."* The demo does what the slide above it says: the edge is lineage, and it is also a seam that holds weight.
>
> **Claim discipline** (ledger rows added): the splash chip names the bridge as designed, Signals → BAREWire → WebSocket. What runs today is the WebView script-message channel carrying the same shared types. Do not say BAREWire is running here. If it comes up: *"The chip states the target architecture. Today the transport is the WebView's script channel, and the swap to BAREWire frames touches neither the contract nor the UI."* BAREWire's demonstrated home in this talk is HelloArty.
>
> **Scope guard**: this demo claims the *edge*. HelloWayland claims *no host language*. Do not let them blur: WrenHello deliberately keeps another ecosystem on the far side of the seam, which is what a bridge is for. Act III's "whole program, in one language" slide carries the counterpart claim.
>
> The size sentence is a plant: Act II's BCL slide names the mechanism (reachability over the PSG against the belt-and-suspenders library model) and calls this number back. Keep it to the one sentence here.
>
> Optional clause, only if the room is systems-flavored: the GTK and WebKit bindings in the backend are `FidelityExtern` declarations with callbacks resolved by symbol name, the same pattern as HelloWayland's Wayland listeners, and the class of binding Farscape exists to generate. One clause, not a slide.
>
> The switch to the desktop is the same motion as the HelloWayland switch at 0:34. Performing it here, cold, is the rehearsal, exactly as the cold open rehearses the board switch.

---

## Slide: What changed my mind about the surface

The thing that forced the language question was **units**, not aesthetics. And the units thread has a provenance: **dimensional types were Don Syme's suggestion.**

- The work is **Andrew Kennedy's**: dimension folded into type inference itself, checked and inferred like any other type. F# ships it as units of measure.
- Years before that, Syme's call-out of **Wadler's "Theorems for Free!"** is what started this whole effort. Wadler showed that a type, on its own, yields theorems about the code it governs: proofs nobody sat down to write.

What the thread ran into:

- In F#, units are a **design-time constraint**: the effects are preserved (the arithmetic that compiles is the checked arithmetic) but the structure is erased at the IL boundary, because the CLR has no representation for it. Zero cost, and a genuine strength.
- On a microcontroller through the .NET runtime, they become state machines inside allocated runtime units: real cost, at exactly the tier that cannot afford it.
- What I needed was for the **structure** to survive into the lowering, not just the effects, so the compiler can still reason about dimension when it is choosing a bit width for an FPGA.

That is a type-universe problem rather than a library problem.

And the position, once taken, was confirmed from two directions that had never met:

- **The theory.** Dimensional types as a **distinct** system is Kennedy's position, not just his implementation. In recent correspondence Don Syme affirmed it for HM-class languages: dimensions stay their own system rather than a corner of dependent types, because automatic generalisation is the thing you cannot afford to lose.
- **The engineering record, found separately.** Ada's derived types and VHDL's physical types have carried dimension and range through compilation and synthesis for forty years, in flight software, engine controllers and silicon: the rooms where software is certified rather than merely shipped. There the information does double duty: correctness checking and synthesis guidance. That is exactly the double duty DTS asks of it.

The engineering confirmation carried as much weight as the theory.

And Clef steps directly into that frame rather than extending toward it: the **native type universe is Kennedy-based and makes no exceptions for it**. The design effort went into preserving what makes the frame work, inference and the decidable framing.

> **Speaker note.** The provenance is the strongest shared-edge evidence in the act: the person most identified with F# supplied both seeds, the proof idea and the type idea. Spoken plainly: *"Dimensional types were Don Syme's suggestion — Andrew Kennedy's work, the same work F# ships as units of measure. And it wasn't the first of his pointers to land. His call-out of Wadler's 'Theorems for Free' years earlier is what started all of this for me: the idea that a type can hand you a proof you never had to write. So the departure didn't begin as a rejection of F#. It began as two of Don Syme's suggestions, taken seriously. Where I took them is mine to answer for, not his."* The last clause is load-bearing: pointers are not endorsement, and the room must not leave thinking you claimed one.
>
> The two pointers meet in the DTS+DMM whitepaper: a dimension variable is a type variable the program cannot inspect, so dimensional consistency arrives as one of Wadler's free theorems. One sentence of that on stage at most; the paper carries the rest.
>
> This is the cleanest bridge into Act II because it is concrete, it is a real limitation rather than a slight, and it leads directly to the Native Type Universe. It also plants dimensional types, which Act III's fixed-point renderer pays off: no floats anywhere in that image.
>
> The triangulation beat, spoken (~30 seconds, and it comes out of this slide's existing dwell, not new time): *"When I concluded dimension had to be its own system rather than a corner of dependent types, confirmation came from two directions that had never met. Don Syme affirmed Kennedy's position to me directly: for an HM-class language, keep dimensional types distinct, because automatic generalisation is what you can't afford to lose. And when I went looking for precedent in engineering practice, it was already there: Ada and VHDL have carried dimension and range through to synthesis for decades, in flight software and engine controllers, doing double duty as correctness check and synthesis guidance. The theory and the engineering record agree, and they were never talking to each other. The engineering half weighed as much with me as the theory."*
>
> **The quiet hook, and keep it quiet**: Ada and VHDL are the dog whistle for the high-reliability crowd. People who write for airframes and engine controllers hear their own lineage named without being pitched at. Do **not** say DO-178C or ISO 26262 out loud here: naming the standard is pitching, naming the ancestry is kinship. If they come to you afterward, the certification vocabulary lives in Q&A prep, hedges attached.
>
> The identity sentence, if the type-theory people want one: *"This is not HM with units bolted on. F# had to grant exceptions around Kennedy's system: null arriving from C#, `obj` and boxing, casts that assert rather than know. And what the exceptions didn't take, the IL boundary did: the effects of the check survive, the structure is erased, because the CLR has no place to put it. Clef removes the exceptions and moves the erasure horizon: the structure survives until it has finished informing the lowering, then erases as zero-cost."* Act II's "wood is different" slide is this sentence cashed out, one absence at a time.
>
> The erasure-horizon symmetry is the fair-to-F# version and worth having ready: Clef erases dimension too, eventually, as a zero-cost abstraction. The difference is the horizon: after the structure has informed widths, representations and obligations, not before. Erasure at the IL boundary was the right call for the CLR. The CLR is why the horizon sits where it sits.
>
> Status discipline rides along unchanged: the no-exceptions half is structural fact about the language. Kennedy-based as enforcement depth is the units-of-measure hedge in the ledger, and the close's roadmap names it as the acid test.
>
> **Discipline on the correspondence**: paraphrase only. It is private correspondence, so no verbatim words on a slide or spoken as a quotation without his explicit OK, and the standing rule on this slide extends to it: pointers are not endorsement. The position you attribute is Kennedy's, affirmed by Syme for HM-class languages. Nothing more.
>
> The public artifact carrying the Ada/VHDL argument is the "Doubling Down on DMM and DTS" post on clef-lang.com. Point the room there rather than expanding on stage.
>
> The triangulation is also the ground under plank 4's correction beat ("I told you this needed dependent types. You don't."). When that lands in Act II, it is this slide being cashed in.

---

## Slide: The thread ends in memory

Dimension sits at the head of a chain, and each link consumes the one before it:

| link | determines |
| --- | --- |
| dimension | the range a value can take |
| range | numeric representation |
| representation | word width, memory footprint |
| footprint, plus escape | allocation strategy |

Follow it to the end and the units thread is a **memory management** thread. That direction is why the whitepaper reads the way it does: *Dimensional Type Systems and Deterministic Memory Management*, one paper, in that order. Cut the chain anywhere and information stops flowing across the cut.

**Memory safety was job one.** The framework is arranged so that safety arrives as a foregone conclusion of the chain, not as a separate discipline.

> **Speaker note.** One ramp word before the table: *escape* is whether a value outlives the function that created it. That classification is what turns a footprint into an allocation decision.
>
> The spoken line, and it is the honest history: *"Kennedy's types are about physical meaning. But look at what dimension buys the compiler. Dimension bounds range. Range selects representation. Representation fixes width and footprint. Footprint plus escape decides allocation. Dimensional types led me to deterministic memory management: that is the direction this framework was designed in, and it is why memory safety was job one, arranged from the start to be a foregone conclusion."*
>
> The claims-ledger hedge rides along: the chain as stated is the design and the motivation. What runs today is the deterministic tail — both demos execute with no GC, no managed heap, no runtime — and the close's roadmap names units-through-the-lowering as the acid test still ahead. If asked how much of the dimensional head runs, answer plainly.
>
> Act III picks the thread back up: lifetime, sharing and escape appear on the graph slide as properties that span functions, which is this same chain read as analysis.
