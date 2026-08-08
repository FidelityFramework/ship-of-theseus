# Competitive landscape — candid

**Researched 5 August 2026.** Everything here is dated on purpose. Re-check before the
talk; this field moves and a stale claim is worse than no claim.

This is the between-us document. The public version of every conclusion here is softer.

---

## The claim that started this, and why it failed

Draft claim:

> *"There's not another framework that can put the exact same code on CPU or GPU
> directly from the same code base **using MLIR**."*

**Verdict: retire it.** The qualifier is the problem. MLIR is precisely where the
competition lives, so restricting to it does not narrow the field — it selects for the
best-funded rivals. A skeptic hears "we're the only X, if you restrict to the category
we drew around ourselves," and once they hear that, everything else you say is discounted.

---

## The counterexamples, ranked by likelihood of being raised

### 1. Mojo — the serious one

Built on MLIR from the ground up, explicitly to target CPU/GPU/accelerators from one
codebase. There is a peer-reviewed SC'25 workshop paper titled
["Mojo: MLIR-Based Performance-Portable HPC Science Kernels on GPUs"](https://arxiv.org/pdf/2509.21039).
If one person in an aerospace/HPC room knows one MLIR language, it is this one.

**But the "two DSLs" critique holds, and it is now evidenced rather than asserted.**
Current Mojo GPU code requires:

```mojo
from gpu.host import DeviceContext

fn kernel():
    print("hello from the GPU")

with DeviceContext() as ctx:
    ctx.enqueue_function[kernel](grid_dim=1, block_dim=1)
    ctx.synchronize()
```

An explicit device context, an explicit launch with grid/block dims, and kernel bodies
written in GPU-shaped constructs. **The differentiation is hand-written in source.**

**Corporate situation as of now:** Qualcomm closed the Modular acquisition **29 July 2026**
(~$4B, all-stock). Chris Lattner is EVP of advanced AI software and platforms at
Qualcomm. Mojo, MAX and Modular Cloud continue as products. Compiler targeted to go
open source at 1.0, summer 2026.

> **The strongest point you have here is not technical, it is historical.** Mojo launched
> as a **superset of Python** — take your Python, make it fast. That claim is gone. It is
> now a Python-*family* language whose headline use is GPU kernels, with CPython interop
> rather than compatibility. Your 2023 post predicted exactly this: *"Working past that
> may take not just years of engineering but a re-tooling of the project's goals."*

### 2. Flang + OpenMP offload — the one that hurts more

Flang is MLIR-native (FIR dialect). OpenMP `target` offload puts the same Fortran source
on CPU and GPU. Worse for the FPGA differentiator: there is now
[an MLIR pipeline offloading Fortran to **FPGAs** via OpenMP](https://arxiv.org/abs/2511.08713)
(SC'25), combining the MLIR OpenMP dialect with an HLS dialect.

**So "one MLIR frontend spanning CPU, GPU and FPGA" already exists in the literature.**
Do not claim that span as unique. Claim the *absence of directives* — OpenMP requires
annotating the code; HelloArty does not.

### 3. Julia

Reactant.jl lowers Julia to MLIR/StableHLO for CPU/GPU/TPU. KernelAbstractions.jl +
CUDA.jl/AMDGPU.jl is the older, non-MLIR multi-target story. General-purpose language,
real multi-target. Less likely to be raised in this room but a fair counterexample.

### 4. The performance-portability C++ family

SYCL/AdaptiveCpp, Kokkos, RAJA, Alpaka. **Not MLIR**, but they absolutely do
"index-parameterized function dispatched to CPU or GPU." This is the standard HPC
pattern and has been for a decade.

> **Do not claim index-parameterized dispatch as novel.** It isn't. Kokkos has done it
> for years. Claim that *the program around the kernel is also in the language.*

### 5. Named but dismissible

Triton (MLIR, GPU-focused), IREE, XLA/StableHLO, torch-mlir, Polygeist, ClangIR. All
MLIR, none general-purpose languages. Someone will say one of them; thirty seconds to
dismiss, so have the sentence ready: *"Those are compilers for a domain, not
general-purpose languages — you can't write a Wayland client in Triton."*

---

## Rust — do not attack on MLIR grounds

`rustc` lowers through LLVM directly. No mainline MLIR path. Its GPU story (rust-gpu →
SPIR-V, Rust CUDA) is not MLIR either. **"Unlike Rust, we use MLIR" is a category error**
and invites "Rust never claimed to."

The critique that *does* work is yours already: **fearless concurrency is half-earned.**
The borrow checker proves memory properties and says nothing about progress. A Rust
program can pass every check and deadlock.

**Fresh as of 4 August 2026:**
[Polonius Alpha is enabled on nightly](https://blog.rust-lang.org/2026/08/04/enabling-polonius-alpha-on-nightly/),
stabilization targeted later this year. Two things follow:

- **The gift.** Polonius is a *liveness*-based reformulation of borrow checking — it
  tracks liveness of origins. That is **dataflow** liveness. It has nothing to do with
  progress, starvation freedom or deadlock freedom. Rust's next-generation borrow checker
  adopts the very word while addressing none of the properties "fearless concurrency"
  implies.
- **The defence.** Someone will say the new borrow checker fixes your complaint. It does
  not. Polonius resolves NLL problem case #3 and lending iterators — precision *within*
  the function-local frame. It does **not** make the analysis interprocedural. Alice
  Ryhl's "just looking at a single function" limit, which your whole argument rests on,
  is untouched.

Also note: **Rust is your honest peer on "no runtime."** Do not spend that claim against
Rust. It holds against .NET, CPython and Mojo's device path.

---

## Python — where you are safest, and where to reframe

`pondering-python.md` (2022) argues metadata loss through ONNX/PyTorch. Real, but narrow,
and it invites a fight with people who know that pipeline better than either of us.

**The stronger frame is the one you use privately: Python is a coordination layer over
someone else's C++.** Every acceleration story — Numba, CuPy, JAX, Triton,
torch.compile — works by *leaving the language*: a decorator, a separate compiler, a
kernel in a sublanguage. Same hand-written differentiation you indict in Mojo, one level
worse, because the fast path is not even the same language.

And note: **nobody claims CPython puts the same code on CPU and GPU.** You do not have to
argue this one. Be generous about Python's reach and move on — punching at Python reads
as insecurity in a room that mostly writes it.

---

## The divergence is INSIDE MLIR, not above it

**Correction to an earlier framing in this file.** "Same scaffold, different thing built
on top" is too generous to the comparison and it undersells you. MLIR is not a monolith
you build *on*. It is a **dialect framework**, and the dialects are where the semantics
live. Saying two projects "both use MLIR" is close to saying two programs both use text
files.

The divergence starts at the dialect level:

**DCont and Inet are not mine.** Proper attribution, from your own papers:

- **DCont** — Kang et al. (2025), Carnegie Mellon University. Delimited continuations as
  first-class MLIR operations, targeting WebAssembly's emerging stack-switching primitives.
- **Inet** — Martín Coll (2025), University of Buenos Aires. MLIR Open Design Meeting,
  April 2025. Implements Lafont's three Symmetric Interaction Combinators — Erase,
  Construct, Duplicate (Lafont 1990, POPL) — as ops with declarative rewrite rules.

What *is* yours is the **duality**: that Clef computation expressions decompose into a
DCont path for sequential effectful work and an Inet path for the pure parallel fraction,
each grounded in its own algebra (monad; symmetric monoidal category). Dialects theirs,
decomposition yours. Keep that line crisp — it is both more accurate and more defensible
than an authorship claim over the dialects.

**The SMT dialect is being used for a third purpose.** Be precise here, because there is a
paper that will catch an overclaim:

| use | who | status |
| --- | --- | --- |
| Hardware LEC / BMC (`circt-lec`, `circt-bmc`) | CIRCT — where the dialect originated | its reason for existing |
| Compiler self-verification — Alive-style translation validation, verifying canonicalizations and dataflow transfer functions | the MLIR verification community (PLDI'25, Regehr et al.) | active, and real |
| **Carrying an application language's own obligations through lowering and discharging them there** | **us** | the part I have not seen elsewhere |

That third row is the claim. Not "nobody uses the SMT dialect" — people do. But hardware
equivalence checking and compiler self-verification are both about *the compiler or the
circuit*. Carrying a user program's liveness and interval obligations down through the
pipeline and discharging them at the level where the structure is still visible is a
different thing from either.

### And the generalization is the actual claim

Sharper still, and this is the form to use:

> *"I'm the only one I know of generalizing SMT in MLIR for any and all targets."*

Note what makes that safe: **"the only one I know of."** Keep it exactly that way. It is
true, it is unattackable, and if someone corrects you, you have learned something instead
of lost the room.

And notice what makes it *substantive* rather than a boast — it is not an independent
claim, it is **forced by the thesis**:

> If the compiler is free to place work anywhere — a CPU core, a GPU thread, a Mealy
> machine on an FPGA — then a verification story tied to one target breaks the moment the
> compiler exercises that freedom. **Target-agnostic obligations are not a nice extra.
> They are the only kind that survive placement.**

That is why CIRCT's use is hardware-shaped and the PLDI'25 use is compiler-shaped: both
have a fixed target in mind. Neither needs the obligation to travel, because in neither
case does the work move.

Use that connection out loud. It converts "I use SMT unusually" into "the thesis requires
it," which is a much better sentence and it ties Act II's proofs-in-band plank directly to
Act III's three substrates.

> **Say this, not that.** ❌ *"The only people looking at the SMT dialect are FPGA folks."*
> ✅ *"That dialect came out of CIRCT for hardware equivalence checking, and the compiler
> people use it for translation validation. Using it to discharge an application
> language's own obligations is a third thing, and it's where we are."*

### The DCont/INet point — the substance is fair, the phrasing is the whole risk

Revised from an earlier note in this file, which was too blunt in dismissing it.

**The technical claim is defensible.** Mojo's parallelism story is data-parallel work
expressed in imperative terms — SIMD, vectorization, kernel launches over independent
elements. Delimited continuations are not in that model, and interaction nets are exotic
almost everywhere. A language whose concurrency vocabulary is "run these N independent
things" has **no slot** for a dialect encoding suspended computation and net rewriting.
That is a statement about a design's shape, and it is fair.

**What is not fair is the version about people.** Modular has exceptional PL people;
Lattner has forgotten more about continuations than most of us will learn. "They wouldn't
know what to do with it" is a sentence about *them*. "Their model has no place for it" is
a sentence about *the design*. Identical technical content, opposite reception.

| ❌ do not say | ✅ say |
| --- | --- |
| "Modular devs wouldn't know what to do with these" | "Those dialects only make sense inside a model that has continuations and non-trivial parallelism in it" |
| "They only do embarrassingly parallel" | "Their parallelism is the kind you can write imperatively — independent work over elements. Ours has to carry suspension and rejoining" |

You lose nothing by making the swap and you keep the entire argument.

### On not being upstreamed — this is a compliment to LLVM, not a weakness of yours

Get this framing right, because the defensive version undersells everyone.

The LLVM Foundation has deliberately **tamped down on aggressive upstreaming**, requiring
that contributions cohere with LLVM and MLIR's larger goals rather than accumulating
dialects because someone wrote them. That is good stewardship of shared infrastructure,
and it is a large part of why MLIR is still worth attaching to at all.

So "not upstreamed" is not rejection and not immaturity. It is the system working:

> *"Those dialects aren't upstream, and I'd argue that's the ecosystem behaving well. The
> LLVM Foundation is conservative about what lands, and they should be — coherence is
> what makes the thing worth building on. Mine encode a concurrency model that isn't
> settled enough to defend in an RFC yet. When it is, that's a conversation I'd want to
> have."*

That answer is confident, generous to the governance, and honest about maturity — and it
converts a perceived weakness into evidence you understand how shared infrastructure
survives.

### The real point underneath it: institutional memory

Worth stating properly, because it is a stronger argument than "they're conservative and
that's good."

Twenty years of hard-won lessons about running this project are **retained inside the
organization** rather than having walked out the door with any one person. That
continuity is plausibly what steadied things after an earlier, looser period — when the
bar for landing contributions was low enough that coherence was genuinely at risk, and
the framework's long-term viability with it.

That is the compliment worth paying, and it is a real one:

> *"The conservatism about what lands upstream isn't bureaucracy. It's an organization
> that learned something expensive during a looser period and kept the lesson. Frameworks
> that don't learn that lesson accumulate dialects until nobody can reason about the
> whole, and then they stop being worth building on."*

**Two notes on delivering it:**

1. **You do not need to name who holds the office.** The argument is about retained
   judgment, not about any individual, and it lands fully without a personnel detail —
   which from a stage would only invite a reading you did not intend.
2. **It is a claim about someone else's institutional history.** Frame it as your read,
   generously. *"From the outside it looks like…"* costs you nothing and keeps you off the
   hook if someone who was there remembers it differently. The version to avoid is
   anything that sounds like *"they nearly wrecked it"* — that invites a correction from a
   person with standing to make it, over a point you do not need to win.

---

## What survives scrutiny

In descending order of safety:

1. **The demonstration.** One function, two artifacts, no annotation. Indisputable.
2. **The whole program is in the language.** No host language, no interpreter, no CLR, no
   GC. This is the strongest claim you have and the least contested.
3. **Multi-paradigm without dialect switching.** Imperative loops, no `def`/`fn`, no
   device context, no pragma.
4. **The span** CPU + GPU + FPGA from one frontend with no directives. Strong, but
   caveat the Flang/HLS paper.
5. **ML-family, no runtime, natively compiled to both.** Probably true; Futhark is the
   nearest neighbour and is an array DSL, not a general-purpose language. Say "I don't
   know of another," never "there is no other."

---

## The framing device that makes all of this safe

Your own instinct, and it is right:

> *"As of my reading of their work at this date…"*

Make it a habit rather than a hedge. It signals that you track the field, it is honest,
and it converts a correcting expert into a collaborator instead of an adversary.

And prefer **"I don't know of another X"** to **"there is no other X."** The first is
unattackable and true. The second is a bet you do not need to make.
