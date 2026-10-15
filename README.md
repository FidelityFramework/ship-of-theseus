# Ship of Theseus: keynote compendium

**The Clef Programming Language: A Ship of Theseus Story**
Carolina Code Conference · Saturday 15 August 2026, 09:00–10:00 EDT · Main Stage · 60 minutes

Follow-up to *"Firefly: an F# compiler goes native to CPU, GPU and beyond"* (CCC, 15 Aug 2025).
This one is a **progress report** that is also a **conceptual reframing**: a year of work
replaced nearly every plank, and the talk is about why the ship is still the same ship.

---

## The ship's anatomy

The metaphor is not a coat of paint over a plank list. It has parts, and each part
answers a different question the audience has.

| part | what it is | what happened |
| --- | --- | --- |
| **Masthead** | what the ship declares itself to be | **rebuilt entirely** (concurrency: thunk, lazy, flat closures, `Incremental<'T>`, cold-by-default) |
| **Above the waterline** | the planks you can see and touch | **same shape, new wood**: no nulls, no OO, no BCL accommodation, better inference, dimensional setup that matters |
| **Below the waterline** | what actually moves the ship | **nothing survived**: PSG and hyperedges, nanopass passes, witness-oriented Huet-style lowering, proofs at both ends, and dialects adopted from CMU (DCont), accelerator work (INet) and CIRCT (SMT) |
| **The rudder** | the handle you grab, and the blade you don't | **handle same** (`MailboxProcessor`'s shape), **blade new** (the braid: DCont + INet) |

The rudder is the best single image in the talk. Users reach for the same tiller they
know from F#. What it is connected to is nothing like F#, and that difference
lets one tiller steer a CPU, a GPU and an FPGA.

---

## The spine, and what the title is NOT about

**The Ship of Theseus here is not really about the paradox.** That is the trap, and
avoiding it takes deliberate effort.

The paradox (*is it still the same ship?*) is the question you ask **standing on the
dock, about a boat that has not left dry dock.** It is philosophy about an object at rest.
Meanwhile the actual ship of Theseus was preserved *because it kept being sailed*. Planks
got replaced for one reason: so the voyage could continue.

So the argument is:

> **If you are arguing about whether it is the same ship, you are missing the larger
> opportunity.** The planks were replaced so she could sail. The interesting question is
> not what she is: it is *where she is going*.

That is why **ThreeBody** is the close, not an appendix. It is the voyage the rebuild was
for: joint constraint resolution, b-posit/quire precision, workloads fanned across CPU,
GPU, NPU and FPGA, BAREWire over eBPF.

**How to use the paradox anyway.** Plant it in Act I, because the title promises it and the
room expects it. Then in the close, **decline to answer it**: that refusal *is* the
answer, and it turns a retrospective into a launch.

### The engineering lesson that rhymes

The renderer taught the same thing about *rebuilding well*: the swoop's beading was not
fixed by **more planks** (denser and denser chains of spheres) but by **naming the form**
the model had always been describing, the swept-sphere envelope. Three times fewer
primitives, defect gone at the root. See `HelloWayland/docs/form-and-integrity.md`.

That is evidence the year was well spent, not a claim about identity. Keep it in the close
as the *quality* argument, one slide before you point at the horizon.

---

## The three folders

| folder | audience | register |
| --- | --- | --- |
| `presentation/` | the room | Public. Slide content and speaker notes, act by act. |
| `scaffold/` | you, preparing | Working. What to build, capture, rehearse and cut. |
| `background/` | you, only | Candid. What is true, what is aspirational, what will get challenged, and what not to say. |

**`presentation/`**: the slides themselves.
- `00-running-order.md`: timing budget, act boundaries, demo switch points
- `01-act-i-the-ship.md`: cold-open FPGA teaser; last year's ship; the thesis
- `02-act-ii-the-planks.md`: what was replaced, and why each replacement was forced
- `03-act-iii-the-voyage.md`: HelloWayland (CPU + GPU), HelloArty (FPGA)
- `04-close.md`: the paradox resolved

**`scaffold/`**: materials in and around the slides.
- `demo-runbook.md`: exact commands, the toolchain pin, fallbacks, machine setup
- `slide-materials.md`: per-slide: code to show, diagrams to draw, captures to pre-render
- `timing-and-contingency.md`: the 60-minute budget and the pre-agreed cut lines
- `qa-preparation.md`: anticipated questions with answers already worked out
- [qa-proofs-geometry-and-engineering.md](scaffold/qa-proofs-geometry-and-engineering.md): October follow-up on Urschel, Karwowski et al., training, compilation, security and safety, with software-engineering and PLT answers

**`visuals/`**: the ship diagram and its slide sequence.
- `README.md`: why the ship is generated **once** and every label is deck text
- `ship-base-prompt.md`: the generation prompt, variants, negative prompt
- `label-sequence.md`: six frames of label cross-fades over one unchanging drawing

**`background/`**: the between-you-and-me layer.
- `competitive-landscape.md`: Mojo, Rust, Python, Flang; sourced, dated, with the counters
- `claims-ledger.md`: every claim graded: say it / hedge it / do not say it
- `source-map.md`: pointers into blog, docs, spec, whitepapers, repos
- `candid-notes.md`: shipped vs designed, the honest weak points, the operational risks
- `blog-postscripts.md`: paste-ready drafts for the Mojo and Rust posts (not yet applied)

---

## The one rule that governs all of it

Last year's talk ran over and the demos were live. This year two of the three demos are
the *point of the talk*, and one of them depends on a toolchain that has evaporated
three times.

**Everything is pre-built and captured before you leave. Nothing compiles on site.**
See `scaffold/demo-runbook.md`, which is the single most load-bearing document here.
