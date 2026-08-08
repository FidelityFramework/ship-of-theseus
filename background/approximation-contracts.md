# Approximation contracts — the percept and the measurement

Background for the "is this for games or for science?" answer in `the-yabuts.md` §4, and the
seed of a preprint that has not taken shape yet (see
`arxiv-papers/research/approximation-contracts/`).

This exists because the naive framing of that question — *games approximate, science doesn't*
— is wrong, and being wrong about it in front of either audience is costly.

---

## The formulation

> Games and scientific visualization converge on the same **last mile**: projection, transform
> hierarchy, spatial acceleration, and the continuity ladder that decides whether a surface
> reads as a surface.
>
> Where they split is what the frame is **for**.
>
> **A game frame is a percept, and it is allowed to be an estimate.**
> **A scientific frame is a measurement, and its error must be bounded and attributable.**
>
> Same last mile. Different contract.

---

## Why the naive version is wrong

The tempting framing is *games tolerate wrong-but-plausible, simulation cannot* — treating
approximation as a divergence, with one side rigorous and the other not.

**Wigderson's account says that is the wrong axis.** Approximation is a *legitimate and
bounded* strategy: for the canonical constraint problem a random assignment already satisfies
seven-eighths of the clauses, and beating that measurably is itself NP-hard. Approximation has
a **provable ceiling**, which makes it a discipline rather than a concession.

So the real axis is not honest-versus-cheating. It is:

| | position on the approximation curve | is the bound known? |
| --- | --- | --- |
| game rendering | far along it | usually not — artistic judgment plus profiling |
| scientific simulation | near the exact end | must be |

**And the framework's contribution is not moving anyone along the curve.** It is making the
bound *derivable* rather than assumed — which serves both positions without asking either to
change.

---

## Games already accept the rigorous form

This is the point that keeps the answer from sounding condescending, and it is true.

**Frustum culling is a bounded-approximation argument, executed rigorously**: provably outside
the frustum, therefore provably invisible, therefore skipped. No graphics programmer considers
that cheating, because the bound is exact.

What engines *also* have is the unbounded kind — LOD thresholds, screen-space approximations,
temporal reuse — tuned by eye, validated by profiling. Both live in every shipping engine, and
the industry does not currently distinguish them cleanly.

> So the offer to that audience is not *"we are more rigorous than you."* It is:
> **you already have both kinds; we make the second kind derivable.**

---

## The renderer already demonstrates the synthesis

Every approximation in HelloWayland is game-aggressive and simulation-justified:

| approximation | the bound, and how it was obtained |
| --- | --- |
| two Newton steps instead of marching | measured against a 160-step sphere trace: differs on **3.1%** of covered pixels by more than 8/255 |
| the `k/4` fillet pad | *derived*: smooth-min departs from hard-min by at most `k/4`. The code comment says it — *"a derived quantity, not a margin — there is nothing here to tune"* |
| 16-step shadow march | converged against a 64-step reference: under 1/255 at 12 steps, exact by 24 |

None of those is "looked fine." Each is an approximation with a reference and a number.

**That is the claim no domain expert objects to**, and it is far stronger than "2D frame over
a 3D projection":

> **Real-time approximation with derived bounds.** Games get the frame rate; simulation gets
> the guarantee.

It also lands with graphics programmers on *craft* rather than on category — "we measured our
approximation against a reference and derived the step count" is a sentence that earns respect
from someone who has spent a career choosing where to cheat.

---

## FMM is the same argument at scale

ThreeBody's FMM note makes the case in its strongest form, and two sentences carry it:

> *"A simulation whose approximation error cannot be bounded can be **shown**, but it cannot
> be **claimed**."*
>
> *"Speed from an unbounded approximation is a trade. Speed from a bounded one is a
> **consequence**."*

Barnes-Hut is disqualified there not on performance but because **its error is difficult to
bound** — the same objection the softening note makes about `+h²`.

And the structural move generalizes past N-body: **list U is exactly where softening is
normally applied.** FMM isolates the singular regime as the one place it declines to
approximate, so the exact treatment gets a scope that is *algorithmically determined* rather
than hand-drawn.

### The generalization, which is the reusable part

> *"When a region's contribution can be rigorously bounded, the work in that region can be
> discarded rather than performed."* — **rigor purchasing the right to skip computation.**

That is frustum culling and FMM and interval-enclosure pruning, all as one move.

---

## The escalation, across the corpus

The same mechanism appears at three scales, and it escalates:

| what is known in advance | what gets deleted | instance |
| --- | --- | --- |
| the **form** | primitives | round cone: 403 spheres → ~123 endpoints |
| the **bound** | regions of work | FMM: far-field pairwise discarded |
| the **structure** | *silicon* | fabric inference: the processing element is never placed |

Delete operations, delete work, delete hardware. One idea.

---

## For the preprint

The thesis worth developing, stated once:

> **An approximation contract is a first-class property of a computation, and it should be
> derived by the compiler rather than asserted by the engineer.** Domains differ in the
> contract they require — a percept admits a loose one, a measurement a tight one — but they
> do not differ in *kind*, and a single framework can serve both if the bound is a compile-time
> fact rather than a tuning parameter.

Open questions in `arxiv-papers/research/approximation-contracts/`.
