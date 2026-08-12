# Act II: The Planks and the Waterline

**0:16–0:34 (18 min).** Answers: *Which planks were replaced, and what forced each one?*

Two disciplines govern this act:

1. **Every plank gets a forcing function.** Not "we improved it": *"here is the thing
   that could not be done, and here is what had to change."* A replacement without a
   forcing function sounds like restlessness. With one, it sounds like engineering.
2. **Sort by the waterline, not by chronology.** The audience cares about which parts
   they would touch and which parts they would never see.

---

## The anatomy

### Slide: A ship has a waterline

Before the plank list, give them the anatomy. This is the frame the act hangs on.

| part | what it is | what happened to it |
| --- | --- | --- |
| **Masthead** | what the ship declares itself to be | **rebuilt entirely**: concurrency |
| **Above the waterline** | the planks you can see and touch | **same shape, new wood** |
| **Below the waterline** | what actually moves the ship | **nothing survived** |
| **The rudder** | the handle you grab, and the blade you don't | **handle same, blade new** |

> **Speaker note.** Every plank was replaced. The distinction is *how*:
> *"Above the water I replaced the planks with planks of the same shape. You'd recognize
> the vessel and you could sail it. But look closely and you can see it isn't the same
> wood. Below the water, nothing survived at all."*
>
> This is what "a clear break from .NET with a long shared edge" actually means: the
> shared edge is above the waterline. That is why it got *longer* even as the ship became
> a different vessel.
>
> **A rule that keeps you out of trouble all hour: put every comparison at the depth it
> actually lives at.**
>
> | depth | who you are comparing to | register |
> | --- | --- | --- |
> | above the waterline | **F#**: syntax, the handle, ergonomics | warm, lineage-respecting |
> | below the waterline | **Rust**: what the analysis can see | technical, evidence-led |
> | masthead | nobody, really | it is its own thing |
>
> F# above, Rust below. Comparing F# on below-water properties is a category error (it
> never tried to do this) and it reads as ungracious to a room that partly came for F#.

---

## Above the waterline: recognizable, and visibly not the same

### Slide: You would know how to sail it

- ML-family syntax, Hindley–Milner inference
- Algebraic data types, computation expressions
- `let mutable`, `while`, arrays: **multi-paradigm, not purist**
- The actor handle: spawn, post, reply

```fsharp
let handleOrder (order: Order) = actor {
    let! stock = inventory.PostAndReply (CheckStock order.Sku)
    return reserve stock order
}
```

If you have written `MailboxProcessor`, you already know how to grab this.

> **Speaker note.** State it as a design commitment, not inertia: *"I didn't want you to
> learn a new way to hold the tiller. Don Syme put `MailboxProcessor` into F# as a nod to
> Erlang, and that handle is good. I kept its shape."*

---

### Slide: …but the wood is different, and you can see it

Four visible departures from F#, F\* and OCaml alike:

**No nulls.** Everything optional is `option`. There is no `null`, no
`Unchecked.defaultof`, no `isNull` guard. That uniformity is carried by the **flat
closure** representation, the same choice that serves the concurrency substrate.

**No OO, including the "O" in OCaml.** No classes, no inheritance, no object system.
Which means **no blind up-cast or down-cast**: no `:>`, no `:?>`, no boxing round-trip
where a type is asserted rather than known.

**Inference is better**: genuinely better than F#'s, because the type universe is native
rather than syntactic.

**But the setup carries weight.** Dimensional types mean `Fidelity.Physics` and its kin
are not decoration. Establishing the dimensional context is part of writing the program.
Better inference, in exchange for a setup that matters.

**And the target arrives as a library, not a pragma:**

```fsharp
open Fidelity.Platform.FPGA.Xilinx.Artix7.ArtyA7_100T.Prelude

[<HardwareModule>]
let helloArtyTop : Design<BreathState, ArtyReport> = {
    InitialState = { Counter = 0; StepTick = 0; Phase = 0; PeriodMs = defaultPeriodMs }
    Step = step
    Clock = Endpoints.clock
}
```

