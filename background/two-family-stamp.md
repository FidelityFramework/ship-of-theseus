# The two-family stamp: what the demos already prove about the substrate

Written 2026-08-11, for the 15 August keynote. Register: background, you only. This note answers one question: is there a formal stamp connecting the demos at this cadence point to the substrate the research wave is hardening, deliverable as a nod without disclosing the wave. There is. It is already true of the artifacts as they stand, and it costs one sentence plus one optional clause.

---

## The stamp, stated

Every proof obligation HelloProof discharges lives in one of two decidable families, and the demo prints their names on screen: QF_LIA and QF_BV. Those are not two arbitrary solver settings. They are the discharge theories of the two constraint families the whole substrate runs on.

- **The group family**: annotations with inverses. Dimensional exponents, Kennedy's free abelian group. Constraints cancel; inference is unification by normal form; a single most general answer exists. Discharge: QF_LIA.
- **The lattice family**: annotations without inverses. Width from analyzed range, escape class, capability, target reachability. Constraints accumulate; inference is directed propagation to a least fixed point, joins followed by an ordering check. Discharge: QF_BV and finite sorts.

HelloArty's three inferences (width from a modulus, machine classification, combinational depth against the clock budget) are the lattice family running on stage. The units system is the group family. HelloProof is both families discharging under their own names, twice, across the design-time/build-time seam, with certificates. So the demos are not illustrations of the substrate; they are the substrate, exercised end to end at hello-world scale.

The unpublished half, which the nod points at and does not open: the corrected foundation under revision establishes that these two families, plus one declaration made once per algebra, are sufficient carriers for the geometric program. Nothing new has to be invented for the geometry to be decidable. That is the stamp: this cadence point already runs the entire constraint architecture the voyage is heading toward.

---

## The graded sentences

Green, say plainly (after the HelloProof beat, or wherever the obligations are on screen):

> "Notice the two logics on screen. Everything this compiler proves discharges into one of two families: constraints that cancel, solved like integer linear algebra, and constraints that accumulate, solved as joins over bit-level facts. Two families, two independent queries. That is the whole architecture."

Green, optional (the HelloArty width moment):

> "The 29 bits came from a range, not from a declaration. Width is the same species of fact as escape and lifetime: it accumulates, joins, and settles."

Amber, the nod (one clause in the close, beside the sanctioned negative-cost sentence; the hedge is the tense):

> "And the geometry this ship is sailing toward decomposes into exactly those same two families, plus one declaration. That claim is in revision right now, which is why it is next year's talk."

Red, unchanged from the standing rules: do not name parity, blade support, signature, grade, Smith normal form, mask widths, or the six-paper revision. The geometric-algebra-thread rule stands: Cayley and grade material stays off slides.

---

## Q&A depth ladder

**Level 1, anyone:** "Things with inverses unify; F# units of measure were the first instance. Things without inverses accumulate; escape analysis was the second. The compiler keeps the two separate and pays for them separately."

**Level 2, a compiler person:** normal-form unification on the group side, least-fixed-point propagation on the lattice side, and the two discharge queries range over disjoint variable sets, so no combination theory is needed and the cost is additive.

**Level 3, the person who corners you afterward:** the hallway paragraph in `geometric-algebra-thread.md` stands as written. You may add one sentence: the open question is which family each geometric fact falls into, and the answer is the paper under revision.

---

## The horizon line, and what the De Casteljau array is

For clarity, since the term is easy to confuse with the shipped demo: the De Casteljau systolic array is not the LED demonstration. HelloArty as shipped is the breathing-LED Mealy machine with inferred widths. The De Casteljau array is the proposed successor cadence point (fabric-inference note 08, open question 3), currently unbuilt: evaluate a cubic Bezier curve by De Casteljau's recursion, repeated linear interpolations reducing n points to n-1 to n-2 down to 1, laid out spatially as a triangle of multiply-add elements on the Arty.

Not to be confused with ThreeBody's close-encounter component. The FpgaBPosit actor in ThreeBody is the opposite end of the representation-selection doctrine: the near-pass force law needs b-posit with the quire precisely because the subtraction of nearly equal coordinates cancels catastrophically near the singularity, the range cannot be bounded from below, and exact accumulation is the whole point. The De Casteljau array is the other corner: every intermediate is hull-bounded, so narrow fixed-point widths are provable and no dynamic range is provisioned. Two FPGA workloads, the two extreme answers of one selection function, and that contrast is itself a talking point if both ever share a stage: range decides representation.

Two properties make it the right next demo. First, every intermediate value is a convex combination of the control points, so every value is bounded by the input hull, every fixed-point width is provable before synthesis, and width inference has nothing to grow. Second, it is the inversion story in miniature: De Casteljau is the expensive form on a CPU, order n-squared lerps against the power basis's cached coefficients, and the natural form on a fabric, because the lerps are laid out in space instead of time. It would be the first demo where the representation and the machine are co-derived, the placement thesis at small scale, one step past HelloArty's fixed computation on inferred widths.

If the clause is used at all, it belongs in Act III beside HelloArty as the next board demo, not in the close; the close belongs to ThreeBody, and a curves line there would blur the two:

> "The next board demo draws curves whose datapath widths are provable before synthesis, because every intermediate step is a convex combination. The form a CPU calls expensive is the form a fabric calls free."

Do not build it this week. It is a one-slide horizon or a hallway sentence, and it keeps.
