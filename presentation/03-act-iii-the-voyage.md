# Act III: The Voyage

**0:34–0:50 (16 min).** Answers: *Does it still float, and how far?*

Two demos, one claim. Do not let them look like two features.

---

## Before the demos

### Slide: The claim, before the demos

> The same function, with nothing in its source saying where it runs, compiled into a
> CPU binary and into a GPU code object. Then the same discipline again, one substrate
> further out, into synthesized hardware.

> **Speaker note.** Say it before you show it. An audience that knows what to look for
> sees it. An audience watching a spinning logo sees a spinning logo.

---

## Demo 1: HelloWayland (0:34–0:44)

### Slide: What is on screen

Two windows, side by side. Identical image. Different plates.

- Left: `Clef CPU` (Driver: libc, x86-64)
- Right: `Clef GPU` (Driver: ROCm, gfx1151)

> **Speaker note.** Let it run silently for five seconds before you say anything. The
> logo tracks, the dots eclipse. Then: *"Those are two processes. One is walking every
> pixel on a single CPU core. The other is dispatching one GPU thread per pixel. The
> renderer is one file."*

---

### Slide: The one file

```fsharp
// src/Gpu/Kernel.clef — the entire device entry point
let kernel (i: int) (data: int array) (n: int) : int =
    Trace.pixel i data n
```

The CPU build walks `Trace.pixel` in a loop. The GPU build dispatches it per thread.
`Trace.pixel` contains no thread index, no memory-space qualifier, no launch primitive,
no device intrinsic.

**The two binaries differ by one line in a source list.**

> **Speaker note.** This is the money slide of the talk. Show the two `.fidproj`
> files if the room is technical enough to want it. The contrast to name (*without
> naming vendors unkindly*) is that everywhere else, the programmer writes the
> placement: a kernel decorator, a device context, a `#pragma omp target`, a
> `parallel_for` lambda. Here the build decides.

---

### Slide: And it is not pretty functional code

```fsharp
while ai < nAnchor do
    let rc = sb + ai * 12
    let vx = px - Array.get data (rc + 3)
    ...
    if dv < bBest then
        bBest <- dv
        aw <- ai
    else ()
    ai <- ai + 1
```

Mutable accumulators. `while` loops. Raw array indexing. Fixed-point integers: **no
floats and no libm anywhere in that image.**

> **Speaker note.** Deliver this as the anti-purity slide: *"A purist language could not
> have produced that picture. You cannot write a competitive raymarcher with no mutation
> and expect it to lower to a good kernel. Clef is multi-paradigm because the problem
> demanded it, and that imperative loop is exactly what crossed to the GPU unchanged."*

---

### Slide: The eclipse (pre-cut: funds WrenHello. The eclipse still happens on screen, unnarrated)

The two dots darken as the swoop passes between them and the light.

| pivot | upper dot | lower dot |
| --- | --- | --- |
| −30° … −10° | 0% | 0% |
| +10° | 11% | 30% |
| +30° | **50%** | **81%** |

Shadow rays marched against the same signed distance field, over a **light-space**
candidate list built by the same observe-once rule as the screen tiles.

> **Speaker note.** Aerospace and games people will both catch this. Two details worth
> ten seconds each: the shadow attenuates the *directional* terms only, so an occluded
> specular highlight goes to **zero** rather than dimming: a mirror of a hidden source
> shows nothing. And the march budget is **16 steps on both substrates**, derived from a
> convergence measurement, not chosen.

---

### Slide: Same picture, different clock

| | CPU | GPU |
| --- | --- | --- |
| upper dot eclipse | 1.36× | 1.36× |
| lower dot eclipse | 2.00× | 1.99× |
| eclipsed specular | 12/255 | 13/255 |
| **frame rate** | **~5 fps** (one core) | **~179 fps** (vsync-locked) |

The capability difference shows up in the **clock**, not the image.