The board is an `open`. The hardware design is a **record**.

> **Speaker note.** That last code block does a lot of work and it is worth dwelling on
> for fifteen seconds: *"That's the FPGA design. It's a record with three fields. The
> board is a module you open. There is no hardware syntax here because hardware isn't a
> syntax: it's a target."* It also pre-loads Act III so the HelloArty demo needs less
> setup when you get there.
>
> The no-null / no-cast pair is the slide the F# people will react to most. Two costs
> they pay daily, gone, and gone *because* of a representation choice below the water,
> not because of a lint rule.
>
> If the type-theory people push on "inference is better", the frame to name: not HM with units bolted on, but a Kennedy-based universe with the exceptions removed, where the design effort went into preserving automatic generalisation and decidability. Act I's triangulation slide planted this. Here it is the absences doing the arguing.

---

## Below the waterline: nothing survived

### Slide: The four hull planks

| 2025 | 2026 | forced by |
| --- | --- | --- |
| F# surface | **Clef**: own grammar and semantics | dimension must survive lowering |
| F# Compiler Services | **NTU + PSG** | `SynType` cannot describe a native type |
| Firefly | **Composer** | the middle end became the product |
| F\* alongside | **obligations carried in-band** | proofs must ride the lowering, not sit beside it |

### Plank 1: the type universe

F# Compiler Services hands you a *syntactic* type. It knows `int`. It does not know
*32-bit two's complement, this alignment, this target*, and it certainly does not know
*this value is in metres*.

For CPU codegen you can paper over that. For an FPGA you cannot: the compiler must infer
a **bit width**, and a width is a fact about range and dimension, not about syntax.

> **Speaker note.** Chronology matters and it is the honest story: *"Once the type
> universe is your own, the language is your own. The surface syntax was the last thing
> to change, not the first."*

### Plank 2: two graphs, not one

Control flow lowers toward LLVM. Data flow lowers toward GPU and FPGA. A pipeline with
only control flow cannot express the second. The **PSG** carries both in parallel.

**And the thing that builds it has a name: Baker.** CCS and Baker are a nanopass front
end (elaboration and saturation) producing a PSG that is witnessed and lowered to MLIR.
Three layers of combinator: primitives, patterns, recipes.

---

### Slide: Fan out, fold in

Saturation has a **fold at two levels**, and the duality is not a coincidence:

- **Combinator level**: `foldRight`/`foldLeft` *build* PSG sub-trees
- **Orchestration level**: the saturation pass *is itself* a fold over decomposition sites

The two-level fold is why it fans out:

```text
                 Discovery nanopass
                        │  categorize by collection type
        ┌───────────────┼───────────────┐
        ↓               ↓               ↓
   List worker     Map worker     Option worker
        │               │               │
        └───────────────┼───────────────┘
                        ↓  fold in
                  Saturated PSG
```

**Three properties make that safe**, and they are the same three that make anything
safely parallel:

| property | why it holds |
| --- | --- |
| **disjoint sites** | each application is a unique node; workers never compete |
| **additive results** | workers produce *new* nodes: no mutation of existing structure |
| **commutative merge** | apply order does not matter, up to node-ID assignment |

> **Speaker note.** Two beats worth having, and both are short.
>
> *"The compiler folds its results back in through a MailboxProcessor, the same actor
> construct the language hands you. It's written in the idiom it compiles."*
>
> And the status clause, unprompted: *"The PSG and Baker are built and running: that's
> what produced both demos. **Multi-threaded** saturation is what those three properties
> are for; the primitives are in place and it isn't settled yet."*

---

### Slide: The feedback loop this is really for

The prize is **incremental compilation scope**, not throughput: recompiling the
region a change actually touched, rather than the program.

Two places that pays:

