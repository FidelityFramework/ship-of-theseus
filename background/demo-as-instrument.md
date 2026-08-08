# The demo is a notch point, not a final thesis

A short note, because it reframes something that currently reads as a caveat.

---

## The situation

`HelloWayland` is written in the imperative subset: `while` loops over mutable accumulators,
raw array indexing, `malloc` with hand-computed offsets, fixed-point integers. No `let rec`,
no lambdas, no collections — partly because a raymarcher wants a tight mutable loop, and
partly because closures, higher-order functions and the collection library are still being
built.

The natural reading is that this is a gap to be apologised for. **It is better understood as a
notch point** — a mark cut at a known height, so the next cut can be measured against it.
Not a thesis about what the language is; a record of where it stood when this was made.

---

## Why it is an instrument

The renderer will be rewritten when the functional structures are present and tested. When
that happens there is a measurable question available that is rarely available in language
work:

> Did naming the abstraction make the program **shorter and at least as fast**, with the
> **same output**?

That is the negative-cost-of-abstraction claim, asked longitudinally, on one codebase, with a
control condition that already exists.

**And the instrument is already built.** This work produced, and left in place:

| tool | what it measures |
| --- | --- |
| jittered phase-matched frame capture | avoids aliasing against the 4 s animation — the failure that produced a bogus 9.2 px vs 23.2 px comparison before it was caught |
| per-frame body detection (flood fill / connected components) | locates each anchor independently of window size |
| specular-whiteness probe (`min(R,G,B)` inside a body) | isolates the highlight from the orange albedo |
| the **bulb control row** | isotropic in both builds, so it *must* return the same number — the row that catches a broken harness |
| CPU/GPU parity comparison | detects substrate divergence, which is how the upload-watermark bug surfaced |

Plus the tolerances that are already numbers rather than judgments: the 3.1% two-Newton
deviation, the derived `k/4` pad, the 16-step convergence.

---

## The three-state arc

| state | character | what it demonstrates |
| --- | --- | --- |
| **today** | imperative, hand-rolled offsets, fixed-point | placement works: one function, two substrates, identical images |
| **next** | functional structures — closures, HOFs, collections | whether the abstraction is *free* on this codebase, measured |
| **after** | GA primitives — rotors and blades as first-class rather than hand-packed Q12 triples | whether the algebra pays where the hand-rolled version currently wins |

The middle column is the interesting one and it is not rhetorical. `Trace.clef` hand-packs a
rotor as three Q12 components plus a scale in a 12-int record. When the language can express
that as a typed rotor, the question of whether the typed version costs anything is directly
answerable against this baseline.

---

## Why this is worth saying out loud

Three reasons, in order of value:

1. **It converts a status into an experiment.** "The language isn't finished" is a hedge.
   "Here is the control condition and here is what I'll measure" is a method.
2. **It is falsifiable, and that is the point.** If the functional rewrite is longer or
   slower, that is a real finding about where the negative-cost claim stops holding. The
   claim has always been bounded — *these* abstractions were negative-cost because they were
   the true structure — and finding the boundary is more useful than asserting it does not
   exist.
3. **It is the Ship of Theseus one level down.** The renderer's own planks get replaced while
   the image stays the same. If the talk's thesis is that identity lives in form rather than
   material, the demo is the smallest available instance of it — and next year there is a
   before-and-after to show.

---

## What to avoid

- **No dates.** "When the functional structures are in and tested," never a version or a month.
- **No predicted numbers.** Do not say it will be shorter. Say it will be *measured*.
- **Do not present it as planned work on a roadmap.** It is a question with an instrument
  attached, which is a stronger thing than a plan.
