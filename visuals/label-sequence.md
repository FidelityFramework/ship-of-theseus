# The label sequence — eight frames

One ship image. Eight slides. Only text moves — until the last one, where she launches.

Every frame uses the **identical** ship asset. Duplicate the slide, change the text boxes,
set a cross-fade on the text only.

---

## Anchor positions

Place eight text boxes once, on frame 0, and never move them again. Leader lines from each
label to its element — thin, same weight as the drawing.

| # | anchor | side | position |
| --- | --- | --- | --- |
| 1 | figurehead / prow | left, above waterline | masthead label |
| 2 | upper hull planks | left-centre, above waterline | surface language |
| 3 | upper hull planks | right-centre, above waterline | the handle |
| 4 | lower hull, forward | left, below waterline | front end |
| 5 | lower hull, midships | centre, below waterline | middle end |
| 6 | lower hull, aft | right, below waterline | verification |
| 7 | tiller, above deck | far right, above waterline | **never changes** |
| 8 | rudder blade | far right, below waterline | the braid |

> Keep boxes the same width across all frames. If a longer term reflows a box, the label
> jumps at the transition and the eye reads it as the *ship* moving.

---

## Frame 0 — the 2025 ship

Introduce the anatomy. Say the waterline out loud before any label lands.

| # | label |
| --- | --- |
| 1 | async + agents |
| 2 | **F# surface** |
| 3 | `MailboxProcessor` |
| 4 | F# Compiler Services |
| 5 | Firefly |
| 6 | F\* alongside |
| 7 | **the handle you grab** |
| 8 | .NET thread pool |

> **Speaker note.** *"This is the ship I showed you last year."*

---

## Frame 1 — above the waterline

Cross-fade **2** only.

| # | from | to |
| --- | --- | --- |
| 2 | ~~F# surface~~ | **Clef** |

> *"Same shape. New wood. If you write F#, you'd still know how to sail her — but look
> closely and it isn't the same plank."*

---

## Frame 2 — the front end

Cross-fade **4**.

| # | from | to |
| --- | --- | --- |
| 4 | ~~F# Compiler Services~~ | **CCS + Baker → PSG** |

> *"A syntactic type can't tell you a bit width."*

---

## Frame 3 — the middle end

Cross-fade **5**.

| # | from | to |
| --- | --- | --- |
| 5 | ~~Firefly~~ | **Composer — nanopass, witnessed lowering** |

> *"The middle end stopped being plumbing and became the product."*

---

## Frame 4 — verification

Cross-fade **6**.

| # | from | to |
| --- | --- | --- |
| 6 | ~~F\* alongside~~ | **obligations carried in-band** |

> *"It didn't disappear. It got cheaper."*

---

## Frame 5 — the masthead and the rudder blade

Cross-fade **1** and **8** together. This is the biggest single change and it lands last.

| # | from | to |
| --- | --- | --- |
| 1 | ~~async + agents~~ | **thunk · lazy · flat closures · `Incremental<'T>` · cold by default** |
| 8 | ~~.NET thread pool~~ | **the braid — DCont + INet** |

> *"The masthead is what a ship declares itself to be. That's the part I rebuilt entirely.
> And the rudder — you grab the same handle. What it's connected to is nothing like F#."*

---

## Frame 6 — the handle

**No cross-fade.** Dim every label to 30% except **7**, which stays full.

| # | label | state |
| --- | --- | --- |
| 1–6, 8 | *(all new terms)* | dimmed |
| 7 | **the handle you grab** | full |

> **Every plank replaced. One year.**

> **Speaker note.** *"That label has been on screen since the first frame. It's the only
> thing I didn't change — and it's the only part you'd have your hands on."*

---

## Frame 7 — she leaves the dock

**The payoff, and the only frame where the image changes.**

- **Remove the dry-dock cradle.** Mask it out — nothing else moves.
- The waterline now reads as water rather than as a reference line.
- All labels off, or heavily dimmed.

Caption:

> **The planks were replaced so she could sail.**

> **Speaker note.** This is the whole talk in one image change, and it is why the hull was
> never animated before now — six frames of *nothing moving* is what makes this land.
>
> *"Here's the thing about the Ship of Theseus. Everyone remembers the paradox and forgets
> why the ship was preserved in the first place: because it kept being sailed. Planks get
> replaced because a vessel is in service. If we're arguing about whether it's the same
> ship, we're both standing on the dock."*
>
> Then straight into **ThreeBody** — this frame is its setup, not a conclusion.

**Mechanically:** the cradle must be its own layer or a clean masked region. If it
overlaps the hull lines, masking leaves holes in the planking. See
`ship-base-prompt.md` — the generation prompt asks for touching-but-not-overlapping for
exactly this reason.

---

## If you are running short

The sequence collapses gracefully to **three** frames: 0 (the 2025 ship), 5 (everything
replaced), 7 (she leaves the dock). You lose the plank-by-plank pacing and the handle
reveal, and you keep the argument. Build it as eight and know the three-frame path exists.

**Frame 7 is the one that never gets cut.** Without it the sequence resolves into the
paradox, which is exactly the reading the talk is arguing against.

## Reuse in the close

Frame 6 is the natural companion to the struck-through anatomy table in `04-close.md`.
Show the table, then the ship. The table is the accounting; the ship is the point.