- **design time**: the analysis that flags a deep combinational chain arrives while you
  type, not after synthesis
- **the build cycle**: when a change reaches the lower strata of the middle and back
  ends, you re-derive what moved

> **Speaker note.** Flag the word, because you use it in two senses and someone will
> notice: *"Not `Incremental<'T>`: that's the language's cold half, at runtime. This is
> incrementality in the **compilation scope** sense. Same instinct at a different level:
> only recompute what changed."*
>
> Status, plainly: **designed and being built, primitives in place.** Do not let this
> borrow credibility from the demos.

---

### Slide: And a debt paid back the other way

The long-standing critique of F# was **slow type resolution**, a maturity gap in how the
AST got built. That has recently been remedied in F#, and is going through its own vetting
cycle now.

**I plan to adopt it.**

Two things get faster together:

- **their fix**, for the resolution itself
- **incremental PSG updates**, for everything downstream of it

> **Speaker note.** This is the warmest beat available for the F# people in the room, and
> it is substantive rather than sentimental: *"The 'long shared edge' isn't just lineage.
> They fixed something I need, and I'm going to take it."* Influence flowing back the
> other way is the strongest possible evidence that the break was technical, not personal.
>
> Status: their work is in vetting. The adoption is planned. Say both.

> **Speaker note.** *"I said 'and beyond' last year and waved at Tenstorrent and CGRAs.
> This is what 'and beyond' actually required: not a new backend, a new middle."*
>
> **Forward-reference Act III explicitly.** It makes this slide concrete instead of
> architectural: *"I'll show you in twenty minutes why this has to be a graph. The FPGA
> demo produced a timing violation, and the offending path runs through three functions.
> A compiler that reasons one function at a time can't even see it."* Then the payoff
> slide in Act III lands as a promise kept.

### Plank 3: Composer

`CCS → PSG → Alex → MLIR → LLVM / ROCDL / CIRCT`. Three backends, one middle.

**And I did not write two of them.**

CIRCT is the hardware backend. MLIR-AIE is how AI-engine targets come into view. Neither
is mine: both are attached.

> **Speaker note.** Say this out loud, because the room is quietly wondering how one
> person built a compiler that reaches a CPU, a GPU *and* an FPGA:
>
> *"I want to be clear about what I actually built, because otherwise this sounds like
> more than it is. I built a middle end. The hardware backend is CIRCT: I didn't write a
> hardware compiler, I attached one. That's not a shortcut, it's the whole reason a small
> team can stand here with three substrates."*
>
> This is the most credibility-positive thing you can say in Act II. Claiming less makes
> the rest believable. It also sets up the strongest version of the MLIR compliment:
> modularity is **leverage**, not an aesthetic property.

### Plank 4: what I kept from F\*, and what I was wrong about

**Last year I told you this needed dependent types.** I presupposed the annotation
overhead that comes with them. That turned out to be wrong, and being wrong about it is
the most useful thing I learned this year.

| kept from F\* | left behind |
| --- | --- |
| arbitrary bit-width selection | dependent types |
| **inference** over those widths | the annotation burden they impose |
| obligations discharged by SMT | a separate language to write them in |

The obligation now rides the lowering:

```mlir
module @order_system attributes { verif.obligation = #tier2.acyclic_wait } {
  // actor behaviours and their suspend_on_reply ops
}
```

The diagnostic and the proof become the same object.

**The connective tissue from last year.** If you saw the Firefly talk, the proof story was
F\*, dependent types, and Z3 running twice: once in the F\* LSP, once against SMT asserts
in MLIR. Where did that go?

It did not disappear. It got **cheaper**, by narrowing to fragments that are cheap to
decide:

| 2025 | 2026 |
| --- | --- |
| dependent types | **range as a refinement**, inferred |
| a separate language to write obligations in | obligations carried **in-band**, as MLIR attributes |
| verification as a phase | verification as a **fragment choice**: intervals, bounds, rank functions |

