# Claims ledger

Every load-bearing claim in the talk, graded. **Green** = say it plainly. **Amber** =
say it with the stated hedge. **Red** = do not say it.

The rule behind the grading: a claim is only worth making if you would still be
comfortable with it after the most informed person in the room responded.

---

## Green: say plainly

| claim | why it holds |
| --- | --- |
| "One function definition, compiled into a CPU binary and a GPU code object, with nothing in its source saying which." | Demonstrable on stage. `Gpu/Kernel.clef` is 12 lines and just calls `Trace.pixel`. |
| "The two binaries differ by one file in a source list." | Literally true: the fidprojs. Show them. |
| "There is no host language. No interpreter, no CLR, no managed heap, no GC." | True of both demos. The Wayland client, swapchain and renderer are all Clef. |
| "The CPU and GPU images are measurably identical; the difference is frame rate." | Measured: 1.36×/2.00× vs 1.36×/1.99×, specular 12 vs 13 of 255. |
| "The shadow march budget is 16 steps on both substrates, derived from a convergence measurement." | Measured against a 64-step reference: <1/255 at 12 steps, exact by 24. |
| "HelloArty compiles from idiomatic Clef with no hardware-specific syntax until the backend." | HelloArty README; the compiler infers widths and machine classification. |
| "Naming the true structure made the code both more correct and cheaper." | Five measured instances, documented. |
| "Rust's borrow checker proves memory properties, not progress." | Uncontested; Rust says so itself. |
| "One contract file, two compilers: `Shared/Protocol.fs` is compiled by Fable for the UI and by Composer for the native binary." | Literally true, and the point of WrenHello. Show the file if asked. |
| "The counter lives in the native binary. Every click round-trips the bridge, and the console shows it." | Demonstrable on stage: `→ Adjust` / `← CounterChanged` in the inspector log. |
| "The UI is welded into the binary's `.rodata`: no web server, no files on disk. The whole application is a 77 KB executable on the system WebView." | Measured: `targets/WrenHello`, 76,888 bytes, UI embedded by `scripts/weld.js`. Keep the system-WebView clause attached: the browser engine being the OS's is the architecture's point, not a caveat. |
| "What the program never calls never ships: the compiled graph is what the program reaches." | WrenHello at 77 KB with the UI welded in, and last year's 5.5 KB hello world, are the same measured fact at two scales. |
| "Ada and VHDL have carried dimension and range through compilation and synthesis for decades, as correctness check and synthesis guidance." | Public record: Ada derived types, VHDL physical types. The argument is published in "Doubling Down on DMM and DTS" on clef-lang.com, so the room can be pointed at it. |

---

## Amber: say it, with the hedge attached

