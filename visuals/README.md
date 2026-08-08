# Visuals — the ship sequence

The Act II anatomy diagram, and the slide sequence that replaces its planks.

---

## The one thing that matters: generate the ship ONCE

**Do not generate one image per frame.** Image models do not reproduce a subject
consistently across generations. Five prompts differing only in their labels will give you
five subtly different ships — a different sheer line, a different number of planks, a
different rudder — and the moment the hull changes shape between slides, the entire
metaphor collapses. The audience is being asked to notice that *the ship did not change*.

So:

1. Generate **one** unlabeled ship. Iterate on that single image until it is right.
2. Add **every label as a text box in the deck**, not in the image.
3. Cross-fade **only the text** between slides.

The hull is then pixel-identical across the whole sequence by construction, labels are
editable up to the morning of the talk, and you never re-roll the dice on a model.

> This is also the cheapest possible fix if a label is wrong at 08:50 on the day.

---

## The visual gag *is* the thesis

Worth being deliberate about, because it is the reason this diagram earns a sequence
rather than a single slide.

The drawing never changes. Only the names do. By the last frame every label has been
replaced and the ship is line-for-line the image you started with — which is the argument
of the talk, made without a sentence of narration:

> **Identity is in the form, not the material.**

Let the audience notice it themselves. If they get there one beat before you say it, the
close lands twice as hard.

---

## Files

| file | what it is |
| --- | --- |
| `ship-base-prompt.md` | the generation prompt, with variants and a negative prompt |
| `label-sequence.md` | the six frames — exact label text, anchor positions, transitions |

---

## Deck mechanics

- **Aspect** 16:9, ship centred, generous left/right margins for labels.
- **Waterline** must sit at a consistent height — it is the horizontal the whole anatomy
  hangs on. Consider drawing it yourself as a deck-native line over the image so it is
  crisp and you can extend it edge-to-edge.
- **Colour** the demos are Braidpoint orange on black. Generate light-on-transparent so
  the ship sits on your dark background without a plate behind it.
- **Transitions** cross-fade text only, ~400 ms. Do not animate the ship — any motion
  undercuts the "it did not change" point.
- **The rudder handle label never fades.** That is the punchline of the close; it should
  be the one piece of text that is on screen unchanged from frame 0 to frame 5.
