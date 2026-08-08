# Close — Is It the Same Ship?

**0:50–0:55 (5 min).** Answers the question planted in Act I.

---

## Slide: The whole ship, struck through

Bring back the anatomy from Act II, every row crossed out.

| | ~~2025~~ | 2026 |
| --- | --- | --- |
| masthead | ~~async + agents~~ | thunk, lazy, flat closures, `Incremental<'T>`, cold-by-default |
| above water | ~~F# surface~~ | Clef — same shape, new wood |
| below water | ~~FCS · Firefly · F\*~~ | PSG · nanopass · witnessed lowering · proofs both ends |
| rudder handle | `MailboxProcessor` | **unchanged in shape** |
| rudder blade | ~~.NET thread pool~~ | the braid — DCont + INet |

Every plank replaced. One year.

> **Speaker note.** Let it sit for a beat. Someone in the room is about to feel that last
> year's talk was invalidated. The next slide is for them.
>
> Note the one row that is *not* struck through, and point at it: *"That's the only thing
> you'd have your hands on. It's the only thing I didn't change."*

---

## Slide: The question you are expecting

> *Is it still the same ship?*

**It is the wrong question** — and noticing that is the point of the title.

That question is asked **standing on a dock, about a boat that has not left dry dock.**
It is philosophy about an object at rest.

The actual ship of Theseus was preserved for one reason: **it kept being sailed.** Planks
get replaced because a vessel is in service. A ship that never needs a plank is a ship in
a museum.

> **Speaker note.** This is the turn, and it should land as a small surprise because you
> promised it in Act I and then spent forty minutes looking like you were going to answer
> the other way.
>
> *"I said at the start I'd argue this was the wrong question. Here's why. Every plank on
> that list got replaced for exactly one reason — so she could keep sailing. If we're
> arguing about whether it's the same ship, we're both standing on the dock."*

---

## Slide: The thesis, unchanged

Describe the work. Let the compiler place it, prove the placement, and lower it to whatever
the silicon happens to be.

That sentence is a year old and has not moved. **Everything else was a plank.**

---

## Slide: And the renderer taught the same lesson

This is the close, and it is the reason the title is not decoration.

The swoop had visible beading — a chain of spheres, and the normal jumped wherever the
nearest one changed. The obvious fix was **more planks**: pack the spheres tighter.
Denser sampling shortened the beads without ever removing them.

The actual fix was to **name the form** the model had always been describing — the
swept-sphere envelope, a round cone.

| | |
| --- | --- |
| primitives | 403 → ~123 |
| the defect | gone at the root |
| the gradient | *free* — it collapses out of the blend |

> **Speaker note.** This slide is now doing a different job than it looks like — it argues
> that the **rebuild was principled**, not that identity lives in form. Land it as
> evidence the year was well spent:
>
> *"The beading was never a shading bug. It was a faithful report of something missing
> from the representation, and adding material could not fix it. That's what a good
> plank replacement looks like: you don't add wood, you find the shape."*

---

## Slide: Negative cost of abstraction

Five times in one working session, naming the true structure made the program both
**more correct and cheaper**:

| the abstraction | what it cost |
| --- | --- |
| Round cone = swept-sphere envelope | −3× primitives, beading gone |
| ∂f/∂a = h — gradient collapses out of the blend | gradient **free** |
| Ellipsoid = sphere under a rotor and a scale | generality at **zero** cost |
| A body does not shadow what it is fused to | −38 of 121 occluders, *and* correct |
| Light-space candidate lists | shadows cost **nothing measurable** |

Not one was a trade.

> **Speaker note.** State the mechanism or this sounds like a slogan: *"These were
> negative-cost because the abstraction was the true structure. The earlier code was
> paying to simulate a form it had not named. That is the whole bet — and it is why
> 'New Jersey wheels under an MIT frame' is not a joke."*

---

## Slide: Where she is sailing

The metaphor has one question left. The ship was rebuilt — **for what voyage?**

**ThreeBody.** The third horizon of the framework, and the place every open item in this
talk has a home:

| open item from this talk | where it gets tested |
| --- | --- |
| joint constraint resolution over the hypergraph | orbital state under multi-way constraints |
| numeric selection — float vs **b-posit / quire** | the precision story, at its limit |
| placement across CPU · GPU · **NPU** · FPGA | one workload, fanned across all four |
| BAREWire across a boundary | eBPF transport, off the host |
| the whole program in one language | 2D presentation, and perhaps 3D |

> **Speaker note.** Keep this to ninety seconds. Its job is **not** to explain ThreeBody —
> it is to let the right people recognise their own problem and come find you afterward.
> Say plainly that it is the third horizon and not a demo: *"None of this is running yet.
> This is where it's pointed."*

---

## Slide: One claim, for the people who will care

Say this precisely. It is the sentence that makes a domain expert lean forward.

Standard N-body simulation **softens** the force law — `r² + h²` in the denominator — to
tame the `1/r²` singularity when two bodies approach.

> That is a legitimate *physical* choice for a **collisionless** system.
> It is the wrong choice for a **point-mass exactness** demonstration.

And the honest alternative is not "remove `h` and hope." It is **regularization** — the way
celestial mechanics has handled close encounters for sixty years.

**The proof of life:** run the simulation forward, then run it backward, and return to the
initial conditions.

> **Speaker note.** Everyone in that room who has done orbital work knows exactly what
> softening costs them, and knows that forward-backward return is the honest test. You do
> not need to explain either. Name them and stop.
>
> The hat-tip is genuine and belongs here: *"The precision work behind this leans on John
> Gustafson's posit arithmetic and the quire, and on his direct guidance. The b-posit
> bounded-regime pathway is his."*
>
> Then the ask, explicitly, because implied invitations are not accepted: *"If that's your
> field — orbital mechanics, or anywhere else the precision is the problem rather than the
> throughput — come find me. I'd rather show you than describe it."*