> **Speaker note.** This is the honest version of the CPU-vs-GPU story and it is more
> persuasive than a speedup number, because the images are measurably identical. The CPU
> is deliberately restricted to one core, same discipline as the shared step budget.

---

## Demo 2: HelloArty (0:44–0:50)

### Slide: One substrate further

Switch back to the board. It has been breathing this whole time.

- Digilent Arty A7-100T
- Four green LEDs, sinusoidal chasing wave; RGB following a selected colour
- Switches choose colour and master power. Buttons latch the cadence

> **Speaker note.** Now answer the question you opened with. *"No Verilog. No VHDL. No
> hardware-specific syntax in the source until the backend. The compiler infers the bit
> widths and the machine classification from the Clef source."*

---

### Slide: The Mealy machine is ordinary Clef

```text
src/
├── Shared/Contract.clef      # [<BAREWireSchema>] ArtyReport — owned by neither side
├── FPGA/Behavior.clef        # smoothstep brightness, phase offsets
├── FPGA/Program.clef         # [<HardwareModule>] Mealy machine
└── Monitor/                  # CPU console monitor
```

`step` reads like an ML function and produces area-efficient CIRCT output.

> **Speaker note.** The structural point, and it is the one that ties both demos
> together: **`Shared/Contract.clef` is owned by neither program.** An actor on a CPU
> and logic on an FPGA agree by construction, through BAREWire, because both compiled
> against the same contract. That is Liskov's conjecture (*"maybe we need languages
> that are a little bit more complete now so that we can write the whole thing in the
> language"*) with a hardware boundary in the middle instead of a process boundary.
>
> Call the Act I plant back by name: *"You clicked this discipline at minute eleven: one contract file, owned by neither side, compiled by both. Same move here, and the boundary in the middle is now a clock domain instead of a WebView."*

---

### Slide: You still have to know your domain

Say this out loud while `Behavior.clef` is on screen, because the previous three slides
have been making the compiler sound clever.

The compiler infers the widths. **It does not infer that you wanted a Mealy machine.** It
will not tell you what a clock domain is, or what a smoothstep does to a brightness curve
at this scale, or why the phase offsets are where they are. That knowledge is yours and it
stays yours.

> Every domain carries its own frame and its own irreducible burden. What a language can
> offer is not to remove that burden (nothing removes it) but to avoid **adding a second
> one on top of it**: a different syntax, a different mental model, a different toolchain,
> once per domain.

One consistent ML-family syntax spanning a CPU renderer, a GPU kernel and a Mealy machine
is, plausibly, **as light as the varying burdens of domain specificity can be**.

> **Speaker note.** This is a lower-bound claim, not a marketing one, and an experienced
> room will notice the difference. Deliver it as the honest counterweight to Act III's
> other slides:
>
> *"I want to be careful not to oversell this. Nothing here makes hardware design easy.
> You still need to know what you're building. What I'm claiming is narrower: that you
> shouldn't also have to learn a second language and a second toolchain to express it."*
>
> It pairs with the sovereignty rule from numeric selection: a developer who names a
> precision and a range gets exactly that. The compiler assists. It does not pretend to
> know your domain.

---

### Slide: The width comes from the range, not the type name

The compiler infers bit widths from the Clef source, so an `int` that provably ranges
0–255 does not synthesize 32 flip-flops.

The sharp part is *what* the inference reads:

> **The dimensional range is the input, not the dimension.** Knowing a value carries
> *metres* does not distinguish nanometres from astronomical units. Dimension establishes
> the **kind**. The concrete range establishes the **representation**.

> **Speaker note.** Bring Act I's units thread home: *"This is why the type universe had
> to change. A syntactic `int` can't tell you a width. A native type carrying range and
> dimension can."* Plank 1's forcing function, discharged on stage.
>
> One clause of kinship for the hardware people, and it closes Act I's Ada/VHDL beat: *"VHDL has done this with physical types for decades. The new part is that it starts in an ML-family language and reaches every substrate."*

---

