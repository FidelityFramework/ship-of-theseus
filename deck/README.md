# Deck

`Ship-of-Theseus.pptx`, generated from `presentation/*.md` by `build_deck.py`. 83 slides, 16:9, dark on the Braidpoint palette.

## Regenerating

```bash
python3 deck/build_deck.py
```

Requires `python-pptx` and `Pillow`. The script rewrites the `.pptx` in place, so hand edits in Impress are lost on a rebuild. Once you start editing for real, either stop regenerating or port the change back into the script.

Two assets are produced as a side effect:

- `deck/assets/braidpoint-mark.png`, the logo rendered from `Braidpoint_Logo_standard.svg` with a transparent exterior.
- `visuals/Ship-of-Theseus-light.png`, the hull inverted to light-grey-on-transparent so it sits on the dark ground, per the rule in `visuals/README.md`.

## What is in it

The deck follows the running order in `scaffold/capstone-integration.md`, which is the newest one and the only one that accounts for both WrenHello and the HelloProof capstone. `presentation/00-running-order.md` still carries the pre-capstone times.

**No code on slides.** Every code block in the outline is a `CODE SIDEBAR` marker instead, because code is shown live in the editor. The marker carries the file to open and the point being made.

**Placeholders are framed and empty**, sized to take a screenshot without reflowing anything around them:

| chip | meaning |
| --- | --- |
| `LIVE DEMO` (orange) | switch away from the deck; the frame holds the fallback capture |
| `CODE SIDEBAR` (teal) | switch to the editor |
| `GRAPHIC` (teal) | artwork to draw or drop in |
| `CAPSTONE` (teal) | the HelloProof segment, pending the capstone APPLY pass |

**Speaker notes carry the outline's speaker notes**, 80 of 83 slides, so presenter view is self-contained. Claim hedges, banned phrasings and ops warnings ride along with the slide they govern.

**Cut markers** appear top-right on cuttable slides (`CUT #2`, `PRE-CUT #3`, `OPTIONAL`), matching the pre-committed cut list in `scaffold/timing-and-contingency.md`.

## The ship sequence

Slides 14 to 21 are the eight label frames. One hull image, identical on every frame by construction: only the text boxes change, and the changed label for each frame is orange while the rest stay grey. Cross-fade the **text** only, about 400 ms. Never animate the hull.

Frame 7 (she leaves the dock) is a placeholder, because it needs the cradle masked out of the hull image. It is the one frame that never gets cut.

## Palette

Taken from the logo's five strands rather than from site CSS.

| token | hex | use |
| --- | --- | --- |
| orange | `#EC6911` | titles, bullet marks, the changed label |
| ring | `#BA530D` | table headers, rules |
| rust | `#BE350E` | strand motif |
| purple | `#6B144C` | strand motif |
| teal | `#468F99` | sidebar chips, strand motif |
| blue | `#315182` | strand motif |
| teal tint | `#7FC0C9` | kickers, inline `mono` spans |

Ground is true black, matching the mark's own field and the demos.
