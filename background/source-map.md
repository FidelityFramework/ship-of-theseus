# Source map

Where every claim in the talk is backed. Paths are local unless marked external.
Verified present 5 August 2026.

---

## Whitepapers — `~/repos/arxiv-papers/`

| file | carries |
| --- | --- |
| `fixed-point-scaffolding.md` | **The theoretical spine.** Gabriel's "Worse is Better", "New Jersey wheels under an MIT frame", C++/MLIR as scaffold, fixed-point combinator preserving dimensional/grade/escape/numeric structure, Ohori + parametricity + adjoint mode logic, compact-closed negative and fractional types. Preprint: arXiv 2606.02854 |
| `program-hypergraph-paper.md` | Multi-way relational structure, geometric algebra, spatial dataflow, physics-aware compilation. The graph the placement and wait-for analyses ride. |
| `decidable-by-construction.md` | Verification tiers |
| `dts-dmm-paper.md` | Dimensional types / DMM — Act I's units thread |
| `negative-fractional-types-in-fidelity.md` | The compact-closed extension |
| `adaptive-domain-models.md`, `forward-mode-training.md`, `fps-extraction.md` | Adjacent |

> The FPS abstract is the single best paragraph you have written for framing this talk.
> It already says C++/MLIR is the scaffold and that Clef "places its emphasis as a
> concurrent programming language with syntax firmly in that tradition." **That is the
> positioning you landed on independently — the paper got there first.**

---

## Blog — `~/repos/clef-lang-site/hugo/content/blog/`

### Directly load-bearing

| post | date | use |
| --- | --- | --- |
| `fearless-concurrency-gets-real.md` | 2026-06-18 | **Flagship.** Liveness vs memory safety, no `unsafe`, deadlock as acyclicity obligation, the MLIR/SMT lowering, Liskov's conjecture close. Act II plank 4, Act III's contract point. |
| `weaving-the-braid.md` | — | Negative cost of abstraction; DCont/INet decomposition. Close. |
| `musing-on-mojo.md` | **2023-07-04** | Needs a postscript — see `candid-notes.md` |
| `rust-revisited.md` | **2021-12-28** | Nearly five years old. Superseded by the fearless-concurrency post. |
| `pondering-python.md` | **2022-09-25** | Reframe needed; ONNX angle is narrow |
| `fpga-and-hardware-inference.md` | — | Width inference — cited by HelloArty's README |
| `cold-half-of-concurrency.md` | 2026-07-14 | **Act II masthead.** `draft: true` — check before citing publicly. Carries: the spreadsheet on-ramp; Acar/Blelloch/Harper POPL 2002 (SML) → Jane Street Incremental (OCaml) → FSharp.Data.Adaptive → intrinsic `Incremental<'T>`; the observe/stabilize/cutoff vocabulary; the **projection** of an actor system onto the demand-and-validity axis; Demand/Cutoff/Order as the three things mailboxes have no seat for; Prospero, Ariel, `Dormant`. |
| `fidelityrx-native-reactivity.md` | — | The **hot** half. `Observable`, push. Needed to make "cold" meaningful by contrast. |
| `surfacing-the-scheduler.md` | — | The substrate-neutral scheduler contract that admits stabilization as a conforming implementation |
| `ode-to-erlang.md` | — | Where the concurrency model holds `Incremental<'T>` as intrinsic |
| `dotnet-to-fidelity-concurrency.md` | — | Credits the cold-side design sources in the async lineage |
| `unified-actor-architecture.md` | — | Olivier as central semantics |
| `hardware-lessons-from-lisp.md` | — | Useful for the Gabriel/LISP thread |

### Context

`a-triangle-without-mystery.md`, `a-lesson-in-memory-safety.md`,
`danger-close-why-types-matter.md`, `the-return-of-the-compiler.md`,
`seeing-beyond-assemblies.md`, `runtime-revolution-fidelity.md`,
`getting-the-signal-with-barewire.md`, `abstract-machine-model-paradox.md`

---

## Design docs — `~/repos/clef-lang-site/hugo/content/docs/design/`

**Normative spec chapters behind Act III's HelloArty section** —
`~/repos/clef-lang-spec/spec/`:

| chapter | carries |
| --- | --- |
| `width-inference.md` | integer widths from analyzed value range; target lowering |
| `numeric-selection.md` | the real-valued sibling — posit / IEEE-754 / fixed-point chosen from range. Tiered authority (Intrinsic / Library-assisted / Direct), `Fidelity.Physics`, sealing, the quire pass. Explicit developer selection is **sovereign** over inference. |
| `platform-bindings.md`, `platform-predicates.md` | how a target's platform definition enters |
| `native-type-universe.md`, `type-representation-architecture.md` | the NTU itself |
| `incremental-computation.md`, `scheduler-contract.md` | the cold half and its dispatch |

Two lines from `numeric-selection.md` worth quoting nearly verbatim on stage:

> *"The dimensional **range**, not the dimension, is the input to selection."*
> *"Preservation of representation is a **design-time guarantee, not a runtime
> mechanism**."*

