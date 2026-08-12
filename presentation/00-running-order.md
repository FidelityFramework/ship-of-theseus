# Running order

60 minutes, Main Stage, 09:00–10:00 EDT. Budget to **55**, not 60.

Last year overran. The failure mode was front-loading: F# history and the CollabGateway
demo ate the middle, and the compiler material (the reason people came) got
compressed. This year the ordering inverts. **The demos are the argument, not the
reward**, and the history is compressed to what the argument needs.

---

## Budget

| time | segment | what is on screen |
| --- | --- | --- |
| 0:00–0:03 | **Cold open**: the Arty board is already breathing | Board on the doc-cam / capture feed |
| 0:03–0:06 | Title, who I am, what this follows | Title slide |
| 0:06–0:16 | **Act I**: last year's ship, and the thesis that outlived it | Slides, one code shot, **WrenHello live at ~0:11 (90 s cap)** |
| 0:16–0:34 | **Act II**: the planks, and why each replacement was forced | Slides, code diffs |
| 0:34–0:50 | **Act III**: HelloWayland, then HelloArty | Two live demos |
| 0:50–0:55 | **Close**: the paradox resolved | Slides |
| 0:55–1:00 | Q&A / overrun absorber | Contact slide |

The 5-minute tail is the overrun absorber, not Q&A. If you reach 0:55 on time,
you have earned Q&A. If not, you finish on time anyway and nobody knows.

WrenHello is funded net-zero: cut-list #3 is promoted to a pre-committed cut (the eclipse detail narration; the render still shows), and "Last year's ship" compresses by thirty seconds now that the 2025 stack appears alive two slides later.

---

## The cold open exists for two reasons

Say the first out loud, keep the second to yourself.

**Out loud:** it is a teaser. The board breathes for twenty seconds while you introduce
yourself, and you tell the room you will come back to *how a functional language became
that* at the end.

**Quietly:** it is the dry run. It proves the capture feed switches, the board is
powered, the bitstream is loaded, and the display chain works, at minute one, when
there is still time to fall back, rather than at minute thirty-four when there is not.

> If the cold open fails, you have lost nothing and gained forty minutes of warning.
> Act III's FPGA segment becomes the pre-rendered capture and no one in the room
> knows a plan changed.

---

## Demo switch points

Four switches, each rehearsed as its own motion:

1. **0:00**: capture feed → Arty board. (Cold open.)
2. **~0:11**: slides → desktop, WrenHello counter with the inspector console docked. (Act I.)
3. **0:34**: slides → desktop, HelloWayland CPU and GPU side by side.
4. **0:44**: desktop → Arty board again, now with the Monitor program running.

Switches 1 and 4 are the same motion, and so are switches 2 and 3. That is deliberate, twice over: every risky motion is performed once before it matters. The cold open rehearses the board switch, and WrenHello rehearses the desktop switch.

---

## Act boundaries, stated as questions

Each act answers one question. If a slide does not serve its act's question, it belongs
in `scaffold/` as a cut.

- **Act I**: *What was the ship, and what was it for?*
- **Act II**: *Which planks were replaced, and what forced each one?*
- **Act III**: *Does it still float, and how far?*
- **Close**: *So is it the same ship?*
