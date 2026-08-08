# The Crib Sheet

Formal methods has a focused vocabulary that reads as more indirect than the ideas underneath it. This entry defines the terms these chapters use and unpacks concepts that trip up early readers.

## Why "unsat" is good news

Every obligation here is proved by contradiction, the oldest move in mathematics: assume the opposite of what you want, then show the assumption cannot stand. The toolchain states each fact, asserts its negation, and has cvc5 search for any assignment of values that would make the negation true. `unsat`, short for unsatisfiable, is the solver reporting that no such assignment exists anywhere in the space, which proves the original fact outright. The same reasoning closed the classic proofs of antiquity: assume √2 is a fraction, derive the impossibility, conclude. Here a machine runs the pattern in microseconds.

In the case of using negation, a verdict of `sat` would be the alarming one. It would emerge with a counterexample: a concrete scenario in which the fact fails, as specific and actionable as a failing test. The demo output is therefore read green on `unsat`, and a red `sat` would come with the evidence attached.

## The terms, in the order the chapters use them

- **Obligation.** A small stated fact the toolchain is required to prove. Each one has a name (`storage_hello`), a birthplace in the source or the build artifacts, and a verdict. Nothing rides on trust.
- **Discharge.** The act of proving an obligation. "The obligation was discharged" means the proof succeeded.
- **SMT solver.** The letters stand for satisfiability modulo theories, and the name unpacks into two plain questions. Could this statement ever be true? That is satisfiability, the same sat and unsat as above. True by what rules? That is the theories: the solver arrives already knowing the rules of ordinary arithmetic and of fixed-width machine numbers, so it can judge claims about sizes, sums, and comparisons directly. Hand it "some byte count between 1 and 1024 makes the copy exceed its buffer" and it reports that no such count exists. Distinct from the optimization solvers of the MIP world (SCIP and its relatives): no objective function, no search for a best answer, a yes or no with evidence.
- **Decidable, decision procedure.** A class of questions guaranteed to receive an answer, and the algorithm that always delivers one. The obligations were designed to stay inside such classes, which is why the checks finish in microseconds.
- **QF_LIA, QF_BV.** The two question dialects used here. The names decode as quantifier-free linear integer arithmetic (ordinary whole-number sums and comparisons) and quantifier-free bit-vectors (the same over fixed-width machine integers). Both are decidable.
- **Premise, and proofs "for all".** A query can contain a symbolic variable constrained by premises, the way `read_copy_bound` constrains `r` to the range 1 through 1024. One `unsat` then covers every value in the range at once, with no enumeration.
- **Certificate, proof object.** The worked derivation behind a verdict, step by step, checkable by an independent program much smaller than the solver. Committed here under [`../targets/certs/`](../targets/certs/).
- **CWE.** The Common Weakness Enumeration, a public catalog of software weakness classes maintained by MITRE. Each obligation's ledger entry carries the CWE ids it bears on, so security reviewers can pivot the proofs by the vocabulary their assessments already use. [Chapter 7](07-the-compliance-view.md) does the pivot.
- **Lemma.** A proved statement, usually small, usually in service of a larger one. [`MemoryMap.v`](../targets/rocq/MemoryMap.v) is a file of lemmas about this binary's memory map.
- **Proof assistant, Rocq, kernel.** A program in which proofs are written so a machine can check every step. The kernel is its deliberately small core, and every accepted proof passes through it. [Chapter 6](06-the-trusted-base.md) explains why small matters there.
- **Sound.** Never reports a false verdict: when the solver says an obligation holds, it holds.
- **Complete.** Never fails to reach a verdict: every question in these fragments gets an answer. Together with soundness, a stronger promise than most tooling can make.
- **Trusted base.** The components you are relying on without proof. The name gets read backward constantly. "Trusted" sounds like an endorsement, and it means the opposite: a component sits in the trusted base because nothing checks it. The engineering goal is always to make the list shorter and its members smaller. A proof concentrates trust rather than eliminating it, into few enough places that each can be examined, and [Chapter 6](06-the-trusted-base.md) is that inventory for this repository.

That is the vocabulary in full. The seven chapters use it without further ceremony.
