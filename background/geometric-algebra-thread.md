# The geometric-algebra thread — and why HelloWayland is evidence for it

You noted that Cayley work started as an ML play and that GA is showing deeper presence in
HelloWayland than expected. That reading is right, and the connection is tighter than
"both involve geometry." **They are the same mechanism at two scales**, and the small one
is the only one you can put on a slide.

---

## What the ML play actually is

From `adaptive-domain-models.md`, stated precisely so you can defend it:

A Clifford algebra's geometric product is defined by a **Cayley table**, and many entries
are **structurally zero** — zero by the algebra's rules, for any input. Sparsity there is
the primary computational motivation for Clifford networks.

**IEEE-754 destroys it during training.** A grade-2 bivector weight accumulates small
grade-0/1/3/4 components through rounding. Runtime sparsity detection then cannot
distinguish a *structurally* zero entry from one that is merely *small*. Flash Clifford
hardcodes the non-zeros, but that hardcoding is only valid at initialization — after
training in IEEE-754 the trained weights are non-zero where they were structurally zero,
and the sparsity advantage is gone.

Your fix is not numerical. It is **structural, at design time**:

> Grade inference determines which Cayley entries are structurally zero **before any
> arithmetic occurs.** Those entries have no arithmetic path — they are *absent from the
> compiled computation*, not small in it. The arithmetic cannot corrupt what it never
> performs.

That last sentence is the whole thesis, and it is what HelloWayland demonstrates in
miniature.

---

## The same mechanism, visible in the renderer

Every result from the render work has the same shape: **name the exact geometric object,
and the computation gets both cheaper and correct** — because structure known in advance
does not have to be discovered, and cannot be corrupted.

| in the renderer | what was known structurally | what it removed |
| --- | --- | --- |
| **round cone = swept-sphere envelope** | the exact envelope of a swept sphere | 403 spheres → ~123 endpoints; beading gone at the root |
| **ellipsoid = sphere under a rotor and a scale** | the isotropic case *is* the sphere | agreement to **7×10⁻¹² / 3×10⁻¹⁶** — not "close," identical |
| **∂f/∂a = h** | the gradient falls out of the blend parameter | finite differences, entirely |
| **a sphere has no orientation** | invariance under SO(3) bounds what a highlight can report | five wasted light-placement experiments |
| **H_xy ∥ L_xy always** | V has no screen-plane component | a whole class of "fix the lighting" attempts |
| **a body does not shadow what it is fused to** | fused geometry is one surface | 38 of 121 occluders, *and* the artefact |

The ellipsoid row is the one that maps exactly onto the Cayley claim. The isotropic case is
not *approximately* the sphere — it agrees to floating-point noise, because the general
form degenerates by construction. **That is a structural zero.** It is absent, not small.

And "a sphere has no orientation" is a **symmetry-group** argument driving a rendering
decision: a body invariant under `SO(3)` cannot report its rotation, no matter how good the
shading. That is the same species of reasoning as grade invariance — the algebra tells you
what the computation *can* return before you compute anything.

---

## Why this matters for the certification conversation

This is the part worth carrying into the aerospace pitch, because it is the lever that
**does not require changing the number system**.

The posit finding (see `posits-and-certification.md`) is that you cannot easily move
aerospace off IEEE-754 — the verification substrate, qualified hardware and heritage all
point the other way. Fine. GA gives you a second lever on the same problem:

> **Better representation reduces the precision burden without widening the arithmetic.**

- Rotors do not drift out of the group the way rotation matrices drift out of
  orthogonality — renormalization is cheap and local.
- Structural zeros mean fewer operations, and fewer operations mean less accumulated error
  on *the floats you are already allowed to use*.
- And aerospace already trusts a special case of this: **quaternions are the even
  subalgebra of Cl(3,0)** — attitude quaternions *are* rotors. You are not asking that room
  to adopt an exotic algebra; you are pointing out that the thing they already fly is a
  fragment of it.

That is a much easier conversation than posits, and it is available today.

**Then the substrate argument stacks on top**, honestly scoped: where you *do* control the
hardware — FPGA, NPU — grade inference plus quire accumulation gives the stable-sparsity
property that IEEE-754 training destroys. That is not a certification claim. It is a claim
about what becomes possible when the substrate is yours.

---

## The three-layer position, stated once

| layer | claim | audience objection |
| --- | --- | --- |
| **representation** | rotors and exact envelopes reduce error by computing less | *none* — this is ordinary math on ordinary floats |
| **inference** | grade and range are known at design time, so structure is absent rather than small | none, and it is checkable |
| **substrate** | on hardware you control, quire + b-posit keeps sparsity stable through training | not certifiable today, and say so |

Lead with the first. It is the only one with no objection attached, and HelloWayland is a
running demonstration of it.

---

## The spatial-hardware speculation — and why it is more than a hunch

You asked whether GA optimizations emerging from the FPGA work could inform spatial
processors — next-generation Xilinx/AMD NPUs. There is a real architectural argument here,
and it is the natural culmination of the placement thesis rather than a separate idea.

### Why GA sparsity is *specifically* a spatial-hardware story