---

## Slide: And the bridge out

BAREWire is the contract that survives the move — and it is meant to reach past this
framework.

Connectors planned, in rough order of intent:

- **.NET** — and Akka.NET in particular, where the actor vocabulary already lines up
- **TypeScript / JavaScript** — the Cloudflare and SPEC Stack work
- **Rust, C, C++, Go, Zig, Odin** — and any other low-level ecosystem

**Farscape is phase one of that**, already running: meeting C and C-hosted environments
where they are, rather than asking them to move.

> **Speaker note.** Frame this as **a bridge**, always. The point is that a team does not
> have to adopt anything to talk to something built this way — and that is genuinely the
> near-term value. See `background/candid-notes.md` §16 for the framing to keep private.

---

## Slide: What is next

Honest, short, and no promises with dates:

- **Lattice** — width inference and placement surfaced at design time, in the editor
- Units of measure as an acid test through the full lowering
- The wait-for tier: deadlock freedom as a discharged obligation
- BAREWire across the wire, not just across the boundary

> **Speaker note.** Say plainly which of these are running and which are designed. The
> room will forgive a roadmap. It will not forgive a roadmap presented as a demo.

---

## Slide: And the horizon the modularity opens

Because backends are **adoptable rather than buildable**, the reachable set is larger than
what I built:

| already attached | what it buys |
| --- | --- |
| **CIRCT** | the FPGA you saw breathing |
| **MLIR-AIE** | AI-engine targets |
| **Triton** *(the idea, not the work)* | attach to its MLIR lowering as a fresh backend |

That last one is the one I find hardest to stop thinking about. Tools like **Unsloth** do
model fine-tuning through Triton — and Triton lowers through MLIR. Attaching to *that*
lowering, rather than to the Python scaffold above it, would put fine-tuning inside the
same discipline as everything else in this talk.

> **Speaker note.** Frame it as a *direction*, never as work in progress — see
> `background/candid-notes.md` §10. The honest sentence is:
>
> *"I haven't built that. I'm telling you it's contemplatable, and that it wouldn't be
> without MLIR's modularity. Five years ago the answer to 'can you reach that' was
> 'rewrite a compiler.' Now it's 'attach to a dialect.'"*
>
> This is also the most generous thing you say about MLIR all hour, and it belongs near
> the end: the payoff of Lattner building for reach beyond his own grasp is that people he
> never met can attach to it — which is exactly what you did three times.

---

## Slide: The tag — start anywhere

Not everyone in this room wants the whole journey. That is fine, and it is planned for.

**`clef-lang.com`** — the **Atlas** and its smart search.

**Put the Atlas on screen full-bleed.** It is a force-directed map of the entire corpus —
a couple of hundred nodes, colour-coded by kind, sized by centrality, edges where documents
actually reference each other. Hovering a node gives its path, its inbound link count and
its status. It reads from the back of a room, and it says *"there is a great deal here and
it is connected"* without a word of narration.

Ask it a question in plain language and it answers across the corpus — **5 results in
258 ms**, with a synthesis above them that cites which documents it drew from.

Peel back one layer, or six. Follow the thread you care about and ignore the rest:

| if you came for… | pull that thread |
| --- | --- |
| the concurrency model | actors, the cold half, deadlock as an obligation |
| the numerics | width inference, numeric selection, posits and the quire |
| the hardware reach | CIRCT, width inference, the timing story |
| the compiler itself | CCS, Baker, the PSG, witnessed lowering |
| the interop | BAREWire, Farscape |

> **Speaker note.** This is the last thing on screen before contact, and it is deliberately
> generous — the opposite of "go read my 400-page spec."
>
> *"There's a lot behind this and I've spent an hour skimming the top of it. The site has
> an atlas over the whole corpus — spec, docs, blog — and search you can ask in plain
> language. Start wherever you're curious and go exactly as deep as you feel like. You
> don't have to commit to the whole journey to get something out of it."*
>
> **The rhyme is worth one sentence, and only one — it is better noticed than explained:**
>
> *"And yes — it's a graph. I've apparently got a type."*
>
> That lands because the room has just spent forty minutes on a compiler whose whole
> argument is that the interesting properties are the ones that span boundaries, and the
> corpus is navigated exactly the same way. Do not belabour it. Say it, let them smile,
> move to contact.

---

### Optional: the 20-second live search

If you are on time, this is the cheapest memorable demo in the talk.

Type a real question — *"there should be something about cohomology in this site"* — and
let the synthesis land in front of them. Sub-second, across the whole corpus, with the
source documents named beneath it.

> **Speaker note.** Two rules. **Rehearse the exact query** — do not improvise one on
> stage. And **have a screenshot in position as the fallback**, same as every other demo
> in this deck; a search box that hangs is a worse ending than a still image.
>
> If you are behind, cut this without hesitation. The Atlas image alone carries the point.

---

## Slide: Thank you / contact

Houston Haynes · SpeakEZ Technologies · Asheville, NC
`speakez.ai` · `clef-lang.com`

QR codes: Clef site · Fixed-Point Scaffolding preprint · these demos' repos

> **Speaker note.** If you are at 0:55, take questions. If you are at 0:58, thank them
> and stop. Ending early is a gift nobody complains about; ending late is the thing you
> did last year.

---

## The one line to land, if everything else is cut

> "I replaced every plank in this ship over one year. It is still the same ship, because
> the ship was never the planks — and the renderer that proves it learned exactly the
> same lesson about a curve."
