# Blog postscripts — drafts

Two edits worth making **before** 15 August, because both posts will be read by anyone
who follows up on the talk, and both currently carry something that would undercut you.

**Nothing here has been applied to the live posts.** These are drafts to review, adjust
to your voice, and paste. Say the word and I'll apply them.

---

## 1. `musing-on-mojo.md` — the vindicated-prediction postscript

### Why this edit, and not a fact-refresh

The post is dated 2023-07-04. Its value is **not** that it described Mojo accurately in
2023 — it is that it made a falsifiable prediction and the prediction came true. Chasing
facts (open source, GPU support, ownership) turns a prescient essay into a stale news
digest. A dated postscript turns it into a track record.

### Three changes

1. **Add the postscript below**, at the end, before `## See also`.
2. **Cut the closed-source sentence** in *The Path Forward*: *"That the Mojo compiler
   remains closed source likely reflects the scope of the undertaking…"* — expiring, and
   load-bearing for nothing.
3. **Soften the "complementary explorations rather than competitors" close.** As written
   it contradicts anything competitive you say on stage, and someone will find it. Keep
   the graciousness toward Lattner's work; move the disagreement onto the design axis
   where it is real. Suggested replacement for that one sentence:

   > *I read Mojo and Fidelity as two answers to the same question rather than two
   > attempts at the same answer. Where we genuinely differ is worth naming rather than
   > smoothing over, and I take it up in the postscript below.*

Also consider retiring **"statically-typed functional foundation"** from the MLIR section.
Given where Clef has landed — multi-paradigm and concurrency-centred — lead with the
dialect point instead: you share the framework, not the dialects, and the dialects are
where the semantics live.

### Draft postscript — Mojo

```markdown
---

## Postscript, August 2026

I wrote the piece above in July 2023. Three years is a long time in a young language, and
the honest thing to do with an old analysis is to check it against what happened rather
than quietly update it.

The central claim was that the `def`/`fn` split was not a migration path but a schism,
and that resolving it might take "not just years of engineering but a re-tooling of the
project's goals."

That is what happened. Mojo launched as a **superset of Python** — bring your Python,
make it fast. That claim is no longer the pitch. Mojo today is a Python-*family* language
whose headline use is writing GPU kernels, with CPython interop rather than compatibility.
The goalposts moved, and they moved in the direction the split pointed.

I want to be careful about what I am and am not claiming there. I did not predict a
business outcome and I have no view on whether the new direction is the right one — for
the AI infrastructure market it may well be a better business than the original. What the
2023 argument got right is narrower and more interesting: **when you meet the programmer
in syntax, the syntax has to fork every time the model underneath does.**

### The split happened again

The clearest evidence for that is not the Python retreat. It is that the same thing
recurred on a completely different axis.

Writing GPU code in Mojo means importing a device context, declaring the kernel, and
launching it explicitly:

    from gpu.host import DeviceContext

    fn kernel():
        print("hello from the GPU")

    with DeviceContext() as ctx:
        ctx.enqueue_function[kernel](grid_dim=1, block_dim=1)
        ctx.synchronize()

Host code and device code are distinguished **in the source, by hand**, with grid and
block dimensions written at the call site. `def`/`fn` split dynamic from static.
`DeviceContext` splits host from device. Two axes, one root cause.

I should be precise about what I am objecting to, because the obvious misreading is that
I dislike imperative or low-level code. I do not — Clef is multi-paradigm, and the
renderer I use to demonstrate it is about as imperative as code gets: mutable
accumulators, tight `while` loops, hand-rolled fixed-point integer arithmetic, no floats
anywhere. That code compiles unchanged into a GPU code object.

The objection is to **bifurcation**: choosing a dialect per function, and then again per
substrate. Every new capability costs another fork in the surface language, and the forks
do not compose with each other.

### Where I would now put the difference

Not where the original post put it, and not where the easy version puts it either.

The easy version is "we build different things on the same foundation." That is too
generous to the comparison and it misdescribes MLIR. MLIR is not a monolith you build
*on top of*. It is a dialect framework, and the dialects are where the semantics live.
Saying two projects both use MLIR is not far from saying two programs both use text files.

Credit where it belongs first: Chris Lattner built MLIR so that its reach would be
materially beyond his own grasp. Very few people design infrastructure that way, and
fewer succeed at it. It is credible engineering in the most literal sense — you can
believe the thing will still be useful in hands its author never imagined.

Which is precisely why the interesting divergence is *inside* it rather than above it.
The braid this framework rests on — parting a computation's sequential effects from its
pure parallel fraction, lowering each, and rejoining them — is a property of the lowering
rather than a library sitting on top of a shared IR. And the parts it is assembled from
are not mine: a delimited-continuations dialect that came out of CMU for WebAssembly
stack switching, and interaction-nets work built to target GPUs and accelerators more
principledly than the usual approaches allow. I admire both and wrote neither. What is
unusual is only how generally I use them.

The same is true of how we verify. The SMT dialect came out of CIRCT for hardware
equivalence checking, and the MLIR verification community has since put it to work on
translation validation — compilers checking their own passes. Both are valuable and both
have a fixed target in view. Our use is a third one: carrying an application program's own
obligations down through the pipeline and discharging them where the structure is still
visible, **independent of which target the work is eventually placed on.**

That last clause is not an embellishment. It is forced. If a compiler is free to place
work on a CPU core, a GPU thread or a Mealy machine on an FPGA, then a verification story
tied to any one of those breaks the moment the compiler uses that freedom. Obligations
that travel are the only kind that survive placement.

So the difference a developer would actually notice reduces to one question — **does your
source have to say where the code runs?** — and the difference underneath it is what had
to be true of the IR for the answer to be no.
```