| claim | required hedge |
| --- | --- |
| "I don't know of another ML-family language that does this without a runtime." | **Never** upgrade to "there is no other." Futhark is the nearest neighbour. |
| "One language, CPU + GPU + FPGA, no directives." | Caveat the Flang/OpenMP/HLS work: that span exists. Your differentiator is *no directives*, not the span. |
| "Mojo makes you hand-write the differentiation." | Date it: "as of my reading of their work this month." They ship fast. |
| "Deadlock freedom as a discharged obligation." | State clearly that the interval/bound tier runs and the wait-for tier is designed and being built. |
| "Units of measure survive into the lowering." | This is the design and the motivation. Be honest about how much is running today. Precise form: in F# the *effects* are preserved and the *structure* is erased at the IL boundary (a CLR constraint, not a design flaw). In Clef the structure survives until it has informed widths and representations, then erases as zero-cost. The claim is about the erasure horizon, never "F# doesn't check". |
| "Negative cost of abstraction." | Always attach the mechanism, or it is a slogan: these were negative-cost *because the abstraction was the true structure*. |
| "MAX is actor-shaped." | Lead with "without knowing the code." It is a reading, not a claim about their implementation. |
| "The bridge is Signals → BAREWire → WebSocket." (WrenHello's splash chip) | The chip states the **designed** architecture. Running today: the WebView script-message channel carrying the same shared types. Sanctioned sentence: *"The chip states the target architecture. Today the transport is the WebView's script channel, and the swap to BAREWire frames touches neither the contract nor the UI."* |
| "Tree-shaking is automatic." | Reachability drives it, and the numbers are real. But the GPU kernel build keeps a hand-maintained tree-shake anchor today (runbook, known drift point). Say "reachability drives it", not "fully automatic everywhere". |
| "Don Syme affirmed keeping dimensional types distinct." | Paraphrase of private correspondence (2026). The position is Kennedy's, affirmed by Syme **for HM-class languages** because generalisation must survive. Never verbatim on a slide or spoken as a quotation without his OK, and never as endorsement of Clef: pointers are not endorsement. |
| "Designed with the certification world's constraints in mind." | The three supports: decidable fragments (the solver always answers), obligations with source positions (traceability), explicit division of authority with qualified tools. Always paired with the boundary: nothing is qualified, and tool qualification is its own discipline. On stage, name domains and ancestry (Ada, VHDL, flight software, engine controllers), never standards. |
| "The type universe is Kennedy-based and makes no exceptions." | Two halves, two statuses. No-exceptions is structural fact: no null, no `obj`, no casts exist in the language (the wood-is-different slide shows the absences). Kennedy-based as enforcement depth is the "units survive the lowering" hedge above. Say the frame plainly, give the status if pushed. |

---

## Red: do not say

| do not say | why |
| --- | --- |
| "No other framework puts the same code on CPU and GPU using MLIR." | False. Mojo and Flang+OpenMP both do. The MLIR qualifier makes it worse, not better. |
| "Unlike Rust, we use MLIR." | Category error. `rustc` is LLVM-direct and never claimed MLIR. |
| "We're the first to do X." | Any "first" invites a citation you have not checked. Use "I don't know of another." |
| "Mojo is closed source." | Was true in 2023, is expiring: compiler targeted open at 1.0. And it is not load-bearing for any argument you make. |
| "Python can't do GPU." | Numba, CuPy, JAX, Triton. The real point is that they *leave the language*. |
| "Our abstractions are free." | Overreach. They were free *here*, for a stated reason. |
| "Mojo's def/fn split shows they don't understand functional programming." | You are multi-paradigm. The critique is bifurcation, not purity. Stay on the axis you can hold. |
| Any performance comparison against hand-tuned CUDA/HIP. | Not measured. Say so if asked. |
| "BAREWire is running in WrenHello" or "the counter talks over a WebSocket." | Neither is true today. The transport is WebKit script messages, and the README says so in plain text: anyone who opens the repo can quote it back. |
| WrenHello's Electron comparison numbers (150–300 MB, cold-start times), spoken as measurements. | Class estimates from the README, not measurements of this app. The measured number you own is 77 KB. |
| The rest of the Syme correspondence: his read on HM and automatic generalisation in the era of AI-generated code, "a swamp for language designers", the implementation-difficulty remarks. | Private, and out of context it reads as Syme disparaging his own language's foundation. It is not load-bearing for any argument in the talk, and quoting it would spend his goodwill to buy nothing. |
| "DO-178C ready", "ISO 26262 ready", "certifiable", or any spoken standard name in Act I. | Nothing is qualified and no certification body has looked at any of this. Naming a standard from the stage is a claim of readiness whether you intend it or not. The ancestry (Ada, VHDL) carries the signal without the exposure. |

---

## The positioning statement, settled

Not functional-purity. Not lineage. **Placement.**

> Clef is a multi-paradigm systems language with ML-family syntax, built around one
> question: **where does work run, and can the compiler prove that placement is safe?**
> Actors answer it across cores. HelloWayland answers it across silicon. HelloArty
> answers it across hardware classes. BAREWire is the contract that survives the move.

Why this framing and not the other candidates:

- It is **multi-paradigm by construction**: nothing in it privileges purity, which
  matters because the code that crosses to the GPU is imperative.
- It is **concurrency-centred by construction**, which is the actual thesis, and it
  makes both demos evidence for the flagship claim instead of side quests.
- It **survives the strongest counter**, because the counter ("Kokkos does that") is
  about kernels, and this is about programs.

---

## Two sentences to have memorized

For the claim:

> *"This is one function definition. It's compiled into a CPU binary and into a gfx1151
> code object, and it carries no annotation saying which: the build decides. As of my
> reading of the field this month, I don't know of another ML-family language that does
> that with no runtime underneath it."*

For the close:

> *"I replaced every plank in this ship over one year. It's still the same ship, because
> the ship was never the planks. And the renderer that proves it learned exactly the
> same lesson about a curve."*