That narrowing makes it plausible to run **at design time** rather than in a batch pass at
the end. An obligation you deliberately kept inside a cheap fragment settles fast enough
to sit in the editor next to a type error.

> **Speaker note.** This is the strongest "progress report" beat in the talk, because it
> is a correction rather than an achievement. Deliver it that way: *"If you were here last
> year, I stood on this stage and said you'd need dependent types for this. You don't.
> You need the widths and the inference. You don't need the annotation tax."*
>
> On resolution cost, keep it as **design framing** and do not drill in (see
> `background/candid-notes.md`). One sentence is enough: *"The discipline is to choose
> obligations that live in fragments cheap enough to settle while you type, and largely
> without annotation."* Then move on.
>
> One clause of honesty attached, every time: *"the interval and bound tier discharges
> today; the wait-for tier is designed and I'm building it."*

---

### Slide: And none of the C#/BCL accommodation

F# is a superb language carrying a lifetime of compromises for .NET interop: an object
system it did not want, `obj` and boxing, method overloading, properties, `null` arriving
from the other side of a call.

**That is all gone**, and its absence is why the planks above the waterline could change
shape at all. You cannot remove `null` from a language that must accept it from C#.

And the library model goes with it. .NET libraries ship **belt and suspenders**: the assembly carries everything the runtime might touch, because reflection and late binding mean it cannot know. Trimming exists, but it is subtraction after the fact, arguing with reflection about what is safe to remove. The PSG works in the other direction: the compiled graph is built from what the program actually **reaches**, so a library's surface can stay broad while the compute graph stays small. Optionality in the library, none of it in the binary.

**WrenHello is the number on stage**: a desktop application, UI welded in, 77 KB. Last year's 5.5 KB hello world was the same fact at smaller scale.

> **Speaker note.** Say the generous version: *"Those compromises are why F# succeeded:
> they bought twenty years of ecosystem. I just don't have to pay for them, because I'm
> not going anywhere near that ecosystem's object model."*
>
> The tree-shaking beat lands here, not at the demo. At 0:11 it was one plain sentence, and this is where it gets its mechanism: *"Reachability over the program graph is the tree-shaker. Nothing rides along on suspenders."* If pushed on fairness: .NET AOT trims, and trimming is real engineering. The difference is direction: subtract from everything, versus never add what is not demanded.

---

### Slide: The machinery under the hull

Four things doing the work nobody sees:

**The PSG, and hyperedges.** Not a tree and not a plain graph. A relation can join more
than two things at once: a value's lifetime, its sharing, its wait-for relationships are
*multi-way* facts, so they are represented as multi-way edges rather than decomposed into
pairs that lose the joint constraint.

> **Say the boundary out loud here.** The **PSG exists** and is what produced both demos.
> The **joint constraint resolution** over the hypergraph (solving those multi-way edges
> together rather than one at a time) **is still in design.** That is the honest line
> between what you are showing and what you are building.

**Nanopass infrastructure.** Many small passes, each with a precisely specified input and
output language, instead of a few large translations. Each pass is small enough to state
what it preserves.

**Witness-oriented, Huet-style lowering.** Lowering proceeds by local rewrites, and each
rewrite carries its **witness**, the evidence that it preserved what it claimed to.
Small passes and carried witnesses are the same design decision viewed from two sides:
a pass small enough to witness is a pass you can prove.

**Proofs at both ends.** Front end *and* middle end. Obligations generated where the
semantics are known and discharged where the structure is still visible, rather than a
verification phase bolted beside the compiler.

> **Speaker note.** Do not teach Huet, nanopass or hypergraphs here: you do not have the
> minutes and this room does not need them. Land one sentence: *"The compiler is a long
> series of small, witnessed rewrites rather than a few big translations. That is the
> only reason a proof can survive the trip."*
>
> Point at the whitepaper for anyone who wants the real treatment.

---

