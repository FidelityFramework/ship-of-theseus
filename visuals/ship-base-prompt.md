# The base ship — generation prompt

Generate **once**. Everything else is text in the deck. See `README.md` for why.

---

## Primary prompt

> A 2D side-profile technical line drawing of a small wooden sailing ship, rendered as
> clean single-weight vector line art in the style of an engineering elevation or a patent
> illustration. Strict orthographic side view — no perspective, no three-quarter angle.
>
> A single straight horizontal waterline crosses the full width of the image at about
> forty percent of the hull's height. The hull below the waterline is drawn completely
> visible, as if the water were transparent, in the manner of an iceberg cross-section
> diagram.
>
> The hull is clinker-built with clearly delineated overlapping horizontal planks: about
> five distinct planks above the waterline and about five below, each plank a separate
> continuous line so individual planks are countable.
>
> At the bow, a carved figurehead on the prow. At the stern, a rudder drawn as two
> connected parts: a tiller handle above deck level, and the rudder blade below the
> waterline. One bare mast, no sails, no rigging detail — the hull is the subject.
>
> The ship rests in **dry dock**: a simple timber cradle of three or four angled shoring
> posts supporting the hull below the waterline, drawn in the same line weight and clearly
> separate from the hull itself, touching but never overlapping it.
>
> Wide empty margins on the left and right for annotation. Thin warm off-white lines on a
> fully transparent background. No shading, no cross-hatching, no fill, no texture. No
> text, letters, numbers or labels anywhere in the image. 16:9 composition.

## Negative prompt

> text, letters, words, labels, numbers, captions, watermark, signature, perspective,
> three-quarter view, isometric, foreshortening, colour, gradient, shading, cross-hatching,
> photorealism, sails, flags, ropes, rigging, ocean waves, spray, sky, clouds, sun,
> harbour, background scenery, crew, people, frame, border

---

## What the drawing must contain, checked against the anatomy

If a generation is missing any of these, re-roll — the labels have nowhere to attach.

| element | why it must be there | label it carries |
| --- | --- | --- |
| **figurehead at the prow** | the masthead — what the ship declares itself to be | concurrency substrate |
| **waterline, edge to edge** | the whole anatomy hangs on it | the axis itself |
| **countable planks above** | the visible, touchable surface | syntax, the handle |
| **countable planks below** | what actually moves the ship | PSG, nanopass, lowering, proofs |
| **tiller above deck** | the handle you grab | `MailboxProcessor` — *never changes* |
| **rudder blade below water** | what the handle is connected to | the braid: DCont + INet |
| **dry-dock cradle** | she has not sailed yet — removed in the final frame | *(no label)* |

### Why the cradle matters

It is the cheapest possible launch. Because it is a **separate, non-overlapping** element,
the final frame simply masks it out — no regeneration, no second image, and the hull stays
pixel-identical. She leaves the dock without the drawing changing.

**Insist on non-overlapping in the generation.** If the shoring posts cross the hull lines,
masking them leaves gaps in the planking and the trick fails. Re-roll until they only
touch.

The **rudder is the most important element and the one models most often fumble.** It has
to read as a single assembly crossing the waterline — handle above, blade below. If the
tiller and blade look like separate objects, or the blade is missing, re-roll or draw that
piece yourself.

---

## Variants worth trying

Run two or three and pick, rather than iterating on one.

**A — Patent-drawing.** Append: *in the style of a 19th-century patent illustration, precise
uniform hairline strokes, ruled and mechanical.*
Cleanest and most legible on a projector. Recommended default.

**B — Woodcut.** Append: *in the style of a woodcut or engraved frontispiece, slightly
irregular hand-cut linework.*
Warmer and more "Theseus." Costs some crispness at projection distance.

**C — Naval architect's lines plan.** Append: *in the style of a naval architect's sheer
plan, with light construction guidelines.*
Most technical; the guidelines can read as clutter. Try it, but expect A to win.

---

## Practical notes

- **Transparent background** matters more than it sounds. On a plate the ship reads as
  clip-art; floating on black it reads as a diagram.
- If transparency is not available, generate on **pure black** and screen-blend it in the
  deck.
- **Draw the waterline yourself** as a deck-native line if the generated one is wobbly or
  stops short of the margins. It is one straight rule and it is the most important line in
  the picture.
- Ask for **higher resolution than you need** and downscale. Line art degrades badly when
  scaled up and cleans up nicely when scaled down.
- **Keep the source file.** Every frame reuses this one asset; if it is lost the sequence
  cannot be rebuilt consistently.
