# Timing and contingency

Last year ran over. This is the document that prevents a repeat, by deciding the cuts
**now**, in a quiet room, rather than at minute forty-five in front of an audience.

---

> **The close grew.** Adding ThreeBody takes it from ~5 minutes to ~8. That has to be paid
> for, and the honest place is Act III, which is over-provisioned at 16 slides against 16
> minutes. Take **three minutes out of HelloArty**, not out of the close: ThreeBody is
> where the room's follow-up conversations come from, and HelloArty's argument survives at
> three slides.

## The budget, with checkpoints

| checkpoint | you should be here | if you are late |
| --- | --- | --- |
| 0:06 | Title done, Act I starting | cut the lineage diagram |
| 0:11 | shared-edge slide up, WrenHello about to launch | if late: fallback #5 still plus one sentence, saves 90 s |
| 0:16 | Act I done | behind here means WrenHello overran: the payback is cut-list #2, decide it now |
| 0:34 | Act II done, switching to demo | **cut Act II's PSG slide, not the demos** |
| 0:44 | HelloWayland done | skip the eclipse detail, go straight to Arty |
| 0:47 | Arty running, mechanism explained | drop the numeric-selection slide; close on "whole program" |
| 0:50 | Arty done | drop ThreeBody's bridge slide; keep the door open verbally |
| 0:55 | Finished | - |

**Write these checkpoint times on a card.** Not a mental note. A card, on the lectern.

---

## The cut list, in order

Pre-committed. When you are behind, you cut the next item without deliberating.

1. **The lineage / name-drop diagram** (Act I). Charming, costs 90 seconds, argues
   nothing that the "long shared edge" slide does not already carry.
2. **"The same mechanism, one substrate further out"** (Act III, HelloArty). The
   numeric-selection / NPU / CGRA slide. It is the deepest water in the talk and the only
   forward-looking one in Act III: the demo's argument is complete without it. Cut this
   before you cut anything that is running on screen.

   > **HelloArty is now over-provisioned on purpose.** Eight slides against a six-minute
   > budget. That is deliberate: pick the three that fit the room you actually have.
   > The spine is **exposed the violation → refuse to guess → you declare the policy**.
   > "You still have to know your domain" and "FPGA is where you can SEE it" are the two
   > you keep if the room is skeptical. The width/range and numeric-selection slides are
   > the two you keep if it is technical.
3. **The eclipse detail slide** (Act III). **Spent: pre-cut to fund WrenHello.** The
   eclipse still happens on screen. You simply do not narrate the occlusion percentages.
   (The number stays so later cut-list references hold.)
4. **The PSG two-graph slide** (Act II). Painful, because it is the intellectual core of
   plank 2, but Act III demonstrates its consequence, and a demonstrated consequence
   beats an explained mechanism.
5. **"What is next"** (Close). Roadmaps are the most cuttable content in any talk.
6. **The negative-cost table** (Close). Only if you are truly against the wall: this is
   the intellectual payoff and losing it hurts.

**Do not cut "FPGA is where you can SEE it."** It turns HelloArty from a reach
flex into the mechanism slide, and without it the FPGA demo reads as a novelty act.

**Do not cut the ThreeBody softening claim.** It is a ninety-second slide and it is the
single highest-yield ninety seconds in the talk: it makes the right people walk
up to you afterwards. If you are catastrophically behind, cut the *bridge* slide and keep
the softening one. You can extend the invitation in a sentence without the slide.

**Never cut:** the thesis slide (Act I), the one-file slide (Act III), the
struck-through planks (Close), or the final line.

---

## What to do if a demo fails

Rehearse each of these as a spoken sentence, not as a plan.

**WrenHello will not launch, or the bridge is dead.**
Same sentence, same calm: *"I've got this captured. Let me show you what it looks like
running."* Fallback #5. It is minute eleven of a sixty-minute talk: do not spend one
more second on it, and do not mention it again.

**HelloWayland will not launch.**
> *"I've got this captured. Let me show you what it looks like running."*
Switch to fallback #1. Do not debug. Do not apologize twice.

**GPU build runs but the plate says the wrong driver.**
You launched the CPU binary twice. Kill both, relaunch. Ten seconds, say nothing.

**GPU frame rate reads 60 instead of ~180.**
You are presenting through the 4K. Do not try to fix it live. Say the number:
*"That's vsync-locked to this projector. On the laptop panel it's 180."*

**The Arty board does nothing.**
You already know from the cold open, so this should never surprise you at 0:44. Use
fallback #2 and keep the narration identical: the *claim* is about the source, not
about the LEDs.

**Everything fails.**
The talk still works. It is a Ship of Theseus story about replacing a compiler's every
component. The demos are evidence, not the argument. Fall back to the four captures and
spend the recovered time on the round cone.

---

## Overrun discipline

The single most common way this talk goes long: **answering questions during the talk.**

Carolina Code is a friendly room and people will interject. The move is warm and firm:
> *"Hold that. I've got a demo at the end that probably answers it, and if it doesn't,
> grab me right after."*

Say it the first time it happens, and the room self-regulates for the rest of the hour.

---

## The 09:00 slot

You are the first session of the day on the Main Stage. Two consequences:

- **The room will be thin at 09:00 and full by 09:15.** Put the cold open and the
  paradox early (they work for a half-full room) and make sure the thesis slide lands
  *after* people have settled, around 0:10.
- **A/V will not have warmed up on anyone else's talk.** You are the test case. Arrive
  early enough to test the capture-feed switch on the actual stage rig, not just in the
  speaker room.
