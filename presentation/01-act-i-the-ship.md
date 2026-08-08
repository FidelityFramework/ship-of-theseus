# Act I — The Ship

**0:03–0:16 (13 min).** Answers: *What was the ship, and what was it for?*

---

## Slide: Cold open (no slide — the board)

The Arty A7-100T is already breathing. Four green LEDs in a sinusoidal chasing wave,
RGB following.

> **Speaker note.** Do not explain it yet. Let it run while you say your name.
> One line only: *"That board is running a functional program. No Verilog, no VHDL, no
> hardware-specific syntax in the source. I'll come back to it at the end."*
> Then switch to slides. Total: twenty seconds. Resist elaborating — the whole value is
> the unanswered question you leave hanging for the next forty minutes.

---

## Slide: Title

**The Clef Programming Language — A Ship of Theseus Story**
Houston Haynes · SpeakEZ Technologies · Carolina Code Conference 2026

> **Speaker note.** "Last year I stood here and showed you Firefly — an F# compiler
> going native to CPU, GPU and beyond. This year almost none of that code still exists."
> Pause. "And it's the same project. That's the talk."

---

## Slide: The paradox, stated plainly

> A ship's planks are replaced one at a time until none of the original remain.
> Is it the same ship?

The expected answers:

- **Identity is in the material.** Then no — last year's talk was about something that no
  longer exists.
- **Identity is in the form.** Then yes — the planks were always the negotiable part.

> **Speaker note.** Plant it and **promise not to settle it**. That is the setup for the
> close, and it is deliberately against expectation:
>
> *"You'd expect me to pick one of those. I'm going to argue at the end that it's the
> wrong question — and that if you're standing on the dock arguing about it, you're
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
- The promise of *"and beyond"* — GPU, and dataflow architectures past von Neumann

> **Speaker note.** Move fast. The room that was here last year remembers; the room that
> wasn't only needs the shape. Do **not** re-run the hello-world size comparison — it
> was last year's punchline and repeating it spends three minutes buying nothing.

---

## Slide: What the thesis actually was

Strip the technology names off and the 2025 thesis reads:

> A language in the ML tradition should be able to describe work **without** describing
> where that work runs — and a compiler should be able to place it, prove the placement,
> and lower it to whatever the silicon happens to be.

That sentence contains no F#, no F\*, no Firefly. **That is the form.** Everything
else was a plank.

> **Speaker note.** This is the hinge of the whole talk. Deliver it slowly. Everything
> in Act II is "we replaced a plank"; everything in Act III is "the form held."

---

## Slide: The long shared edge

Last year's framing: a clear break from .NET with a *"long shared edge"* with the .NET
and Fable ecosystems.

A year on, that edge is **longer, and it is a different kind of edge**:

- It is no longer *"F# that compiles elsewhere."* Clef has its own grammar, its own
  semantics, its own type universe.
- The shared edge is now **conceptual lineage**, not shared code: Hindley–Milner
  inference, algebraic data types, computation expressions, `MailboxProcessor`'s actor
  shape by way of Erlang.
- OCaml is still upstream of all of it. So is Gabriel's LISP, further back.

> **Speaker note.** For the F# people in the room, this is the emotionally loaded slide.
> Be generous and be honest: *"I did not leave because F# was wrong. I left because I
> wanted something F# was never trying to be, and the .NET runtime is load-bearing for
> almost everything F# is good at."* Do not disparage. Several people in that room have
> shipped more F# than you have.

---

## Slide: What changed my mind about the surface

The thing that forced the language question was not aesthetics. It was **units**.

- In F#, units of measure are compiled away — zero cost, and a genuine strength.
- On a microcontroller through the .NET runtime, they become state machines inside
  allocated runtime units — real cost, at exactly the tier that cannot afford it.
- What I needed was for dimension to survive **into the lowering**, so the compiler can
  still reason about it when it is choosing a bit width for an FPGA.

That is not a library problem. That is a type-universe problem.

> **Speaker note.** This is the cleanest bridge into Act II because it is concrete,
> it is a real limitation rather than a slight, and it leads directly to the Native Type
> Universe. It also plants dimensional types, which Act III's fixed-point renderer pays
> off — no floats anywhere in that image.