### Slide: What the demo actually exposed

Be honest here: it is a better story than "it worked."

The wave chase computes smoothstep brightness through chained DSP operations:

```text
Phase → triangle ramp → p × p → p × p × p → scale → subtract → PWM compare → LED
```

At 100 MHz that critical path takes **12.635 ns**. A timing violation of
**WNS = −2.635 ns**.

And width inference was working *correctly*: registers narrowed to 31/20/11/13 bits. The
problem was not how **wide** the computation was. It was how **deep**.

| dimension | question | status |
| --- | --- | --- |
| **spatial** (width inference) | how many bits does each value need? | solved |
| **temporal** (combinational depth) | how many chained ops sit between register boundaries? | the finding |

> **Speaker note.** Lead with the failure. *"This little LED demo produced a real timing
> violation, and it taught me that width inference is necessary and not sufficient."*
> An audience trusts a talk that shows its own counterexample far more than one that
> doesn't, and the aerospace people especially.

---

### Slide: Know what you know, and refuse to guess the rest

What the compiler can know **with certainty**, because they are structural graph facts:

- combinational operation depth between register boundaries
- the source mapping back to the Clef expression that caused it
- path classification: feedforward (State→Output) vs feedback (State→State)

What it **cannot** know: **the delay in nanoseconds.** Total path delay is roughly 60%
logic and 40% routing, and routing is unknowable before physical placement.

> **So it declines to estimate.** Building a delay model would mean modelling a downstream
> tool's optimization decisions: the same mistake as leaning on `-O3` and calling the
> result your semantics. Guessing wrong here is *qualitatively* wrong rather than
> "slightly off": warning on paths Vivado closes fine, or missing paths it cannot
> close at all.

**The division of authority:**

| | who | when |
| --- | --- | --- |
| structural awareness | **the compiler** | early, at design time |
| timing authority | **the synthesis tool** | late, post-route |
| **the policy connecting them** | **you** | declared |

| policy | compiler | Vivado |
| --- | --- | --- |
| `warn` *(default)* | reports structural depth | reports WNS, writes the bitstream anyway |
| `error` | reports structural depth | WNS < 0 → **blocks the bitstream** |
| `strict` | reports structural depth | WNS < margin → blocks; the margin is a **platform property** |

> **Speaker note.** Two things worth saying, and they are the intellectual centre of the
> FPGA half:
>
> *"Clash takes the same position: the compiler generates clean RTL and the synthesis
> tool does timing. I'm not going to outguess Vivado."*
>
> And the sovereignty line again, now on the temporal axis: *"You place the demand. If you
> declare that this machine must close timing, contravening it is a diagnostic error and
> the bitstream doesn't get written. What's inferred is the structure. What's declared is
> the constraint."*
>
> The `strict` margin being a platform property is the same mechanism as everything else
> in this act: 100 MHz on an Artix-7 dev board is not 300 MHz on a Kintex in production.

---

### Slide: …and this is why the compiler is a graph

Look at what the violation actually was:

```text
Phase → triangle ramp → p × p → p × p × p → scale → subtract → PWM compare
```

**That path spans functions.** It runs through `Behavior.clef`'s helpers and out into
`Program.clef`'s step. No function-local analysis can see it, not because the analysis is
weak, but because the property is not local.

And it is not alone. Every property this compiler cares about crosses a boundary:

| property | spans |
| --- | --- |
| value range → width, and numeric representation | call boundaries |
| combinational depth | call boundaries |
| lifetime, sharing, escape | functions and actors |
| wait-for edges → deadlock freedom | actors |

> That is the justification for a graph-based compiler, and for **nanopass** in
> particular: many small passes, each with a precisely specified input and output
> language, so a check that spans functions can be *stated at the right stage and
> validated over the whole graph*.