Lineage the chapter itself credits: range-as-refinement from **F\***; units of measure
(Kennedy), quotations (Syme's `Expr<_>`, interval-evaluated symbolically) and active
patterns from **F#**; posits from **Gustafson** and the 2022 Posit Standard, with the
b-posit variant (Jonnalagadda, Thotli & Gustafson, arXiv:2603.01615).

```text
categorical-foundations/   concurrency/   constrained-machine-learning/
interop/   javascript-targeting/   language/   memory/
structure-and-performance/   types/
```

Referenced from the concurrency post, so likely to be followed by anyone who reads it:

- `concurrency/dcont-inet-duality/` — the decomposition
- `concurrency/delimited-continuations/` — how computation expressions desugar
- `concurrency/deadlock-freedom-as-an-obligation/` — the rank-function discharge
- `language/managed-mutability/` — escape classification
- `memory/arena-hoisting/` — accept-to-optimize
- `structure-and-performance/coupling-and-cohesion/` — the Program Hypergraph
- `internals/verification/memory-coeffect-algebra/` — arena hoisting across the hierarchy

---

## Demo repos

### `~/repos/HelloWayland`

| doc | carries |
| --- | --- |
| `docs/form-and-integrity.md` | **The close.** Beading as a representation defect; the round cone; form over material. |
| `docs/a-sphere-has-no-orientation.md` | Ellipsoid frames; the bulb as measurement control; the harness that was wrong first. |
| `docs/shadow-and-substrate.md` | **The substrate-divergence story.** Fused occluders, convergence-derived budget, the upload-watermark bug, specular extinction. |
| `docs/animated_logo_3d.md` | Build recipe + toolchain pin |
| `docs/pythonic-sidebar/from-impostors-to-envelopes.md` | The GA companion piece |

Key source for slides: `src/Gpu/Kernel.clef` (12 lines), `src/Common/Trace.clef`
(the imperative loop), `src/Common/Fixed.clef` (`smin`), both `.fidproj` files.

### `~/repos/HelloArty`

`README.md` — the architecture and the width-inference claim.
**`docs/AutomaticPipelineInference.md`** — the timing story, and the best single
document behind Act III's FPGA half. Carries: the measured WNS = −2.635 ns at 100 MHz;
width inference correct at 31/20/11/13 bits with depth as the real problem; the
can-know / cannot-know split; the 60/40 logic-vs-routing argument for refusing to
estimate delay; the Clash precedent; and the `warn` / `error` / `strict` policy table
with `strict`'s margin as a platform property. `docs/MealyMachineModel.md`,
`docs/example_artifacts`.
`src/Shared/Contract.clef` — the BAREWire contract owned by neither program. **This is
the slide that ties both demos together.**

### Other

**`~/repos/clef/docs/fidelity/Baker_Saturation_Architecture.md`** — the source for Act II
plank 2. Three-layer combinator model (primitives → patterns → recipes), the two-level
fold duality, the parallel saturation model with its three enabling properties (disjoint
sites, additive results, commutative merge), MailboxProcessor fold-in, and zipper-based
discovery — which is where the Huet lineage actually shows up. Code: `src/Compiler/Baker/`
(`ShadowAST.fs`, `Pipeline.fs`, `Ingredients/SaturationCombinators.fs`, `Recipes/`).

`~/repos/Composer` (HEAD + the pin), `~/repos/clef`, `~/repos/clef-grammar`,
`~/repos/clef-lang-spec` (`spec/`, `rationale/`), `~/repos/BAREWire`,
`~/repos/Farscape`, `~/repos/ThreeBody` (`docs/fpga-transport.md`,
`docs/fmm-regime-mapping.md`, `docs/encounter-scheduling.md`), `~/repos/mlir-plugins`.

---

## External, dated 5 August 2026

- Mojo GPU: <https://docs.modular.com/stable/mojo/manual/gpu/intro-tutorial/>
- Mojo DeviceContext: <https://docs.modular.com/mojo/stdlib/gpu/host/device_context/DeviceContext/>
- Mojo SC'25 paper: <https://arxiv.org/pdf/2509.21039>
- Fortran→FPGA via OpenMP/MLIR (SC'25): <https://arxiv.org/abs/2511.08713>
- Polonius Alpha on nightly (4 Aug 2026): <https://blog.rust-lang.org/2026/08/04/enabling-polonius-alpha-on-nightly/>
- Qualcomm closes Modular acquisition: <https://www.unite.ai/qualcomm-closes-all-stock-acquisition-of-compiler-startup-modular/>

---

## Last year's talk

*"Firefly — an F# compiler goes native to CPU, GPU and beyond"*, Carolina Code
Conference, 15 Aug 2025. Transcript in this repo's history / your notes.

Callbacks worth reusing: Bob Moog and the encyclopedia's floating-point section (pays
off the fixed-point choice); the 3.5 MB vs 5.5 KB hello world (**reference, do not
re-run**); "and beyond" (Act II plank 2 discharges it); the F\*/Z3-twice slide (plank 4
supersedes it).
