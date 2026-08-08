# Universal numbers and the certification barrier — testing the thesis

**Researched 5 August 2026.** You asked me to test this rather than confirm it. One half
holds strongly. The other half is, I think, **inverted** — and correcting it gives you a
better claim than the one you started with.

---

## The thesis as stated

> Universal numbers in C/C++ have been avoided in aerospace, despite greater precision,
> because of (1) tractability in producing proofs/substantiation of validity, and (2) the
> lack of clear accumulation practices such as the quire.

---

## Part 0 — first, interrogate the premise itself

You picked this up from another agent's claim that **C++ developers in aerospace don't use
the unum library.** That claim is almost certainly true, and it is the *inference* from it
that needs care.

**"They don't use it" is not the same as "they avoided it."** Avoidance implies an
evaluation that concluded against. As far as I can find, no such evaluation ever happened
— there is no posit/DO-178C literature at all, not even rejected proposals. Building a
thesis on *avoidance* imputes a decision that was never made, and an aerospace engineer in
the room will say so: *"we didn't avoid posits, we've never had a reason to consider them
— there's no qualified compiler."*

That is a mild hit, easily avoided, and the accurate version is just as useful to you:

| ❌ inherited framing | ✅ defensible framing |
| --- | --- |
| "aerospace avoided posits because of proofs and accumulation" | "posits have never reached the point of evaluation in aerospace, and here is what would have to exist first" |