> **Speaker note.** This is where Act II pays off. Do not rush it. *"I showed you a
> program graph in the abstract earlier. This is what it's for. The timing problem in a
> blinking-LED demo is a path property that crosses function boundaries, and a compiler
> that reasons one function at a time simply cannot compute it."*
>
> **This is the below-the-waterline claim, and Rust is the only fair comparison.** The
> borrow checker reasons one function at a time and the developer bridges the gap by hand
> with lifetime annotations. Here the analysis spans what the property spans. Make the
> point with the evidence you just showed, never as an assertion: *"here's a property
> that crosses three functions; a local view can't compute it"* beats *"our analysis is
> better"* every time.
>
> **Do not mention F# on this slide.** F# is the above-water comparison (syntax, the
> handle, ergonomics) and it never attempted cross-boundary analysis of this kind.
> Raising it here compares it on ground it never contested, which reads as ungracious to
> people who came partly for F#.

---

### Slide: FPGA is where you can SEE it, not where it is special

The zoomed-out picture, and the reason this demo is not a novelty act.

The mechanism is not FPGA machinery. It is the **platform definition re-constraining
values**, and it runs on every target:

| target | what the platform re-constrains to | visible? |
| --- | --- | --- |
| CPU | ordinary word-sized values | no, it simply works |
| **FPGA** | **a bit width, and therefore area** | **yes, and expensively** |
| NPU (spatial), CGRA | a representation tailored to the fabric | *the direction* |

On a general processor the re-constraining is invisible because there is nothing to see:
inference carries the values coherently and you never think about it. On an FPGA the same
mechanism produces something you can count.

> **Speaker note.** This is the argument that makes HelloArty *pointed* rather than a
> reach flex: *"I didn't build an FPGA feature. I built one mechanism, and the FPGA is
> just where it becomes visible, because on hardware, getting a width wrong costs you
> area and an hour of synthesis."*
>
> Keep the demo deliberately tame. Switches and buttons make an LED chase credible and
> tangible. A flashier design would pull attention onto the hardware and away from the
> claim.

---

### Slide: The same mechanism, one substrate further out

Width inference sizes an **integer** from its range. Its real-valued sibling, **numeric
selection**, chooses whether a real is carried as a **posit**, an **IEEE-754 float**, or
**fixed-point**, from the same analyzed range.

> Both halves of one discipline: **representation follows from analyzed range, never from
> a target type name**, and an unanalyzable range is a reported error, never a silent
> default.

Which matters because the representation set is **per-target**. The range does not change.
The menu does. That makes a tailored, built-for-substrate outcome possible on an
NPU or a CGRA **without burdening the developer**, beyond getting the right
`Fidelity.Platform` quotations in for that target.

> **Speaker note.** Two things to say and then move on, because this is the deepest water
> in the talk:
>
> *"Preservation of the representation is a design-time guarantee, not a runtime
> mechanism. Nothing re-selects while it's running, and if behaviour reaches the edge of
> the envelope, that surfaces as a loud, located condition rather than a silent precision
> collapse."*
>
> And the ownership line: *"A developer who names a precision and a range gets exactly
> that. Explicit selection is sovereign over inference."*
>
> Status clause, in passing: numeric selection is specified. Width inference is what you
> are watching run. Do not let the spec borrow credibility from the bitstream.

---

### Slide: The whole program, in one language

Nothing in either demo has a host language underneath it.

HelloWayland is **all Clef**: Wayland protocol client, GBM swapchain, DMA-BUF export,
SVG rasterization boundary, the model, the renderer, the GPU code object.

> **Speaker note.** The closing distinction of Act III, and the strongest defensible
> claim in the talk: *"Performance-portability frameworks make a **kernel** portable.
> The program around it is still C++ or Python. There is no other language here. No
> interpreter, no CLR, no managed heap, no GC."*
>
> If WrenHello comes up, the distinction is deliberate and worth saying: WrenHello is the bridge posture, another ecosystem kept on the far side of a contract, which is what a bridge is for. HelloWayland is the no-host-language claim. One demo shows the seam, the other shows there does not have to be one.
