# Slide materials

What to gather, draw, or capture for each slide. Organized by act, with a status column
so this doubles as a build list.

Legend: **[have]** exists · **[make]** needs producing · **[find]** exists somewhere, locate it

---

## Act I

| slide | material | status |
| --- | --- | --- |
| Cold open | Arty board on capture feed | **[make]** rehearse feed |
| Title | Title card | **[make]** |
| The paradox | Ship illustration — plain, not clip-art | **[make]** → `visuals/ship-base-prompt.md`. Generate **once**; all labels are deck text |
| Last year's ship | Four-box diagram: F# / FCS / F\* / MLIR→LLVM | **[make]** |
| The thesis | Text only, large | — |
| Long shared edge | Lineage diagram: OCaml → F# → Clef, with Erlang and Haskell edges | **[find]** last year's deck had a version of this; update it |
| Units | Side-by-side: F# UoM compiled away vs .NET runtime state machine | **[find]** last year's Wilderness Labs slide |

**Note on the lineage diagram.** Last year you tracked name-drops cumulatively through
the talk and it landed well. Consider reprising it *once*, at the end of Act I, rather
than as a running gag — the joke costs time you now need for demos.

---

## Act II

| slide | material | status |
| --- | --- | --- |
| The four planks | Table, then struck-through version for the close | **[make]** build both states |
| **The ship sequence** | One base image, six label frames | **[make]** → `visuals/label-sequence.md`. Cross-fade **text only** — never animate the hull |
| Clef syntax | `Fixed.smin` from `HelloWayland/src/Common/Fixed.clef` | **[have]** |
| PSG | Control-flow / data-flow parallel graph diagram | **[find]** `clef-lang-site` docs may have one |
| Composer pipeline | `CCS → PSG → Alex → MLIR → {LLVM, ROCDL, CIRCT}` | **[make]** |
| Obligations in-band | The `verif.obligation = #tier2.acyclic_wait` MLIR block | **[have]** in `fearless-concurrency-gets-real.md` |
| What did not change | Text only | — |
| Placement frame | Four-row table: actors / GPU / FPGA / BAREWire | **[make]** |

**The pipeline diagram is the most reused asset in the talk.** Draw it once, well, and
bring it back in Act III with the three backends highlighted as each demo runs.

---

## Act III

| slide | material | status |
| --- | --- | --- |
| The claim | Text only | — |
| Two windows | Live, plus captured fallback | **[make]** capture |
| The one file | `src/Gpu/Kernel.clef`, all 12 lines | **[have]** |
| Two fidprojs | Side-by-side screenshot, source lists highlighted | **[make]** |
| Imperative loop | The anchor loop from `Trace.clef` | **[have]** |
| Eclipse table | Occlusion percentages by pivot angle | **[have]** `docs/shadow-and-substrate.md` |
| Eclipse stills | −30° / 0° / +30° | **[make]** |
| Parity table | CPU vs GPU measurements + fps | **[have]** same doc |
| Arty | Board live, plus captured fallback | **[make]** capture |
| HelloArty tree | The `src/` layout with `Shared/Contract.clef` highlighted | **[have]** README |
| Whole program | List of what is Clef in HelloWayland | **[make]** |

### The "whole program" slide is worth building carefully

It is the strongest defensible claim in the talk. Enumerate concretely:

- Wayland protocol client (xdg-shell, `zwp_linux_dmabuf_v1`)
- GBM swapchain, DMA-BUF export via `gbm_bo_get_fd`
- resvg rasterization at the FFI boundary
- The glyph model, the SDF renderer, the shading
- The GPU code object

Then the negative space: **no interpreter, no CLR, no managed heap, no GC, no host
language.** The vendor driver (HIP) is linked because every GPU program on earth links
one — say that before someone else does.

---

## Close

| slide | material | status |
| --- | --- | --- |
| Planks struck through | Act II table, second state | **[make]** |
| Ship, frame 6 | all labels dimmed except the rudder handle | **[make]** → `visuals/label-sequence.md`. Show the table first, then the ship |
| The answer | Text only | — |
| Round cone | Before/after: sphere chain vs cone envelope, with the beading visible | **[make]** — worth real effort |
| Negative cost | Five-row table | **[have]** `docs/shadow-and-substrate.md` + `form-and-integrity.md` |
| What is next | Text, status-marked | — |
| **Atlas, full-bleed** | force-directed corpus map — the hero image of the tag | **[have]** capture at presentation resolution; this reads from the back row |
| Smart search | the AI-summary panel with results and the `258 ms` timing | **[have]** capture as the fallback for the optional live demo |
| Contact + QR | Three QR codes | **[make]** |

### The round-cone slide deserves the most design effort in the deck

It is where the philosophical frame and the engineering result become the same picture.
If you can show the **beaded** render beside the **cone** render at the same scale, the
audience closes the loop without you explaining it. Look in the repo history — the
beaded version existed and may still be capturable by reverting `Model.clef`'s sampling.

---

## Cross-cutting assets

- **Colour discipline.** The demos are Braidpoint orange on black. Match the deck to
  them, or the demos will look like they belong to a different talk.
- **Code on slides.** Nothing over 12 lines. Everything at a font size legible from the
  back row — test on the actual projector, not on your laptop.
- **Every measured number gets a source.** If a figure is on a slide, it should be
  traceable to a doc in `background/source-map.md`. Someone will ask.