**And there is a second barrier hiding inside the premise that has nothing to do with
arithmetic.** The reference C++ posit implementation (Stillwater's *Universal*) is a
heavily template-metaprogrammed library. Flight-software coding standards — MISRA C++,
JSF++, AUTOSAR C++14 — restrict exactly that: deep template instantiation, exceptions,
dynamic allocation, anything that degrades static analyzability and predictable code size.

> So a flight-software team could not adopt that library **even if posits were already
> certified**, because its C++ idiom is disqualifying before the arithmetic is discussed.

That is worth knowing because it separates two failures people conflate: *the number
system* has no certification path, and *the available implementation* has no admissible
form. Your framework is affected by the first and immune to the second — Clef emits no
templates, no exceptions, no dynamic allocation in that path.

---

## Part 1 — the proof/substantiation barrier: **confirmed, and probably dominant**

This is right, and it is worse than "hard." It is a **missing dependency**.

The IEEE-754 verification substrate is forty years deep and load-bearing:

| artifact | what it gives certification |
| --- | --- |
| **Flocq** (Coq) | the reference formalization of IEEE-754; executable definitions proven to match the round-to-nearest-of-the-real specification |
| **FloatSpec** (Lean) | Flocq being ported forward, so the lineage continues |
| **CompCert's FP support** | formally verified compilation *of* IEEE-754 arithmetic — Leroy's papers are the precedent your own regulatory survey leans on |
| **Gappa, Astrée, Polyspace, Frama-C** | static analyzers whose abstract domains *are* IEEE-754 semantics |
| the literature | an entire monograph — *Computer Arithmetic and Formal Proofs* — on verifying FP algorithms in Coq |

**Nothing comparable exists for posits.** And note where the formalization energy for
*new* formats is actually going: [FLoPS](https://arxiv.org/pdf/2602.15965) formalizes
**IEEE P3109** — the machine-learning arithmetic formats — in Lean. New-format proof work
is happening; it is going to ML, not to posits and not toward certification.

**Why that is decisive rather than merely inconvenient.** To certify a posit computation
under DO-178C you cannot simply argue the numerics are better. You would have to first
supply the substrate: a formalization, a verified compilation path, and static analyzers
that model the semantics. Every one of those is a multi-year, multi-party effort, and
none of them is a differentiator anyone gets paid for. **The barrier is not conservatism.
It is that the tools a reviewer expects to see do not exist.**

> A supporting negative result: searching for posit arithmetic against DO-178C returns
> *nothing*. Not scepticism, not rejected proposals — an empty set. The conversation has
> not happened.

---

## Part 2 — the accumulation barrier: **this is backwards**

Here is where I would push back, and it matters because the corrected version is stronger.

**The quire is not a missing practice. It is a forty-year-old practice that IEEE declined
to make mandatory.**

- **Ulrich Kulisch** has advocated the exact dot product since the 1970s–80s. This
  predates posits by decades.
- Kulisch & Snyder specified a **4288-bit accumulator** for the exact dot product of
  binary64 vectors — for *IEEE floats*, not posits.
- The IFIP Working Group on Numerical Software formally asked IEEE 754R to specify an
  exact multiply-accumulate for double precision.
- Reproducible-summation work (binned accumulators, order-independent summation) is built
  **on a subset of IEEE-754**, and IEEE 754-2019 added augmented operations aimed at the
  same problem.
- And the load-bearing detail: **the posit32 quire costs the same as a 32-bit float
  Kulisch accumulator.** The quire is not a posit invention. It is a Kulisch accumulator
  that the posit standard made *compulsory*.

So the accurate claim is not *"IEEE lacks accumulation practice and posits supply it."* It is:

> **Exact accumulation has been available to IEEE floats for forty years and was never
> made mandatory. The posit standard made it part of the format contract. The difference
> is governance, not mathematics.**

**Why the corrected version is better for you.** The original claim is falsifiable by any
numerical-analysis specialist in the room — and aerospace has them. The corrected one is
not, it credits Kulisch properly, and it makes a sharper point: what posits fixed was not
a mathematical gap but an *optionality* problem. Optional exactness does not get used;
mandatory exactness does.

---

## Part 3 — the barriers the thesis does not name, which may be larger

Testing a thesis means looking for what it omits. Four things, roughly in order of how
often they actually decide the question:

**1. Heritage and reuse.** Aerospace re-flies previously-certified software. Changing the
number system invalidates heritage across the whole stack. This is usually the *economic*
argument that ends the discussion before any technical one begins.

**2. No qualified hardware.** Flight computers use qualified parts — PowerPC, ARM,
LEON/SPARC — with IEEE-754 FPUs in silicon. Posits mean either software emulation (slower,
and *more code to certify*, which is the wrong direction under DO-178C) or custom silicon
under DO-254.

**3. No qualified toolchain.** DO-330 tool qualification for a posit compiler or library
does not exist. Qualifying one is a programme, not a task.

**4. Standard maturity.** Posit Standard 2022 against IEEE-754's 1985/2008/2019 lineage.
Certification authorities want stable standards with errata history and multiple
independent implementations. Four years is not long enough, and that is a reasonable
position rather than an obstructive one.

---

## Part 4 — what this means for how you pitch ThreeBody to that room

**Do not lead with "posits are better."** In a room of people who certify flight software,
that sentence activates every objection above simultaneously, and they are all correct.

The move that works is the one your own regulatory survey already identifies, applied one
level down. **CompCert did not ask aviation to stop using C.** It supplied verified
compilation of the C they already had. That is why it got certification credit.

Your equivalent is not mandatory posits. It is:

> **Representation is selected at compile time from analyzed range, and the evidence for
> the selection is generated by the compiler.**

Which means the framework can choose:

| when the target is… | it selects | and the audience objection is… |
| --- | --- | --- |
| certifiable today | **fixed-point** | *none* — this is current practice |
| bound to the existing toolchain | **IEEE-754** | *none* — Flocq/Astrée still apply |
| a substrate you control (FPGA, NPU) | **posit + quire** | not a certification path yet, and you say so |

**You already demonstrate the first row.** HelloWayland's renderer is entirely fixed-point
— no floats, no libm — and that is not an aesthetic choice to a flight-software audience.
It is the arithmetic they already trust, produced with inference rather than by hand.

That reframes the pitch from *"adopt a new number system"* (a demand, easily refused) to
*"the compiler derives your representation from range and shows its work"* (an offer, and
one that pays off on the arithmetic they are already allowed to use).

---

## Part 5 — the honest positioning of the quire, for that room

Say it as a **governance** point and a **future-substrate** point, never as a certification
claim:

> *"The quire isn't new — Kulisch has argued for the exact dot product since before I was
> writing software, and a posit32 quire costs about what a 32-bit Kulisch accumulator
> costs. What posits changed is that it stopped being optional. Optional exactness doesn't
> get used. That matters more on a substrate I control — an FPGA, an accelerator — than on
> a qualified flight processor, and I'd be lying if I said there was a certification path
> for it today."*

That sentence is unattackable, it credits the actual lineage, it names its own limits, and
it leaves the door open on exactly the substrates where you *do* have freedom — which is
where ThreeBody lives anyway.

**Keep the ThreeBody softening claim separate from all of this.** *"Softening is wrong for
point-mass exactness"* is a **demonstration** claim to a simulation audience. *"Here is a
certification path for novel arithmetic"* is a **regulatory** claim to a different
audience with a much heavier burden. Mixing them lets a sceptic discount the first using
the weaknesses of the second.

---

## Part 6 — the Gustafson hat-tip, calibrated

Genuine, specific, and bounded:

> *"The b-posit bounded-regime pathway and the quire work here follow John Gustafson's
> arithmetic directly, and he's given me guidance on it."*

Do not extend it into an endorsement of the framework, and do not let the association do
argumentative work. The room will respect the credit and resent the borrowing.

---

## Sources

- [FLoPS: P3109 floating-point representations in Lean](https://arxiv.org/pdf/2602.15965) — where new-format formalization is actually going
- [Kulisch & Snyder, *The Exact Dot Product*](https://grouper.ieee.org/groups/1788/email/pdf7OYfgSd9H4.pdf) — the 4288-bit accumulator, and the IFIP request to IEEE
- [Leroy et al., *A Formally-Verified C Compiler Supporting Floating-Point Arithmetic*](https://xavierleroy.org/publi/fp-compcert-arith13.pdf) — the CompCert precedent
- [Flocq](https://www.researchgate.net/publication/47800156_Flocq_A_Unified_Library_for_Proving_Floating-Point_Algorithms_in_Coq) — the IEEE-754 reference formalization
- [A Reproducible Accurate Summation Algorithm for HPC](https://www-pequan.lip6.fr/~graillat/papers/SIAMEX14.pdf) — IEEE-side reproducible accumulation
- [Design-space exploration for the Kulisch accumulator](https://www.semanticscholar.org/paper/Design-space-exploration-for-the-Kulisch-Uguen-Dinechin/e41231c05c60b4ce9b3e72326d944f262adfef6c) — quire/accumulator cost equivalence
- Your own `arxiv-papers/research/clinical/regulatory-survey.md` — the DO-333/CompCert precedent and the IEC 62304 / EU AI Act windows