---

## 2. `fearless-concurrency-gets-real.md` — the Polonius postscript

### Why this edit

The post is dated 2026-06-18. **Polonius Alpha was enabled on nightly on 4 August 2026** —
seven weeks later, and eleven days before the talk. Two reasons to add a note:

- **The gift.** Polonius is a *liveness*-based reformulation of borrow checking. That is
  **dataflow** liveness — liveness of origins — and has nothing to do with progress,
  starvation freedom or deadlock freedom. Rust's next-generation borrow checker adopts the
  exact word your post says Rust declined, while addressing none of the properties
  "fearless concurrency" implies. That is a fair, sharp observation and it writes itself.
- **The defence.** Someone will say the new borrow checker fixes your complaint. It does
  not, and you want that answer in print *before* the question is asked.

Be genuinely fair here. Polonius is a real improvement and the people who built it are
solving a hard problem well. The post's credibility comes from its evenhandedness about
Rust — do not spend that.

### Draft postscript — Rust

```markdown
---

## Postscript, August 2026: Polonius

Seven weeks after this post, the Rust project
[enabled Polonius Alpha on nightly](https://blog.rust-lang.org/2026/08/04/enabling-polonius-alpha-on-nightly/),
with stabilization targeted for later in the year. Since the argument above leans on a
specific limitation of the current borrow checker, it is only fair to say what changes and
what does not.

**What changes, and it is a real improvement.** Polonius resolves long-standing
limitations — NLL problem case #3, and the lending-iterator patterns that have been
awkward to express for years. Programs that were correct but rejected will now compile.
That is a genuine advance and the team has been careful about it, accepting a measured
compile-time cost to get it.

**What does not change is the part this post is about.** Alice Ryhl's description of the
limit was that the borrow checker "kind of assumes that it can check the scope of that
reference by just looking at a single function." Polonius makes the analysis *more precise
within* that frame. It does not make it interprocedural. A struct that carries a reference
across function boundaries still defeats a local view, and the remedies are the ones named
above: reshape the data structure, or reach for `Rc`.

**And there is an irony worth naming carefully.** Polonius is a *liveness*-based
formulation of borrow checking — it tracks the liveness of origins through the program.
But that is **dataflow** liveness, a term of art from static analysis, and it is not the
liveness this post is asking about. Progress, starvation freedom, deadlock freedom: the
properties that decide whether a running program continues to do anything. Rust's next
borrow checker adopts the word while leaving those questions exactly where they were.

I do not raise that as a gotcha. Rust drew its boundary at memory deliberately, and
deadlock freedom in the general case is undecidable — declining it was a defensible
engineering judgment, not an oversight. The point of this post stands unchanged: it is
a boundary, it is not the same boundary as "fearless," and the fragment where the
structure is visible enough to prove is larger than Rust chose to claim.
```

---

## After applying

- `rust-revisited.md` (2021-12-28) is nearly five years old and superseded by the post
  above in every respect that matters. Mark it historical or fold the useful parts forward.
- `pondering-python.md` (2022-09-25) needs the reframe from `candid-notes.md` §4 — promote
  "Python is a coordination layer over someone else's C++" over the narrower ONNX
  metadata-loss argument.
- Check `cold-half-of-concurrency.md`'s `draft: true` status before the talk, since Act II's
  masthead material leans on it.