On a von Neumann machine, exploiting structural zeros means **skipping work at runtime** —
branches, predication, irregular memory access. All of that is expensive and most of it
defeats the point; this is a large part of why sparse kernels so often underperform their
FLOP counts.

On a spatial fabric it is a different operation entirely:

> A structurally zero Cayley entry means **you do not place a processing element and you do
> not route a wire.** The sparsity stops being a runtime decision and becomes **physical
> topology.**

That is the strongest possible realization of the claim from earlier in this document —
*absent from the computation, not small in it.* On a CPU "absent" is an aspiration
enforced by a compiler. On a fabric it is literally an unpopulated tile.

And it makes grade inference a **placement** input: the algebra determines the
configuration, at compile time, which is precisely the thesis the whole talk is built on.

### The chain that makes it credible rather than wishful

Four of the five links already exist:

| link | status |
| --- | --- |
| interaction nets ↔ CGRA correspondence is *structural, not analogical* | already argued in `research/coexponential-inference/strategy-net-substrate-cgra-qkb.md` |
| MLIR-AIE attached — AMD/Xilinx AI Engine is spatial dataflow | **attached** |
| CIRCT backend, and an FPGA you can actually iterate on | **running** (HelloArty) |
| grade inference fixes Cayley sparsity at design time | specified (PHG / ADM) |
| → fabric configuration derived from the algebra | **the speculation** |

That is a research programme with one open link, not a wish.

### And the posit hardware is closer than you may think

[PERCIVAL](https://arxiv.org/pdf/2111.15286) is a CVA6-based RISC-V core implementing the
**complete** posit instruction set including quire fused operations — the first to do so in
hardware rather than emulation. FPGA and ASIC synthesis results exist, and they are honest
about the quire's area overhead being significant.

**The detail that matters most to you:** it comes with **Xposit, a RISC-V posit extension
incorporated into LLVM.** LLVM is already a Composer backend. The distance from your
lowering to real posit silicon is therefore shorter than the certification discussion would
suggest — it is a backend-attachment problem of the same shape as CIRCT and MLIR-AIE, not
a new compiler.

### Three honest caveats before you say any of this out loud

1. **GA hardware has prior art.** Clifford/GA co-processors and ALUs have been built and
   published. Check that literature before implying novelty — the novel part is plausibly
   *grade inference driving fabric configuration from a typed source language*, not GA in
   hardware as such.
2. **AIE is not an arbitrary dataflow fabric.** It is vector/VLIW-flavoured with a specific
   memory hierarchy. Mapping a sparse geometric product onto it is real work, not a
   lowering flag.
3. **The quire costs area**, on PERCIVAL's own synthesis numbers. On an edge NPU that is
   the binding constraint, which is exactly why the b-posit bounded regime matters to the
   argument.

### How to use it

**Not on a slide.** This is a *conversation* — the one you have with the person from AMD
or Xilinx or a RISC-V shop who comes up afterwards. If it surfaces:

> *"Where it gets interesting is spatial. A structural zero on a CPU is a branch you hope
> the compiler removes. On a fabric it's a tile you never place. So grade inference stops
> being an optimization and starts being a placement input — and that's the same thing the
> compiler is already doing for CPU, GPU and FPGA. I haven't built it. But four of the
> five pieces are already attached."*

That is honest, it is specific, and it ends on the piece that is missing rather than
implying it is done.

---

## How much of this belongs in the talk

**Very little — and that is deliberate.** The GA material is the deepest water in the whole
corpus and the talk has no room to teach it.

What earns its place is one sentence on the **negative-cost table** in the close, naming
what those five rows have in common:

> *"Every one of those was the same move: name the exact geometric object, and the
> computation gets cheaper because structure you know in advance doesn't have to be
> discovered — or corrupted."*

That is enough. Anyone for whom it lands will follow it to
`docs/a-sphere-has-no-orientation.md` and
`docs/pythonic-sidebar/from-impostors-to-envelopes.md` through the Atlas, which is exactly
what the Atlas is for.

**Do not put the Cayley/grade-preservation material on a slide.** It needs the ADM paper's
setup to make sense, an audience that already believes Clifford networks are interesting,
and about ten minutes you do not have. It is a *follow-up conversation* — and the
aerospace and quant people most likely to want it are precisely the ones who will come find
you after the ThreeBody slide.

---

## Sources

- `arxiv-papers/adaptive-domain-models.md` §§1.2, 2.2–2.3 — Cayley sparsity, grade
  corruption under IEEE-754, the design-time fix
- `arxiv-papers/program-hypergraph-paper.md` — grade as a type-level invariant; multi-way
  geometric constraints
- `HelloWayland/docs/a-sphere-has-no-orientation.md` — the rotor/scale result and the
  symmetry-group argument
- `HelloWayland/docs/pythonic-sidebar/from-impostors-to-envelopes.md` — the GA companion
- `HelloWayland/docs/form-and-integrity.md` — the round cone as named form
- Ruhe et al. 2023; Zhdanov et al. 2024; Zhdanov 2025 (Flash Clifford) — the prior art the
  ADM paper positions against