### Slide: The dialects are the semantics

MLIR is a **dialect framework**, not a monolith you build *on*. Which dialects you have
is the substance, not decoration.

| dialect | built by, and for | what I do with it |
| --- | --- | --- |
| **DCont** | Kang et al., **Carnegie Mellon**: WebAssembly stack switching | the sequential strand, on every target |
| **Inet** | **Martín Coll**, Univ. of Buenos Aires: Lafont's interaction combinators as rewrite rules | the pure parallel strand, everywhere |
| **SMT** | **CIRCT**: hardware equivalence checking | an application language's obligations, any target |

**I wrote none of these.** Every one was built by someone else, for a narrower purpose
than I am putting it to.

What *is* mine is the **duality**: that Clef's computation expressions decompose into a
DCont path for sequential effects and an Inet path for the pure parallel fraction. That
decomposition is grounded algebraically: continuations form a **monad**, so the compiler
may fuse and eliminate frames. Interaction nets form a **symmetric monoidal category**, so
it may regroup and reorder freely.

That is the actual pattern, and it is the same one as CIRCT and MLIR-AIE: *someone builds
a dialect for a specific purpose; I use it generally.* The braid is a property of the
lowering, not a library sitting on a shared IR. It is assembled out of other people's
well-made parts.

And it works **because** those authors were disciplined about shared edges. A dialect
built to interlock can be used somewhere its author never needed it to go:

> If the compiler is free to place work on a core, a GPU thread or a Mealy machine, then
> verification tied to one target breaks the moment it uses that freedom. **Obligations
> that travel are the only kind that survive placement.**

> **Speaker note.** This is the slide that makes plank 4 and Act III the same argument.
> Optional and cuttable if you are behind, but if you have the ninety seconds, it is the
> most technically substantive minute in the talk.
>
> Credit, and mean it: *"Lattner built MLIR so its reach would be materially beyond his
> own grasp. That's credible engineering, and it's why there's room in it for dialects he
> never anticipated."* The praise and the claim are the same sentence, which is why this
> lands as generous rather than competitive.
>
> Keep the generalization claim in its safe form: **"the only one I know of."** Never
> upgrade it.
>
> If "not upstream" draws a question, answer it as a **compliment to the stewardship**,
> not as a defence: *"The LLVM Foundation is deliberately conservative about what lands:
> contributions have to cohere with where the project is going. That's a big part of why
> MLIR is worth attaching to at all. Mine encode a concurrency model that isn't settled
> enough to defend in an RFC yet."*
>
> And if you characterize what those dialects need, characterize the **model**, never the
> engineers: *"they only make sense inside a model that has continuations and non-trivial
> parallelism in it."*

---

## The masthead: concurrency

### Slide: The biggest replacement is the one nobody sees

The masthead is what a ship declares itself to be. Clef's is **concurrency**, and this
is where the most was torn out and rebuilt.

Five things were centralized underneath:

| | |
| --- | --- |
| **thunk** | suspended computation as a first-class citizen |
| **lazy** | evaluation that has not happened yet is the normal case |
| **flat closures** | closures without environment chains: cheap to lower, cheap to move |
| **`Incremental<'T>`** | a dependence graph discovered from execution |
| **cold by default** | nothing computes until something downstream demands it |

> **Speaker note.** The flat-closure point has a concrete anchor worth using: *"There is
> an MLIR plugin in this build called `flat-closure-lowering`. That is not a metaphor:
> flat closure conversion is a pass in the pipeline that produced the demo you're about
> to see."*

---

### Slide: Hot and cold

Concurrency has two temperatures, and most languages only give the first one a model.

- **Hot**: push. `Observable`. Events arrive whether or not anyone is ready. The
  producer sets the pace.
- **Cold**: pull. `Incremental<'T>`. Nothing computes until something downstream
  demands a value.

