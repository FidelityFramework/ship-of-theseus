# Claims ledger

Every load-bearing claim in the talk, graded. **Green** = say it plainly. **Amber** =
say it with the stated hedge. **Red** = do not say it.

The rule behind the grading: a claim is only worth making if you would still be
comfortable with it after the most informed person in the room responded.

---

## Green — say plainly

| claim | why it holds |
| --- | --- |
| "One function definition, compiled into a CPU binary and a GPU code object, with nothing in its source saying which." | Demonstrable on stage. `Gpu/Kernel.clef` is 12 lines and just calls `Trace.pixel`. |
| "The two binaries differ by one file in a source list." | Literally true — the fidprojs. Show them. |
| "There is no host language. No interpreter, no CLR, no managed heap, no GC." | True of both demos. The Wayland client, swapchain and renderer are all Clef. |
| "The CPU and GPU images are measurably identical; the difference is frame rate." | Measured: 1.36×/2.00× vs 1.36×/1.99×, specular 12 vs 13 of 255. |
| "The shadow march budget is 16 steps on both substrates, derived from a convergence measurement." | Measured against a 64-step reference: <1/255 at 12 steps, exact by 24. |
| "HelloArty compiles from idiomatic Clef with no hardware-specific syntax until the backend." | HelloArty README; the compiler infers widths and machine classification. |
| "Naming the true structure made the code both more correct and cheaper." | Five measured instances, documented. |
| "Rust's borrow checker proves memory properties, not progress." | Uncontested; Rust says so itself. |

---

## Amber — say it, with the hedge attached

| claim | required hedge |
| --- | --- |
| "I don't know of another ML-family language that does this without a runtime." | **Never** upgrade to "there is no other." Futhark is the nearest neighbour. |
| "One language, CPU + GPU + FPGA, no directives." | Caveat the Flang/OpenMP/HLS work — that span exists. Your differentiator is *no directives*, not the span. |
| "Mojo makes you hand-write the differentiation." | Date it: "as of my reading of their work this month." They ship fast. |
| "Deadlock freedom as a discharged obligation." | State clearly that the interval/bound tier runs and the wait-for tier is designed and being built. |
| "Units of measure survive into the lowering." | This is the design and the motivation. Be honest about how much is running today. |
| "Negative cost of abstraction." | Always attach the mechanism, or it is a slogan: these were negative-cost *because the abstraction was the true structure*. |
| "MAX is actor-shaped." | Lead with "without knowing the code." It is a reading, not a claim about their implementation. |

---

## Red — do not say

| do not say | why |
| --- | --- |
| "No other framework puts the same code on CPU and GPU using MLIR." | False. Mojo and Flang+OpenMP both do. The MLIR qualifier makes it worse, not better. |
| "Unlike Rust, we use MLIR." | Category error. `rustc` is LLVM-direct and never claimed MLIR. |
| "We're the first to do X." | Any "first" invites a citation you have not checked. Use "I don't know of another." |
| "Mojo is closed source." | Was true in 2023, is expiring — compiler targeted open at 1.0. And it is not load-bearing for any argument you make. |
| "Python can't do GPU." | Numba, CuPy, JAX, Triton. The real point is that they *leave the language*. |
| "Our abstractions are free." | Overreach. They were free *here*, for a stated reason. |
| "Mojo's def/fn split shows they don't understand functional programming." | You are multi-paradigm. The critique is bifurcation, not purity. Stay on the axis you can hold. |
| Any performance comparison against hand-tuned CUDA/HIP. | Not measured. Say so if asked. |

---

## The positioning statement, settled

Not functional-purity. Not lineage. **Placement.**

> Clef is a multi-paradigm systems language with ML-family syntax, built around one
> question: **where does work run, and can the compiler prove that placement is safe?**
> Actors answer it across cores. HelloWayland answers it across silicon. HelloArty
> answers it across hardware classes. BAREWire is the contract that survives the move.

Why this framing and not the other candidates:

- It is **multi-paradigm by construction** — nothing in it privileges purity, which
  matters because the code that crosses to the GPU is imperative.
- It is **concurrency-centred by construction** — which is the actual thesis, and it
  makes both demos evidence for the flagship claim instead of side quests.
- It **survives the strongest counter**, because the counter ("Kokkos does that") is
  about kernels, and this is about programs.

---

## Two sentences to have memorized

For the claim:

> *"This is one function definition. It's compiled into a CPU binary and into a gfx1151
> code object, and it carries no annotation saying which — the build decides. As of my
> reading of the field this month, I don't know of another ML-family language that does
> that with no runtime underneath it."*

For the close:

> *"I replaced every plank in this ship over one year. It's still the same ship, because
> the ship was never the planks — and the renderer that proves it learned exactly the
> same lesson about a curve."*