The first incremental system most people ever touched was a **spreadsheet**. Change one
cell, dependents recompute in dependency order, nothing else recalculates. Nobody wrote
a callback. No cell computed twice.

> **Speaker note.** The spreadsheet is the best on-ramp in the talk: everyone in
> the room has used one, and it makes "cold" concrete in five seconds. Use it before any
> vocabulary.

---

### Slide: An inheritance worth claiming

This is ML-family history, and the room should hear that it is not invented here:

- **Acar, Blelloch & Harper, POPL 2002**: adaptive functional programming, in Standard
  ML. Run once, record a dynamic dependence graph, propagate changes through just the
  affected region.
- **Jane Street's Incremental**, in OCaml: hardened into industrial machinery. It
  settled the vocabulary everyone uses: **observe, stabilize, cutoff.**
- **FSharp.Data.Adaptive**: the line continuing into the world we come from.
- **Clef's `Incremental<'T>`**: the same inheritance, made *intrinsic* rather than
  supplied by a package.

> **Speaker note.** Naming this lineage is credibility, not modesty. The people
> most likely to challenge you are the people who know Acar's thesis. Claiming the
> inheritance openly makes you one of them rather than a stranger.

---

### Slide: The projection, or actors already draw this graph

The observation the masthead rests on:

> Read an actor system through Erlang-shaped glasses and you see mailboxes, supervision,
> delivery. Read the **same** system cold and a different structure surfaces.

| actor system | read cold |
| --- | --- |
| actor state | a memoized node value |
| message receipt | an input change |
| the behaviour | the recompute function |
| the web of actor references | **the dependence graph, standing in memory** |

The incremental graph is a **projection** of the actor system onto the demand-and-validity
axis.

> **Speaker note.** Be careful and precise here: it is a projection, not an identity.
> The effectful residue is exactly what incremental computation cannot express, *and it
> is the reason the thing is an actor system rather than a spreadsheet.* Say that, or a
> sharp listener will say it for you.

---

### Slide: Three things the mailbox has no seat for

Because unconditional delivery is the mailbox model, by design:

- **Demand**: nothing in a mailbox records whether anyone observes an actor's output.
  Under the projection, an effect-free actor nobody demands is *never dispatched at all*.
- **Cutoff**: actors forward regardless of whether derived state changed. A cutoff wakes
  no dependents when recomputation produces an unchanged value: **backpressure by equality.**
- **Order**: a stabilization pass dispatches the dirty, demanded fragment in dependency
  order, so a diamond computes once per wave. Mailbox order can compute it twice.

> **Speaker note.** "Backpressure by equality" is the phrase that lands. Let it breathe.

---

### Slide: The rudder

The single best image in the talk. Draw it.

- **Above the water: the handle.** The same one F# gives you. `MailboxProcessor`'s
  shape, spawn/post/reply, computation expressions. Your muscle memory transfers intact.
- **Below the water: the blade.** Nothing like F#'s. The compiler *parts the braid*:
  sequential effects to delimited continuations, the pure parallel fraction to
  interaction nets, then weaves them back.

**The crossings are the compiler's burden, not the developer's.**

> **Speaker note.** This is the sentence that unifies Act II with Act III:
> *"You grab the same handle. What it's connected to is completely different, and that
> difference is what lets the same tiller steer a CPU, a GPU and an FPGA."*

---

### Slide: What did NOT change

| | |
| --- | --- |
| the *shape* of the syntax | ML-family, inference, ADTs |
| the *shape* of the handle | actors, computation expressions |
| the substrate | MLIR |
| **the thesis** | describe the work; let the compiler place it |

Note the word doing the work in the first two rows. **Shape**, not substance.

> **Speaker note.** The closing move of Act II, and it sets up the close:
> *"Every plank got replaced. Above the water I replaced them with planks of the same
> shape, so you'd still know how to sail her. Below the water nothing survived, and the
> masthead was rebuilt entirely. Now, does she float?"*

Straight into Act III.
