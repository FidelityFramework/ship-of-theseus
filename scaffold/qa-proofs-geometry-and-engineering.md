# Adversarial Q&A on proofs and geometry

Prepared 14 October 2026. A new rehearsal round following the August Ship of Theseus presentation and the October papers by John Urschel and by Jacek Karwowski, Frank Nielsen and Sam Staton.

The engineering proposition is that retained mathematical structure can justify smaller representations, better informed numerical decisions and reusable evidence when software changes. ADM makes that proposition concrete through model construction and training. The new papers strengthen particular parts of the argument; the resulting training system and its economics still need their own experiments.

Each question has two registers. **Software engineering** starts with a spoken answer for someone who has heard the talk and not read the papers: it leads with the yes or the no, or echoes the question, and reaches for a comparison the room already knows. The follow-up supplies the detail. **PLT** states the sharper mathematical claim, hypotheses or counterexample for a programming-language theory audience. Rehearse the first sentence of the engineering answer; use the PLT answer to defend the exact construction. The source notes at the end distinguish published results, the current Clef manuscript constructions, and proposed implementations. Earlier rehearsal material remains in [the original Q&A](qa-preparation.md) and [the verification Q&A](qa-bottom-up-verification.md).

For a short rehearsal, take questions **1, 2, 9, 12, 16, 20, 23, 26, 29, 31, 41 and 48**. For a hostile technical rehearsal, add **10, 14, 18, 25, 33, 35, 39 and 50**.

| Questions | Audience concern |
| --- | --- |
| 1–8 | Why the language foundations matter |
| 9–15 | What Urschel and Karwowski actually contribute |
| 16–25 | ADM, training cost and runtime evidence |
| 26–33 | Compilation, concurrency, FFI and hardware |
| 34–37 | Quantum computation |
| 38–44 | Cryptography, zero knowledge and credentials |
| 45–50 | Astrodynamics, automotive, medical and assurance |
| 51–52 | The hardest objection and the next experiment |

## Language foundations in engineering terms

### 1. Why should I care about two mathematics papers when I have software to ship?

**Software engineering**

> You should care because each paper takes a decision engineers currently make by instinct and gives it a rule you can check. The solver you pick for a linear system and the optimizer you pick for a training run are folklore today: someone tried it on their problem and it worked. Urschel says when a random rotation keeps an elimination from blowing up, and gives the number. Karwowski says how to measure the size of a change to a program that makes random choices, in a way that composes the way the program does. Clef's job is to carry rules like those into the compiler so they apply to the code that actually runs, not just to the paper.

**If pressed:** A useful result becomes a contract with inputs, assumptions, a conclusion and a failure policy. For example: which sampler and solver justify a numerical bound, which model revision a training metric describes, and which target arithmetic preserves the needed accuracy. That is an engineering interface a library can expose. It does not require every application developer to reconstruct the theorem.

**PLT**

The contribution is a pair of reusable judgments with different semantic domains. Urschel bounds a random variable describing elimination growth under a specified matrix law or preconditioning experiment. Karwowski supplies a contravariant affine action on metrics, with $\mathcal A_{G\circ F}=\mathcal A_F\circ\mathcal A_G$, for an admitted probabilistic program presentation. Neither theorem establishes Clef's compiler preservation relation. The proposed contribution is to instantiate these judgments at identified operations, retain their premises and transport the resulting evidence through realization. A numerical or geometric theorem becomes applicable to execution only after that semantic bridge is supplied.

### 2. Clef is in a two-category? What does that mean, and why should I care?

**Software engineering**

> It means we keep two kinds of plumbing separate: how computations connect to each other, and how one implementation gets swapped for another. Every language has the first kind: functions compose, you pipe a worker to a channel. Almost none has the second. In Rust you swap a crate and re-run the tests; in Python you swap a module and hope. The two-category gives the swap itself a composition rule, so if I replace a worker and then replace the channel it talks to, I know how those two justifications combine. You should care because replacing a component without re-verifying the whole program is the entire economic argument.

**If pressed:** In the coexponential paper's construction, interfaces are objects, typed paths of operations are 1-cells, and contextual refinements are 2-cells. A refinement says the replacement's permitted observable behavior is contained in the original contract's behavior in every admitted context. This supports component replacement under fixed assumptions. Probability, geometry and completion require their additional judgments; a set of possible traces alone does not establish them. See [C, §10.2](#clef-manuscripts).

**PLT**

Fix an interpretation $\Gamma$, interfaces and well-typed contexts closed under plugging. Objects are interfaces; 1-cells are finite typed paths, composed by concatenation. A 2-cell $f\Rightarrow f'$ exists precisely when $\operatorname{Obs}_\Gamma(K[f'])\subseteq\operatorname{Obs}_\Gamma(K[f])$ for every admitted $K$. Inclusion supplies vertical composition; closure under plugging supplies horizontal composition. This is a strict, locally preordered two-category: parallel 1-cells have at most one comparison cell. The compiler's particular derivations are additional evidence, not distinct 2-cells in this construction. The interchange law therefore does not establish equality of retained proof terms.

### 3. Does the two mean two dimensions, two execution stages, or two computers?

**Software engineering**

> No to all three. It means two levels of relationship: functions relate inputs to outputs, and a second level relates one implementation of a function to another. A CPU build and an FPGA build can appear as two implementations being compared, but the word is about the comparison, not the machines. The reason to have a second level at all is that "this replacement is safe" needs its own composition rules, and most toolchains leave that as a code review comment.

**If pressed:** A CPU implementation and an FPGA implementation may participate in such a comparison, but “two-category” does not name a hardware arrangement. The formal account is deliberately economical: it records that a refinement holds, while the compiler's evidence retains the actual proof, assumptions and artifact identities. Category terminology organizes an obligation; it does not discharge the obligation by naming it.

**PLT**

The account uses distinct constructions with two morphism levels. In the Cartesian $\operatorname{Para}(\mathcal C)$ account, a parameterized 1-cell is $f:\Theta\times X\to Y$; a reparameterization $r:\Theta'\to\Theta$ relates it to $f'$ when $f'=f\circ(r\times\operatorname{id}_X)$. The realization account instead compares same-interface components by contextual observation inclusion. A reparameterization equation does not establish preservation of effects, waits or ownership; a contextual refinement need not arise from a parameter map. Relating these constructions requires compatible interpretations. Calling both two-categorical supplies no such relation. [C, §§3.3, 10.2](#clef-manuscripts).

### 4. Am I going to have to write category theory to build an application?

**Software engineering**

> No. You write ordinary data, functions and services, the same way you do now. The categorical machinery lives with library authors and the compiler, the way Rust's borrow rules live in the compiler and you only meet them as an error message. What you see is a message like "this callback may outlive its buffer" or "this update exceeds the admitted range." The mathematics is what makes those messages reliable instead of heuristic.

**If pressed:** Someone must still specify the library law and justify its interpretation. Automatic use of a law is different from automatic discovery of every law. The intended developer experience is closer to using a checked protocol than proving the protocol from scratch at every call site.

**PLT**

Automation instantiates admitted judgment schemas rather than synthesizing arbitrary semantic laws. A library supplies a derivation and applicability conditions; elaboration supplies actual participants and remaining premises. Importing the result into another reasoning mode requires an interpretation respecting those premises and structural rules. When mode transport and lowering both apply, require $T_L^n\circ V_p\simeq V_{Lp}\circ T_L^m$. Here $\simeq$ means corresponding target judgments under matched assumptions, not necessarily identical proof terms. An arithmetic fact does not make an exclusive permission duplicable. Shift syntax alone also does not establish cut elimination for a newly combined fixed-point calculus. [F, §5.2; C, §§10.1–10.3](#clef-manuscripts).

### 5. Coexponential sounds like a clever name for an actor. What does it add?

**Software engineering**

> It adds the ability to reason about what happens between the messages, not just the messages themselves. Akka or Erlang gives you a mailbox and a loop, and leaves the hard questions as conventions: which request this reply belongs to, who owns the state in flight, what has to finish before the actor can retire. The coexponential account makes those relationships part of the type, so the compiler can see them. That matters because those are exactly the facts that decide how much memory a service needs and whether a replacement actor still keeps the service working.

**If pressed:** A reply of the right type can still belong to the wrong invocation. A handler can preserve values while violating ownership or a required completion condition. The construction exposes the relationships needed to rule out those errors under a declared protocol. It does not establish deadlock freedom or fairness for arbitrary actors. [C, §§5, 9–10](#clef-manuscripts).

**PLT**

The particular session construction uses $\mathrm{Srv}(A)=\nu X.(\bot\mathbin{\&}(A\mathbin{\mathrm{par}}X))$ and $\mathrm{Pool}(A)=\mu X.(1\oplus(A\otimes X))$, with clients connected through $\mathrm{Pool}(A^\perp)$; “par” denotes the multiplicative disjunction. Its server rule requires initialization of an internal protocol $B$, finalization consuming $B$, and a worker derivation $\vdash B^\perp,A,B$. The corrected M-True and QueW empty-hypersequent premises remain part of that source interpretation. An actor realization owes an operational correspondence: CSLL progress uses its own reductions, including commuting conversions and reductions under prefixes. That theorem does not establish fair termination of arbitrary runtime actors. [C, §§2.1–2.2, 11.1](#clef-manuscripts).

### 6. Negative and fractional types sound like negative objects or half a pointer. Is that what you mean?

**Software engineering**

> No. A negative type tracks a computation running in the reverse direction, and a fractional type tracks a debt owed against one particular value. The everyday case is scratch workspace: you borrow it zeroed, you must hand it back zeroed, and handing back some other integer does not count. Rust's ownership can say "this value must be given back"; it cannot say "this value must be given back equal to what it was." The fractional type says that, and the compiler checks it.

**If pressed:** If workspace began as zero, proving that it is an integer at the end is insufficient: the restoration law must establish the required value. These constructions are not negative allocation counts or a promise to invert arbitrary functions. Their source calculus and matching rules determine which transformations are valid. [N, §§2–3](#clef-manuscripts).

**PLT**

Negative operations satisfy an additive snake law in the directed calculus; cancellation into $0$ is not an ordinary total function from an inhabited set to the empty set. For fractional values, creation yields $(v,r_v)$, with $r_v:1/v$, and elimination satisfies $\varepsilon_v(w,r_v)=\star$ exactly when $w=v$. Matching the carrier type is insufficient. The reference machine makes mismatch terminal; recoverable inspection needs a separate resource-retention rule. Compact closure of this pointed construction does not justify choosing an arbitrary default point or inverting every ordinary function. The published correction to the negative calculus's inverse-category claim must also be respected. [N, §§2.1–2.3](#clef-manuscripts).

### 7. Is a natural gradient, an adjoint and running a program backward all the same idea?

**Software engineering**

> No, and the confusion is worth clearing up because all three get called "inverse" loosely. A natural gradient picks a direction for a training step using a ruler for how big changes are. An adjoint pairs two structures so you can move between them, the way a transpose pairs a matrix with its dual. Running a program backward needs an actual recovery law: put the output in, get the input out. Clef keeps them as three different contracts, because a compiler that treats them as one will happily "undo" a random choice the program already threw away.

**If pressed:** A natural-gradient solve does not reconstruct a random choice that a program discarded. A conditional distribution does not reveal which sample occurred. An invertible weighted map in a particular score construction is also narrower than an inverse for the whole program. The connection to negative and fractional types is worth developing through explicit laws, without declaring Karwowski's entire construction an instance of those types. [N, §9](#clef-manuscripts).

**PLT**

At a parameter point, $D\ell$ is a covector. A positive-definite metric supplies $G^\flat:T\to T^*$, and the natural gradient solves $G^\flat v=D\ell$. An adjoint relative to specified pairings need not be an inverse: a nontrivial orthogonal projection is self-adjoint and noninvertible. A categorical adjunction instead supplies a unit and counit satisfying triangle identities. Executable recovery requires its own round-trip equations and retained information. These constructions do not recover a discarded random outcome from its conditional distribution. Even equality in a statistical information-loss statement can leave such hidden execution data unrecoverable.

### 8. Decidable by construction? Haven't you just claimed to solve the halting problem?

**Software engineering**

> No. Decidable by construction means we only admit obligations that come with a known procedure to settle them: a dimension check, a coordinate support check, a bounded arithmetic fact. Those are the kinds of questions an SMT solver already answers every day in tools like Kani for Rust or in hardware equivalence checking. Anything outside that set is not "proved by timeout"; it stays open until a proof is supplied or an explicit assumption is recorded. It is a scoping rule about which questions the compiler may ask, not a claim about arbitrary programs.

**If pressed:** A timeout cannot count as success. Nor does the absence of an obligation mean the program has every property we care about. The application must identify its required claims, and the system must distinguish proved facts, explicit assumptions, runtime checks and unsupported claims. This is a scope discipline, not universal automated verification. [D, §§2, 5](#clef-manuscripts).

**PLT**

Decidability belongs to a stated judgment and encoding, not every property expressible about the host program. Measure equations, finite support constraints and admitted arithmetic fragments have their own procedures and complexity bounds. Their combination needs sound interfaces; separate decidability does not establish termination or principal solutions for an unrestricted combined analysis. An explicit blade-support mask already has $2^d$ positions, so finite decidability is not polynomial cost in algebra dimension $d$. Richer claims may be checked from supplied derivations. A finite compiler traversal does not imply termination of the represented program. [D, §§2–2.2](#clef-manuscripts).

## What the two papers contribute

### 9. What did Urschel prove that changes an engineering decision?

**Software engineering**

> He proved that if you take a fixed matrix, spin it with a random rotation, and run Gaussian elimination with no pivoting, the intermediate numbers stay bounded with high probability, and he gives the bound. For an engineer that changes one decision. Pivoting exists because intermediate values can blow up, and pivoting is what fights your memory layout and your parallelism. A bound on the blow-up is a licence to think about dropping it. It is not yet a licence to drop it in float32 on a GPU; that needs the sampler and the rounding analysis on top.

**If pressed:** This is Theorem 1.2, with fresh Haar orthogonal preconditioning. The Gaussian partial-pivoting result is a different theorem with different hypotheses. A matrix produced by training is not automatically a matrix of independent Gaussian entries. [U](#external-sources); [A, §2.5](#clef-manuscripts).

**PLT**

For fixed nonsingular $A\in\mathbb R^{n\times n}$, Haar $Q\in O(n)$ and $0<\delta<1$, Theorem 1.2 gives $\Pr[\operatorname{growth}(QA)>14n^{3/2}\sqrt{\log(en)}/\delta]<\delta$ for elimination without pivoting. Here growth controls $\|L\|_{\max}$ and $\|U\|_{\max}/\|QA\|_{\max}$, with unit diagonal in $L$. It is an exact-arithmetic theorem about a specified randomization. Covering all machine intermediates, finite-precision sampling, multiplication by $Q$, conversions and forward error requires further lemmas. The Gaussian partial-pivoting theorem cannot be substituted merely because some upstream observations were Gaussian.

### 10. So randomly rotating an ill-conditioned problem makes it accurate?

**Software engineering**

> No. A rotation does not change how sensitive the problem is; it changes how badly the elimination behaves while solving it. Those are two different sources of error, and the rotation touches only the second. In practice it gives you one more justified way to run a solver, next to Cholesky for a positive-definite matrix or a direct factorization for a tangent matrix. Which one is best is still a cost decision about your problem's structure.

**If pressed:** Choose the solver for the structure: a positive-definite metric matrix may favor Cholesky, and directly factoring a tangent matrix may avoid the condition-number squaring of normal equations. Urschel provides another justified route, with preconditioning cost and possible loss of useful structure to charge. “A theorem applies” is not yet “this is the best algorithm.” [A, §§2.4–2.5, 3](#clef-manuscripts).

**PLT**

Orthogonality gives $\kappa_2(QA)=\kappa_2(A)$. For an exact residual $r=b-A\widehat x$, $\|\widehat x-x\|\le\|A^{-1}\|\|r\|$; a computed residual must itself be enclosed. Growth can inform a backward-error analysis, while sensitivity converts an appropriate backward or residual bound into a forward bound. Normal equations introduce another distinction: for full-column-rank $V$, $\kappa_2(V^\mathsf TV)=\kappa_2(V)^2$. A theorem controlling one quantity supplies no unconditional bound on the others. Solver selection should preserve useful matrix structure and make the arithmetic model explicit.

### 11. Training changes the matrix every step. Doesn't that invalidate Urschel immediately?

**Software engineering**

> No, as long as the rotation is drawn fresh after the matrix is fixed. The theorem is about one fixed matrix and one independent random draw. Training gives you a new matrix each step, so you draw a new rotation each step, and the theorem applies to each step on its own. What you then owe is a failure budget: each step gets a small probability of a bad draw, and you add them up across the run.

**If pressed:** Reusing a revealed rotation while choosing later matrices from it loses that fresh-draw justification. A declared collection of per-step budgets can be combined by a union bound; independence of the failure events is unnecessary. Finite-machine sampling and arithmetic remain separate bridges. [A, §7.1.1](#clef-manuscripts).

**PLT**

Let $\mathcal H_t$ fix a nonsingular $A_t$, then draw $Q_t$ Haar independently of that history. The fixed-matrix bound applies conditionally on $\mathcal H_t$, with the selected dimension and deterministic budget $\delta_t$; integration and a union bound yield cumulative failure at most $\sum_t\delta_t$. If matrix selection can inspect $Q_t$, that conditional argument no longer follows. Uniformity over each fixed $A$ is not a simultaneous guarantee for all $A$ after revealing one draw. This adaptive extension is an application argument in ADM, not an assertion that Urschel verifies an entire training process.

### 12. What does Karwowski add beyond taking derivatives?

**Software engineering**

> He adds a ruler. A derivative tells you which way the loss changes; it does not tell you how big a step is in any honest sense, because changing a probability by one percent and moving an output by one unit are not the same size. PyTorch leaves that to the optimizer's heuristics; Adam's running averages are a rough stand-in for exactly this ruler. Karwowski builds the ruler from the program itself, piece by piece, so it composes the way the program composes. For ADM that means the training update has a definite metric to compute instead of a tuning recipe to discover.

**If pressed:** The geometric form combines expected score products with output-velocity pairings. It is associated with a declared program presentation, not just the distribution of final answers. The core paper and its continuous extension have specific semantic and analytic premises; arbitrary loops and recursive training systems do not inherit them automatically. [K](#external-sources); [A, §2.4.1](#clef-manuscripts).

**PLT**

For a declared trace presentation $(\Omega,q_\theta,o_\theta)$, set $S_u=D_\theta\log q_\theta[u]$ and $V_u=D_\theta o_\theta[u]$. The form is $G_\theta(u,v)=\mathbb E[S_uS_v+\kappa h(V_u,V_v)]$, with suitable normalization, support, regularity and integrability premises. It reduces to Fisher geometry for the appropriate statistical presentation and ordinary metric pullback for deterministic computation. Compositionality is obtained intensionally: the trace presentation matters. The inference for Clef is a candidate geometric obligation attached to its existing operation relationships. No adjunction identifying this whole construction with the negative/fractional calculus has been established.

### 13. What is a Riemannian metric in terms I can use as an engineer?

**Software engineering**

> It is a local rule for how big a change is. Take a sensor with an offset and a gain: nudging each by one is the same size in parameter space and wildly different sizes in effect. A metric is the lookup that converts "I moved the parameters this much" into "the program's behavior moved this much." Once you have it, choosing a training step is solving a small linear system instead of guessing a learning rate.

**If pressed:** In an admitted set of directions, this becomes a linear system. The metric may be singular because some directions have no measured effect. Removing those directions, working on an appropriate quotient, or adding a declared regularizer are different choices. None supplies a finite-step convergence theorem merely by solving the system. [A, §2.4.2](#clef-manuscripts).

**PLT**

The metric induces the flat map $G^\flat:T_\theta\to T_\theta^*$, $u\mapsto G(u,-)$. A natural gradient solves $G^\flat(g_G)=d\ell$. When $G$ is degenerate, existence requires $d\ell$ to annihilate $\ker G$, and uniqueness is only modulo null directions. Restricting to independent columns $U$ produces $Ka=b$, with $K=U^\mathsf TGU$ and $b=U^\mathsf T\nabla\ell$ in coordinates. This identification depends on the chosen metric. Its inverse where defined is neither a program inverse nor a reversal of probabilistic execution.

### 14. If two programs return the same answers with the same probabilities, why would training care which one ran?

**Software engineering**

> It cares because the metric looks at the random choices the program made on the way, not only what it returned. Take a program that flips a parameter-dependent coin, throws it away, and returns a constant. Delete the flip and the outputs are identical, but the ruler for parameter changes has changed. That is a stronger notion of "same program" than any test suite checks, and the compiler has to honour it or declare that it switched rulers.

**If pressed:** The compiler can preserve the declared source metric through a justified calculation, or explicitly admit a different metric. Keeping the old metric's name in metadata does neither. Conversely, preserving a metric does not prove that two programs have the same observations or that either can reconstruct the other's execution. [K](#external-sources); [F, §4.2; C, §10.2](#clef-manuscripts).

**PLT**

Output-law equality does not imply equality of the intensional score–velocity form. Moreover, conditioning trace scores and velocities on an output must not be confused with the Fisher score of a moving output law. In the regular density setting, write $w=\mathbb E[S\mid Y]$ and $u=\mathbb E[V\mid Y]$; the output score has the transport term $w-\operatorname{div}(pu)/p$. Ordinary Fisher contraction through a fixed parameter-independent observation channel is a narrower case. A compiler contract must therefore select the actual observation and geometric relation: equality, contraction or an error bound support different consumers. [K, §8.1 and Remark 23](#external-sources).

### 15. I see Hessians and a one-half. Have we found one mechanism behind everything?

**Software engineering**

> No. The same symbol shows up in three places doing three different jobs: a one-half in a probability distribution, a one-half exponent in a growth bound, and a one-half in front of a quadratic objective. A shared symbol is an invitation to look for a connection, not evidence of one. The one connection that does hold up is the beta distribution in the quantum question later on, and that one is a calculation, not a coincidence.

**If pressed:** The score–velocity metric has a Hessian representation in specified coordinates. After nonlinear reparameterization, pulling back that metric is generally different from taking the Hessian of the composed scalar potential. The useful quantum connection involving beta distributions is a concrete sampling-law calculation in question 35. [K, §5.2.1; U, Lemma 3.1](#external-sources).

**PLT**

For finite traces and Euclidean outputs, use coordinates $q_\omega>0$, $m_\omega=q_\omega y_\omega$ and potential $\Phi(q,m)=\sum_\omega q_\omega\log q_\omega+\frac{\kappa}{2}\sum_\omega\|m_\omega\|^2/q_\omega$. Its Hessian gives the stated geometric form. Under nonlinear $r$, $D^2(\Phi\circ r)=Dr^\mathsf T(D^2\Phi)Dr+\sum_a(\partial_a\Phi)D^2r_a$; only the first term is the metric pullback. This is distinct from the training-loss Hessian. Urschel's beta shape parameter $1/2$ describes real squared-coordinate laws; the Gaussian growth exponent $1/2+o(1)$ concerns a different asymptotic statement. In Urschel's Lemma 4.4, a Gaussian conditioned on a positive-measure convex symmetric set gives $\nabla^2f=\operatorname{Cov}(X)\preceq I$ for its log-partition function and a centered sub-Gaussian bound. Those sampling premises do not follow for arbitrary training gradients.

## ADM and the cost of learning

### 16. How does this move ADM forward in a way that changes the training application?

**Software engineering**

> It moves ADM forward by turning the optimizer from a choice into a contract. Today you pick Adam, pick a learning rate, and the justification is "it converged last time." With the restricted metric, ADM says which parameter directions are meaningful, measures how the loss changes along them, builds the ruler on those directions, solves for the step, and checks the numbers it needed to trust that solve. Every one of those is something you can inspect, re-run and argue about. That is what makes it a training application rather than a training habit.

**If pressed:** ADM's existing numerical examples and the new optimizer construction support different claims. The examples demonstrate their stated computations; the construction supplies a restricted natural-gradient formulation and admission conditions. A complete implementation and lifecycle comparison are needed before claiming the new regime outperforms a competing training system. [A, §§2.4, 7, 9](#clef-manuscripts).

**PLT**

For independent admitted tangent columns $U$, let $K_{ij}=G(u_i,u_j)$ and $b_i=D\ell[u_i]$. If $K\succ0$, then $\delta=UK^{-1}b$ minimizes $\tfrac12G(\delta,\delta)-D\ell[\delta]$ within $\operatorname{span}(U)$, and $D\ell[-\delta]<0$ for $b\ne0$. If a full natural gradient exists, this is its $G$-orthogonal projection into that span. For singular $K$, existence requires $b\perp\ker K$; otherwise the objective is unbounded below. An invertible basis change $U\mapsto UR$ transforms $K\mapsto R^\mathsf TKR$ and $b\mapsto R^\mathsf Tb$, preserving $\delta$. Changing the subspace changes the problem.

### 17. Does forward gradient with a tangent mean I get the whole gradient in one cheap pass?

**Software engineering**

> No. One forward pass with one tangent tells you how the loss changes in that one direction. Several tangents tell you about the directions you chose, and nothing about the ones you did not. The win is that you skip reverse mode's tape of saved activations, which is where most training memory goes, and that pays off when the model has only a handful of directions that matter. If you need every direction, you need every direction.

**If pressed:** If the selected directions span all admitted parameters, they can recover the full derivative information under the calculation's assumptions. With fewer directions, missing information needs a bound or further measurements. Memory still includes parameters, tangent state, live outputs, metric accumulation and solver workspace. “No reverse tape” is one saving in a full resource account. [A, §2.4](#clef-manuscripts).

**PLT**

A Jacobian–vector product computes the covector evaluation $D\ell_\theta[v]$, not the entire covector. Measurements $U^\mathsf Tg$ cannot distinguish $g$ from $g+w$ for $w\perp\operatorname{span}(U)$. Full recovery therefore requires spanning directions or additional information. A random forward-gradient estimator $(g^\mathsf Tv)v$ is unbiased when $\mathbb E[vv^\mathsf T]=I$; a uniformly sampled unit vector instead requires dimension-dependent scaling. In adaptive use, that condition must hold conditionally on the history fixing the current gradient. An exact restricted natural-gradient solve is a different construction and does not automatically inherit this unbiasedness. Nor does unbiased estimation of $K$ imply unbiased estimation of $K^{-1}$.

### 18. You say there is no geometric expansion. What exactly gets smaller?

**Software engineering**

> The array gets smaller. A rotation in three dimensions has three independent numbers in it, but a general multivector in the same algebra has eight slots and a rotation matrix has nine. NumPy allocates all nine and relies on you to remember which ones are meaningful. If the type says "only these three are live" and every operation keeps that true, storage and arithmetic follow the three. The part still to measure is how much of that saving survives an actual implementation, because an intermediate product can need slots the inputs did not.

**If pressed:** Support must close under the chosen operations; an intermediate product may require additional coordinates. Nonlinear constraints also need updates that remain on the allowed set. The statistical training metric, the Clifford algebra's metric, and the Euclidean Gram matrix of tangent columns are three different objects. A smaller representation does not license substituting one for another. [A, §§2.3–2.4; P, §§3, 8.7](#clef-manuscripts).

**PLT**

The reduction concerns an admitted representation, not an identity asserting that geometric operations never enlarge support. Three permitted bivector coefficients occupy three slots rather than the eight slots of an unrestricted three-dimensional multivector. Their product can require scalar as well as bivector components, so intermediate support must follow the actual transfer rule. A representation theorem relates those carriers and operations to their intended semantics. Nonlinear constraints such as rotor normalization require additional invariants or retractions. Neither sparse storage nor support preservation identifies the Clifford form with the positive-semidefinite statistical metric used for optimization.

### 19. Does this invalidate Adam and the need for overparameterization?

**Software engineering**

> No. It attacks a reflex, not a theorem: the reflex that the only safe move is a bigger model plus a wider search. If a smaller model with the right structure reaches the required accuracy at lower total cost, that is one counterexample to the reflex. Adam stays a legitimate baseline inside the same restricted model, and a claim that it never helps would need far more evidence than anyone has.

**If pressed:** Compare at matched task quality, including uncertainty, distribution shifts and operational constraints that matter to the application. A structural prior can save learning work when it is appropriate, and it can impose bias when it excludes behavior the task needs. The benchmark must expose both outcomes. [A, §9](#clef-manuscripts).

**PLT**

No theorem here orders all optimization algorithms or establishes that additional parameters are universally unnecessary. Restricting the parameter space changes the hypothesis class; choosing a metric changes the local update problem. The restricted-solve proposition establishes an optimum of a particular quadratic functional under its hypotheses, not superiority in prediction error, convergence time or total cost. Adam remains a legitimate comparator within the same admitted representation. The empirical question is whether domain restrictions remove unnecessary search while retaining required behavior. A restriction that excludes necessary behavior is model misspecification, even if every subsequent computation is verified.

### 20. My well-tuned Adam baseline beats your run. Isn't the argument over?

**Software engineering**

> No, because "well-tuned" is where the cost went. The comparison has to start before your architecture search, your hyperparameter sweep, your failed runs and your precision fixes, and end at the model you accepted. If the baseline arrives with its tuning recipe for free, you have hidden the exact cost ADM is trying to cut. Charge both sides for everything, including ADM's proof authoring and modeling, and then compare.

**If pressed:** Charge ADM for its domain modeling, proof authoring, compilation, metric estimation, admission checks and failed candidates as well. If a recipe or proof library is reused, show both the first project and the amortized cost over comparable reuse. Report elapsed time, aggregate compute, peak memory and engineering effort separately; parallel search can shorten the clock while consuming more resources. [A, §9](#clef-manuscripts).

**PLT**

Final-run latency, cumulative compute until acceptance, peak storage and engineering effort are different cost observations and need not induce the same ordering. An evaluation fixes the accounting boundary and acceptance criterion before comparison, including unsuccessful searches and checking work on both sides. Reusable Adam recipes and reusable proof libraries deserve symmetric treatment: report acquisition cost separately from repeated-use cost. The semantic correctness of an update establishes none of these economic inequalities. They require a cost model connected to measurements, including the probability of obtaining an accepted result rather than only the cost conditioned on a successful final run.

### 21. Are you seriously saying a laptop could replace the training server?

**Software engineering**

> Yes for a specific class of workload, and no as a general claim. The savings have three sources: store only the coordinates the model admits, skip the reverse-mode tape, and stop re-running searches that a proof already settled. Each one shrinks a different line of the bill. The laptop claim is earned when an end-to-end run hits the required accuracy inside the laptop's memory, time and energy, and that experiment has not been run yet.

**If pressed:** For k selected directions, a dense restricted metric has (k^2) entries and a generic dense solve costs on the order of (k^3). Derivative measurements, velocity pairings, data movement and sampling can dominate elsewhere. Record all of them. A memory reduction alone does not establish a speedup, and one successful workload does not cover every deep-learning task.

**PLT**

With $n$ admitted coordinates and $k$ explicit directions, tangent storage can require $O(nk)$, the restricted metric $O(k^2)$, and a generic dense solve $O(k^3)$ arithmetic. Streaming or regenerating directions can exchange storage for work; derivative evaluations, output-velocity pairings and live program state remain additional costs. Removing a reverse-mode tape changes one component of that account. Resource feasibility requires the implementation to meet specified memory, latency and energy constraints at the required quality. Neither a categorical identity nor the metric construction establishes that target-level inequality.

### 22. Are you using proofs instead of data to train the model?

**Software engineering**

> No. Data still teaches the model; proofs decide which candidates are worth teaching. A proved constraint throws out invalid parameter updates before you spend a training cycle on them, and a numerical certificate says this particular step is trustworthy under these error bounds. It is what a type checker does to code, applied to training steps: the ones that cannot be right are rejected before they run. Whether the surviving model predicts well is still a question for the data.

**If pressed:** In the proposed restricted update, positive definiteness and accurate directional information can justify first-order descent. A finite step additionally needs a step-size and constraint-preservation argument. Neither local descent nor dimensional correctness proves generalization, calibration or the adequacy of the physical model. “Proof-carrying training” names this connection between the computation and its admissibility evidence. [A, §2.4.2–§2.4.4](#clef-manuscripts).

**PLT**

An admissibility judgment differs from identifying a statistical model's parameters. Data enter through observations, likelihoods and derivative or metric estimates; evidence establishes properties of that computation under assumptions. For the exact restricted solve with $K\succ0$, $D\ell[-\delta]=-b^\mathsf TK^{-1}b<0$ when $b\ne0$. This is infinitesimal descent. A finite update additionally requires a suitable step rule and preservation of nonlinear constraints. Generalization and calibration quantify over a data-generating process absent from this local optimization theorem. A statistical admission bound must retain its own probability model and confidence conditions.

### 23. If the application is fully unboxed, where do the proofs go at runtime?

**Software engineering**

> Mostly nowhere, by design. A proof justifies a decision at build time, a narrower number format, a check you can skip, a storage layout, and the native code just carries the consequence. Where a premise depends on live data, the proof reduces to a small runtime admission test: a dot product and a comparison, not a theorem prover. The controller that owns the model keeps the full evidence; the kernel keeps the two numbers it needs.

**If pressed:** An ADM candidate can carry a versioned descriptor identifying the model, parameters, tangent basis, arithmetic and evidence. A small check may establish a positive descent margin from certified dot-product and derivative-error bounds. The general theorem is reused; the particular measurements and bounds must be current. If the check fails, the system can measure more, choose another candidate or take its declared fallback. [A, §2.4.4; F, §4.3](#clef-manuscripts).

**PLT**

Proof erasure requires a preservation argument relating the checked construction to the erased native operation under the same premises. Evidence depending on runtime inputs may instead induce an admission check or a retained certificate descriptor. The reusable theorem can remain external while instantiated bounds and artifact identities remain available to the checker. Erasure of proof representation does not permit erasure of operational state required by the law: a retained random choice or restoration resource may still be necessary. For computed descent, the check applies the bound of question 42 to the current $U,\widehat a,\widehat b$, rather than rerunning general theorem search.

### 24. Does the Composer-inside-the-application idea mean the model contains its own compiler?

**Software engineering**

> Yes in the sense that a small compiler service runs beside the model, and no in the sense that the numerical kernels stay ordinary native code. The service specializes a candidate model, gathers the evidence it needs, and publishes a checked version to the training actors. Java and .NET already keep a compiler resident at runtime; the difference is that this one publishes evidence along with the code. It is a proposed deployment shape, and its compile-and-check cost is one of the things to measure.

**If pressed:** Publication needs a protocol: accepted version, receiving interfaces, in-flight work and rollback or fallback policy. Coefficients changing within an admitted family may reuse a theorem; changing a sampler, coordinate support, arithmetic rule or hardware target can invalidate dependent evidence. The Matryoshka image is useful for nested responsibilities, but nesting alone establishes no safety property. [C, §§10.6–10.7; F, §10](#clef-manuscripts).

**PLT**

Model the resident service as a staged constructor of candidate code and evidence, followed by admission and publication. Numerical kernels execute at one stage; specialization and checking occur at another. Soundness must connect the admitted descriptor to the code actually published and ensure in-flight requests retain a coherent version. Changes within a proved family may instantiate a reusable theorem; changes to the sampler, observation contract or arithmetic interpretation require their affected evidence to be re-established. Staging alone supplies neither that correspondence nor acceptable compilation cost. The service's ownership and quiescence protocol must justify eventual retirement of old code and resources.

### 25. What would make you admit that the training thesis failed?

**Software engineering**

> Three results, any one of which is enough. If the structured updates cost more to choose, check and run than they save at the required quality, the economics fail for that workload. If the restricted coordinates cannot express behavior the task needs, the modeling fails there. If a certificate accepts a premise we deliberately broke, the admission mechanism fails. Those experiments should be designed before any victory lap.

**If pressed:** Use ablations: dense versus admitted coordinates, ordinary versus geometric updates, fresh versus reusable evidence, and full lifecycle versus final-run accounting. Include near-dependent tangents, stale evidence, biased derivative measurements and a perfect linear solve whose direction still increases the loss. A system that merely proves its own answer to a badly specified question has not passed this test. [A, §§2.4.4, 9](#clef-manuscripts).

**PLT**

Separate mathematical, semantic and economic propositions. A counterexample satisfying a theorem's hypotheses refutes that theorem; acceptance for a mismatched artifact exposes a soundness or binding defect. Failure to represent required task behavior defeats the chosen restriction, while higher total cost at matched quality defeats the economic claim for that workload. An exact solve of the wrong metric can pass a residual check while producing an unsuitable update. Even with the correct scalar metric, take $K=\widehat K=1$, $\widehat b=\widehat a=0.01$, $b=-0.01$, $\epsilon_b=0.02$: residual zero coexists with $D\ell[-\widehat a]=0.0001>0$. The descent admission test rejects it.

## Compilation, concurrency and hardware

### 26. Is differential compilation just incremental compilation with a more impressive name?

**Software engineering**

> Mostly yes, with one addition that matters. Incremental compilation in Rust or TypeScript reuses downstream work when a function's exported interface did not change. Differential compilation keys the cache on the reasons a proof, a layout or a generated fragment was accepted, because those reasons can change while the signature stays identical. And to head off the obvious collision: "differential" here means differences between program versions, not derivatives.

**If pressed:** Suppose a foreign API changes from invoking a callback immediately to retaining it for later. Its function-pointer type may stay identical while its lifetime contract changes. Dependent captures and storage choices need revalidation. A signature-only build cache misses that relationship; the proposed evidence dependencies make it explicit. [F, §10; C, §10.7](#clef-manuscripts).

**PLT**

The maintained objects are semantic facts, derivations, layouts and realized fragments with their dependencies. Ordinary incremental techniques can implement that maintenance; the account does not assert a separate computational primitive. A reusable result is indexed by premises, interpretation and operation correspondence, so unchanged source text or an unchanged exported signature is insufficient. The replacement theorem assumes complete dependency information and admitted preservation contracts. Automatic differentiation constructs derivative calculations from a numerical computation. Differential compilation here concerns revalidation after edits, including edits to those derivative calculations. [F, §10; C, §10.7](#clef-manuscripts).

### 27. What stops a cached proof from blessing the wrong version of my program?

**Software engineering**

> Every cached proof records what it depends on: which model, which sampler, which buffer, which arithmetic rule. An edit that touches any of those withdraws the proof, and the compiler has to re-establish it. That is the discipline a build system applies to object files, applied to evidence. What it rules out is the failure where two stale facts agree with each other and nobody notices the premise under them is gone.

**If pressed:** Changes can add a writer, split an operation or alter an observation contract without deleting the old nodes. Invalidation must therefore handle completeness assumptions and correspondence between revisions, not merely deleted identifiers. Publication also binds the replacement to the receiving interfaces and the evidence actually accepted. [P, §2.4; F, §10.1](#clef-manuscripts).

**PLT**

The reuse proposition assumes a finite acyclic evidence-dependency graph complete for both versions. Let $\Delta$ contain changed premises, rule instances, interfaces, interpretations and artifact bindings; let $A$ be its forward closure through old and revised dependencies. Evidence outside $A$ is reusable because its support and affected ancestry remain unchanged. Two cached conclusions citing each other after their original premise disappears do not satisfy that argument. Cyclic or coinductive evidence requires a separate admission discipline. Reused subproofs also do not make a certificate naming the previous executable current: the root artifact binding must be reconstructed or rebound. [C, §10.7, Proposition 8](#clef-manuscripts).

### 28. Why a program hypergraph? Can't I attach annotations to an ordinary compiler tree?

**Software engineering**

> You can, and the hypergraph is one way to do it well. The thing worth getting right is that some facts belong to several nodes at once: a callback, the buffer it captured, the foreign call that took it and the completion that releases it share one lifetime obligation. A tree annotation hangs that fact on one node and leaves the others unaware. A hyperedge gives the shared fact one owner, so editing any participant invalidates the right decision. The claim is about keeping joint facts joint, not that no other data structure could.

**If pressed:** Another representation could encode the same relationships correctly. The claim is about preserving joint identity and dependencies, not a theorem that only hypergraphs can compile this language. The graph's storage, traversal and update costs also need measurement. Avoid creating a separate geometry graph whose facts require another synchronization mechanism. [P, §§2.1–2.4](#clef-manuscripts).

**PLT**

The issue is preserving an $n$-ary predicate with its ordered participants and multiplicities. Three simultaneously live buffers of size four violate capacity ten, although each pair passes the pairwise capacity check. Replacing the joint predicate with those projections loses information. This does not establish an expressiveness advantage over ordinary graphs: an incidence graph with a reified constraint node can encode the same relation. Nor does storing a hyperedge prove its predicate. The obligation is to retain the relation, its support and operation binding through rewrites, regardless of physical graph encoding.

### 29. How can a concurrency paper affect the numerical behavior of training?

**Software engineering**

> It affects it because a metric is built from pairs of measurements that have to come from the same run. If two workers each compute a piece of a score and the join pairs them up from different samples, the cross term changes even though every worker's arithmetic is right. Message-passing frameworks guarantee delivery and types; they do not guarantee that two replies share a sample. The service protocol has to carry that identity, or the metric is quietly wrong.

**If pressed:** Let both components equal the same fair random sign. Their product is always one. If a join silently resamples one component independently, the expected product becomes zero. The marginal distributions have not changed, but the assembled metric has. Request identity, sample identity, weights and model revision therefore belong in the training service's contract. [C, §9.3](#clef-manuscripts).

**PLT**

The protocol identifies the contribution's invocation; the metric also needs the coupling defining each cross-term. For scores $s_i,s_j$, the estimator targets $\mathbb E[s_is_j]$, not $\mathbb E[s_i]\mathbb E[s_j]$. In the calibration example, $s_1=r_0+r_1$ and $s_2=r_1$, with independent standard-normal residuals, give cross entry $1$. Independently resampling $s'_2=r'_1$ changes it to $0$. Workers can satisfy their value types and reply protocols while estimating the wrong quantity. Execution or coupling identity is therefore an additional premise of the distributed metric job. Finite visible-trace refinement alone does not preserve it. [C, §9.3](#clef-manuscripts).

### 30. Does calling C or C++ punch a hole through the proof story?

**Software engineering**

> It punches a boundary, and the boundary gets its own contract. Rust calls this `unsafe` and leaves the contract in a comment; here the compiler records what the call is assumed to do: how arguments convert, which invocation a result belongs to, what the callback may do with the buffer. A matching ABI is the easy part. Hidden state, randomness, ownership and deferred work are what the Farscape bindings have to declare, and what the compiler holds them to.

**If pressed:** Replacing a sampler with another function of the same C signature may invalidate probabilistic evidence. Changing a return conversion may invalidate a range bound. Checking a nearby expression does not establish a property of the call that actually executes. The FFI correction work makes that operation-to-evidence binding a concrete engineering concern. [F, §8](#clef-manuscripts).

**PLT**

A foreign specification initially relates arguments, results, state and effects. From $R(a,r)$, functionhood does not follow without a premise such as $R(a,r_1)\land R(a,r_2)\Rightarrow r_1=r_2$ over the correctly fixed context. An imported counter can return different results on repeated equal explicit arguments. Separately, an ABI-compatible callback does not establish environment identity or lifetime: closures may share code and carry different captured factors. Evidence must bind the actual call occurrence, ordered arguments, returned value, code/environment association and resource and effect premises. [F, §§4.2, 8.2](#clef-manuscripts).

### 31. CPU, GPU, NPU, FPGA and quantum hardware: does every program just run everywhere?

**Software engineering**

> No. Every target needs a valid way to realize the operations and contracts the program uses, and the realizations differ: a CPU schedules work over time, an FPGA lays it out in space, an accelerator dictates its own layouts and arithmetic. The renderer you saw reach CPU, GPU and FPGA did that because the compiler kept enough source structure to choose a realization per target and justify it. A quantum circuit needs its own interpretation; scalar code does not become a quantum algorithm by changing the target flag.

**If pressed:** A bounded interpolation can justify narrower arithmetic on a fabric, while an ill-conditioned solve may demand greater precision. Neither gets the other's representation simply because both are numerical. Data movement, synchronization, memory and device timing can erase a local kernel saving. A quantum circuit requires its own interpretation; ordinary scalar code does not become a quantum algorithm through target selection. [P, §§4, 8; S](#specification-owners).

**PLT**

A target pathway needs an interpretation of its representations and operations. Its obligation has the form $\mathrm{Valid}_s(p,e)\land H_{s,t}(p,e)\Rightarrow\mathrm{Valid}_t(L_{s,t}p,D_{s,t}e)$. Successive lowerings compose only when the next side conditions hold of the translated artifact and evidence. Stage annotations agreeing does not establish that implication: both may use an incorrect interpretation. CPU and FPGA implementations can have different layouts and execution structures while satisfying a common abstract contract. Its observations must include the effects, lifetimes, scheduling assumptions and probability laws relevant to the claimed property. [F, §4.2](#clef-manuscripts).

### 32. If the answer is mathematically the same, why care which hardware or reduction order produced it?

**Software engineering**

> Because floating point does not keep mathematical promises. Add a huge positive, a huge negative and a one in two different orders and you get one or zero. Parallel hardware changes the order for you, so a GPU sum can differ from the CPU sum of the same numbers. The target contract has to say what it promises, bit-exact or bounded error or something else, and that promise decides which optimizations are allowed.

**If pressed:** A wide exact accumulator can justify useful reorderings only when its coverage and final-rounding premises hold. Floating-point, fixed-point and posit realizations have different obligations. Deterministic arrival order and numerically acceptable output are also distinct properties. [D, §§6.3, 7.3; T](#clef-manuscripts).

**PLT**

Under binary64 round-to-nearest, let $x=2^{55}$, $y=-2^{55}$, $z=1$. Then $\mathrm{fl}(\mathrm{fl}(x+y)+z)=1$, whereas $\mathrm{fl}(x+\mathrm{fl}(y+z))=0$. An exact accumulator permits a stronger law only with coverage of intermediate sums and the declared final conversion. It sums represented terms; earlier multiplication and input-conversion errors remain in the contract. Parallel reduction additionally needs task identity and single acceptance of each contribution. If a transformation preserves a bounded-error relation, that quantitative relation must justify the rewrite. Real associativity cannot be substituted for it. [C, §9.2](#clef-manuscripts).

### 33. Why trust proofs generated by the compiler that might contain the bug?

**Software engineering**

> You should not trust them on the compiler's word; that is why an independent checker reads them. The compiler proposes, a separate tool verifies, and the trusted base is the list of components you are relying on without proof: the checker, the encoding of the claim, and anything below the boundary it checks. Hashing the binary binds the bytes to the claim; it does not prove the bytes mean what the claim says. Each boundary has to state what it establishes, and the right test is to break something on purpose and watch it get rejected.

**If pressed:** The trusted base includes relevant specification encodings, proof checkers, admitted external facts and any backend or runtime below the established boundary. Two tools sharing the same mistaken translation can agree on the wrong property. Deliberately breaking a binding, conversion or premise is a valuable test of whether the chain rejects the right failures. See the [existing verification Q&A](qa-bottom-up-verification.md) for the artifact-level challenges; its historical acceptance status must be read at its stated date.

**PLT**

A checker establishes a judgment about an encoding under a rule set. Its execution meaning also depends on the encoding's correctness and association with the artifact. A certificate hash provides an integrity relation, not semantic preservation. Independently checking a theorem generated by the compiler does not remove the semantic adapter from the trusted base. Conformance therefore distinguishes foundational assumptions from dependencies on solvers, kernels, encodings and execution environments. A proposed preservation theorem states what each boundary must establish; it is not evidence that every Clef pass or external backend already has such a proof. [S](#specification-owners); [F, §4.2](#clef-manuscripts).

## Quantum computation

### 34. Why is quantum computation in this discussion? Is ADM now a quantum model?

**Software engineering**

> No, ADM is classical model construction and training. Quantum circuits are in the discussion because Clef can describe them as ordinary typed data with explicit contracts: reversible gates, temporary workspace, measurement. The same discipline applies, preserve a declared relationship through compilation, while the physical interpretation changes. A typed circuit is data a simulator or a hardware path consumes, not a claim that ADM runs on a quantum machine.

**If pressed:** A typed circuit can be ordinary classical data consumed by a simulator or a hardware pathway. A generic state-vector simulator still has exponential storage cost, and a proposed QPU lowering is not an implemented quantum device. These connections earn a place in the language and negative/fractional account without inserting an unsupported quantum use case into ADM. [N, §10; P, §8.5](#clef-manuscripts).

**PLT**

A circuit syntax can be interpreted compositionally into a quantum process semantics: unitary fragments admit inverses, while general channels and measurements require a broader class of morphisms. A classical simulator and a QPU execution must each justify their interpretation of that syntax, including approximation where relevant. The negative/fractional account can express particular reversible or value-indexed resource laws; it does not make every channel invertible. ADM's restricted metric construction is a classical optimization account. Applying a related construction to quantum states would require an explicit interpretation and a chosen quantum information metric.

### 35. What is the connection between Urschel's beta one-half and quantum probabilities?

**Software engineering**

> The connection is real and it comes from sampling geometry. Urschel's one-half describes the squared coordinates of a random real unit vector. A qubit is a random complex unit vector, and its squared coordinates follow a different law, with parameter one. Both give a measurement probability that averages to one-half, which is why single-shot statistics cannot tell them apart; it takes two systems prepared from the same recipe to see the difference.

**If pressed:** Choose one known classical preparation recipe, prepare two fresh systems from it, and measure both. The probability of two ones is three-eighths for the real ensemble and one-third for the complex ensemble. Redrawing the recipe independently for each system gives one-quarter in both cases. This concerns shared preparation identity; it does not require cloning an unknown quantum state. [N, §10; Q1](#external-sources).

**PLT**

For a real uniform unit vector, normalized squared coordinates have Dirichlet parameters $1/2$; for a complex Haar unit vector they have parameters $1$. For a qubit, $p\sim\mathrm{Beta}(1/2,1/2)$ or $\mathrm{Beta}(1,1)$, respectively. Both have $\mathbb E p=1/2$, but $\mathbb E p^2=3/8$ and $1/3$. Two product preparations conditionally independent given the same classical recipe therefore distinguish the ensembles after averaging, whereas independently redrawn recipes give $(\mathbb E p)^2=1/4$. Equality of the one-copy mean state $I/2$ does not imply equality of these correlated two-copy ensembles.

### 36. Can't I describe a qubit using a Bernoulli distribution and use the classical metric?

**Software engineering**

> No. A Bernoulli distribution describes one measurement, and a qubit carries information that measurement cannot see. All the states with equal amplitudes and different phases give you a fair coin in the computational basis, and other experiments tell them apart. A metric built from that one coin is blind to the phase. Which geometry applies depends on which observations you have declared, and that is the same rule as the classical case.

**If pressed:** For the pure-state family with relative phase φ, the computational-basis Fisher information in φ is zero, while the Fubini–Study metric component is one-quarter. For pure states, quantum Fisher information is four times the Fubini–Study metric under the stated conventions. These relations require their quantum interpretation; classical program geometry alone does not supply it. [N, §10; Q2](#external-sources).

**PLT**

For $|\psi_\phi\rangle=(|0\rangle+e^{i\phi}|1\rangle)/\sqrt2$, computational-basis probabilities do not depend on $\phi$, so that measurement has classical Fisher information zero in the phase direction. Yet $g_{\mathrm{FS},\phi\phi}=\langle\partial_\phi\psi|\partial_\phi\psi\rangle-|\langle\psi|\partial_\phi\psi\rangle|^2=1/4$. For pure states, the quantum Fisher metric is $4g_{\mathrm{FS}}$. On a fixed-phase square-root embedding of classical probabilities, $g_{\mathrm{FS}}=I_{\mathrm F}/4$; that equality does not cover arbitrary phase variation. The observation channel and normalization conventions are part of the claim.

### 37. If fractional types can uncompute workspace, can they undo measurement or erase hardware noise?

**Software engineering**

> No. A fractional type justifies restoring workspace under a reversible construction, where the information is still there to put back. Measurement and noise destroy information, and no type annotation recovers what is gone. The circuit has to keep four things distinct: inverting a gate, restoring a scratch qubit, preparing a state, and observing one. Noise and calibration are part of the hardware contract on top.

**If pressed:** A clean ancilla may be restored after its contribution has been coherently transferred under an admitted circuit law. Reconstructing an arbitrary unknown pre-measurement state is a different demand. Equality of output statistics, equality of a metric and an exact round-trip law remain separate even in a quantum application. [N, §§3, 10](#clef-manuscripts).

**PLT**

A unitary satisfies $U^\dagger U=I$, but a general measurement channel is non-injective on density operators. Distinct pre-measurement states can have the same observed law, so no left inverse can reconstruct them all from that law. Workspace elimination needs the specific restoration equation and the associated resource discipline, not merely equality after an observation map. Even a parameter-independent hidden random bit has zero score contribution yet cannot be reconstructed from a constant output. Thus geometric degeneracy and exact recoverability remain different relations in both the classical and quantum cases.

## Cryptography, zero knowledge and credentials

### 38. What do either of these papers prove about cryptographic security?

**Software engineering**

> Nothing directly. Urschel can supply a numerical premise if a cryptographic implementation actually uses a covered solve; Karwowski sharpens which randomness a compiler transformation preserves. Neither is a security theorem. Security still needs an adversary model, a stated property and a proof for the specific construction, and the right standard is a theorem that names the property it preserves and the attackers it excludes.

**If pressed:** A timing-safe implementation, a distribution-correct sampler and an encryption scheme secure against chosen-ciphertext attacks satisfy different claims. There is relevant prior art: the Jasmin ML-KEM paper proves preservation of a specified game-based security property through compilation, while explicitly excluding side-channel adversaries from that result. Our contracts should be equally precise about their scope. [J](#external-sources).

**PLT**

Cryptographic security is a quantified relation between experiments under an adversary model, often computational rather than statistical. Equality or contraction of a local information metric is not such a relation, and small local sensitivity does not establish negligible distinguishing advantage between arbitrary challenge experiments. Statistical distance can also be large between distributions that a bounded adversary cannot distinguish. A relevant compiler theorem must name the security game and the transformation of adversaries or traces it preserves. Numerical growth bounds can support a subroutine's realization only where the theorem's law and solver hypotheses match that subroutine. A limited positive bridge is explicit: for finite output laws $p_0,p_1$ and $0<\theta<1$, let $p_\theta=(1-\theta)p_0+\theta p_1$. On their union support, $I_\theta=\sum_{y:p_0(y)+p_1(y)>0}(p_1(y)-p_0(y))^2/p_\theta(y)$. With $\operatorname{TV}(P_0,P_1)=\tfrac12\sum_y|p_1(y)-p_0(y)|$, Cauchy–Schwarz gives $\operatorname{TV}(P_0,P_1)\le\sqrt{I_\theta}/2$. This uses the deliberately chosen output-mixture family, not an arbitrary trace metric or a computational-security game.

### 39. Every entropy channel looks random. Why isn't combining them with XOR enough?

**Software engineering**

> It isn't enough because random-looking individually does not mean independent together. Take three fair bits and make a fourth by XORing them: each bit is fair, any three are independent, and XORing all four gives zero every time. Every health test on each channel passes and the output is a constant. A proof that the XOR circuit is correct says nothing about whether the sources are independent, and that premise is physical, not logical.

**If pressed:** The same mistake appears when a one-time mask is reused: each ciphertext can look uniform while their joint XOR reveals a relation between the messages. Physical separation and health tests can support a source model, but they must be evaluated against the claimed joint and temporal behavior and the attacker's information. A proof of the combining circuit cannot establish the physical source assumptions.

**PLT**

Let $B_1,B_2,B_3$ be independent uniform bits and $B_4=B_1\oplus B_2\oplus B_3$. Every proper subset is jointly uniform, yet $\bigoplus_{i=1}^4B_i=0$. The independence premise therefore concerns the complete joint law, not just marginals or pairwise tests. With independent bits having $\Pr[B_i=1]=1/2+\varepsilon_i$, parity bias magnitude is $2^{m-1}|\prod_i\varepsilon_i|$; that expression cannot be imported into the dependent example. Security may further require a conditional unpredictability claim relative to adversary side information. Correct evaluation of XOR establishes none of those source-law premises.

### 40. Can't constant time and numerical accuracy be proved together?

**Software engineering**

> Yes, for the same implementation, but as two obligations with two kinds of evidence. Accuracy is about the values computed. Constant time is about what an attacker can observe, branches and memory addresses, under a stated threat model. A more accurate implementation can leak through a secret-dependent branch, and a sampler with the right output distribution can leak through how many times it retries. The compiler composes both contracts; it does not merge them.

**If pressed:** Probabilistic samplers make the boundary especially visible: preserving marginal output probabilities may miss correlations, termination behavior or observable retries. Replacing a loop with a bounded version changes the distribution unless the exceptional path is accounted for. The compiler should compose these contracts explicitly, including the target's relevant leakage assumptions. [J; H](#external-sources).

**PLT**

Secret independence is a relational property over executions: fixing permitted public information, varying secrets should preserve the specified leakage observation or its law under the selected model. Functional correctness concerns a different observation. Both may be composed only through semantics that account for the same control flow, effects and target behavior. A probabilistic loop can have the intended output distribution while its iteration count leaks information; almost-sure termination is also weaker than a fixed-time bound. A proof excluding cache or branch-predictor observations cannot be silently promoted to one including them.

### 41. Could zero knowledge prove that proprietary software meets a specification without revealing its source?

**Software engineering**

> Yes in principle, and it is a target worth building toward. The prover shows that committed private code and evidence satisfy a public checking relation; the verifier sees the claim and the artifact identity, not the source. The hard part is the relation: it has to tie the evidence to the deployed artifact and to the property actually being claimed. Two ledgers agreeing is not zero knowledge; a commitment and a proof system are.

**If pressed:** Define the public statement, private witness, checker relation, commitment scheme and proof system. A digest identifies bytes but is not automatically a hiding commitment, and a proof about source code needs a source-to-artifact correspondence. The product idea in [Verification as Product](https://braidpoint.tech/research/zk-proof-ledger/) supplies the motivation; an actual construction needs soundness and zero-knowledge arguments. [Z](#external-sources).

**PLT**

Specify a relation $R(x,w)$, with public statement $x$ and private witness $w$. Soundness constrains acceptance of false statements; knowledge soundness, when claimed, adds an extraction property; zero knowledge requires an appropriate simulator for the verifier's view. None follows merely from two checkers agreeing. For private software attestation, $R$ must include the intended artifact binding and evidence-checking relation. A verifier-key identifier fixes what relation is checked, while a separate correspondence justifies that relation as expressing the source-level claim. Ordinary hashes need not hide a low-entropy source or its properties.

### 42. Could I prove an ADM training update was admissible without disclosing the model?

**Software engineering**

> Yes, for one specific admission rule: that a committed update has a positive descent margin under stated error bounds. The model, the basis and the measurements can stay private. The thing the proof must not let the prover do is invent its own error bound, because a small enough bound makes any update pass. This is a proposed use, not a backend that exists today.

**If pressed:** Letting the prover invent a tiny error bound makes the check meaningless. A finite-field circuit also needs range, sign, scale and no-wrap arguments to represent the intended inequalities. Proving descent does not automatically prove compliance with a specified metric, finite-step improvement or predictive quality; those require additional relations. This is a proposed use case, not an existing ZK training backend. [A, §2.4.4; Z](#external-sources).

**PLT**

ADM's local descent certificate admits $d_{\rm lo}\le\widehat b^\mathsf T\widehat a$, $A_{\rm hi}\ge\|\widehat a\|_2$, and $0<c_{\rm lo}\le d_{\rm lo}-\epsilon_bA_{\rm hi}$, given $\|b-\widehat b\|_2\le\epsilon_b$. It follows that $D\ell[-U\widehat a]\le-c_{\rm lo}$. A proposed ZK relation can encode these checks with commitments binding the model, basis and update, plus justified provenance for the bound. Over a finite field, signed order and real inequalities need explicit encodings and no-wrap bounds; $A_{\rm hi}^2\ge\sum_i\widehat a_i^2$ also requires $A_{\rm hi}\ge0$. Metric compliance is an additional claim.

### 43. What would make the post-quantum credential a credible mini root of trust?

**Software engineering**

> A small, explicit boundary: protected key custody, authenticated delegation, bounded permissions, and enforcement points that actually honour them. Clef's contracts make the software side inspectable; hardware integrity, entropy, lifecycle and recovery are product evidence that the language does not supply. The phrase is a product ambition. Using the language earns none of it by itself.

**If pressed:** A non-exportable hardware root cannot silently become a private witness in an ordinary software prover. Use permitted delegated material or an explicitly supported hardware proof operation. Offline credentials also need bounded validity and a declared revocation policy. A post-quantum signature does not make a separate commitment, key exchange or ZK proof system post-quantum secure. [S](#specification-owners); [R](#external-sources).

**PLT**

An authority credential is evidence consumed by an enforcement point; its authenticity does not entail that every host action is mediated by that point. Delegation must bind scope, audience, lifetime and the accepted authority state. Root-key non-exportability is a custody property of the admitted hardware interface, not a proposition a software witness may bypass. Offline verification can use bounded validity and known revocation state, but cannot infer an unseen revocation event. Post-quantum security must be stated for the entire claimed protocol and its components; a signature assumption does not transfer to an unrelated proof system.

### 44. Does this require a new ZK language or a second proof framework in the spec?

**Software engineering**

> No. The specification already has owners for each piece: Credential Authority for custody and delegation, Conformance for what a verification result means, Backend Lowering for how source operations map to target representations. A zero-knowledge pathway specializes those contracts; it does not need its own. What the spec can do now is state the contract an implementation must meet if it offers the pathway, without pretending the implementation exists.

**If pressed:** Specify a conditional capability: an implementation offering this pathway must identify the relation, verifier algorithm and key, setup assumptions, encodings and admitted security properties. The relying party's audience identity is separate from the proof verifier's algorithm identity. Such a specification can precede an implementation, but should not be presented as evidence that the implementation already exists. [S](#specification-owners).

**PLT**

The specification can state an implementation-conditional contract without asserting an inhabitant already exists: if a backend offers a proof capability, it must supply the required interpretation and acceptance evidence. A source-to-relation theorem should state what verifier acceptance entails under named encoding and security assumptions, and what source programs are covered. Credential policy, semantic conformance and backend realization retain their existing owners. The circuit or relation identity, verification key, setup parameters and security model must be bound; relying-party identity is separately needed for audience or replay restrictions. A successfully checked field equation alone is not an adequacy theorem for source integers.

## High-leverage applications and assurance

### 45. In astrodynamics, what does this buy beyond correctly checking metres and seconds?

**Software engineering**

> It buys the other error budgets. Units catch one class of mistake; frame conventions, physical approximations and numerical error are separate classes, and a flight-software team tracks them by hand. The proposal keeps each one attached to the result, so an answer says which model it solved and how accurately. Near a close approach that tells you whether you need more precision or whether the uncertainty is in the inputs and no arithmetic will fix it.

**If pressed:** Suppose a predicted miss-distance interval crosses the operational decision threshold. A small solver residual does not make the decision unambiguous. The error budget must include initial-state uncertainty, omitted forces, integration error and the admitted numerical implementation. This is an explanatory application of the contracts, not a claim that the present work certifies a flight system. [A, §§2.5, 9; D, §7.3](#clef-manuscripts).

**PLT**

The formal object is an executable approximation to a specified dynamical model, together with a relation between modeled states and machine representations. Compiler and numerical proofs can preserve coordinate conventions, units and an error enclosure. Relating the model to a spacecraft adds premises about observations, forces and operating conditions. Propagation-error bounds and uncertain force models therefore contribute different parts of a trajectory enclosure. A safety conclusion follows only if the composed enclosure establishes the required separation property under those premises. Preserving program semantics does not itself establish fidelity of that semantics as a physical model.

### 46. What use is a proved braking estimate if the car misses its deadline or misreads the road?

**Software engineering**

> None, and the contract should say so. A control system needs three things: the right arithmetic, delivered on time, from assumptions about the road that still hold. An update can preserve units and blow the latency budget, or compute precisely from a friction estimate that is stale. The admission contract names all three as separate obligations, and monitoring with a fallback stays part of the design.

**If pressed:** Automotive assurance distinguishes malfunctioning behavior from hazards caused by insufficient intended functionality. That makes the distinction between implementing a model correctly and choosing an adequate model especially concrete. Formal computational evidence can support the assurance argument; it cannot replace environmental validation, hazard analysis and timing evidence. [ISO 26262 scope](https://www.iso.org/standard/68383.html), [ISO 21448 scope](https://www.iso.org/standard/77490.html).

**PLT**

The relevant observations include values, timing, resource use and environmental interaction. A numerical refinement can preserve a braking calculation while violating its deadline; almost-sure termination permits arbitrarily long finite executions and provides no fixed response-time bound. The contract needs timed behavior under stated scheduling and hardware assumptions. Model updates also require invariant and publication preservation across versions. These obligations compose only when the interfaces agree on state, time and assumptions. Individually proved judgments under incompatible environmental or scheduling models do not establish the combined claim.

### 47. Would you accept a medically wrong prediction because it came with a proof?

**Software engineering**

> No. A proof of the arithmetic says the model computed its equations correctly; it says nothing about whether those equations apply to this patient population or this measurement device. What the evidence chain buys is separation: each claim is tied to the model version, the intended use and the evidence behind it, so a changed assumption shows up as a reason to revalidate. The proof is one line in the clinical argument, not a substitute for it.

**If pressed:** The same discipline is useful for controlled updates. FDA's August 2025 guidance on predetermined change control plans describes planned modifications, methods for developing and validating them, and impact assessment within the device submission process. A versioned evidence chain could support that work; compiler acceptance is not FDA authorization. [FDA PCCP guidance](https://www.fda.gov/regulatory-information/search-fda-guidance-documents/marketing-submission-recommendations-predetermined-change-control-plan-artificial-intelligence).

**PLT**

Type preservation and numerical refinement relate program representations to their declared interpretation. Clinical validity additionally relates that interpretation to a patient population, measurement process and intended decision. A dimensional type can reject incompatible quantities while a verified solver bounds arithmetic error; neither establishes that the fitted relationship applies to another population or device. Statistical coverage must retain the probability law and sampling conditions under which it was established. Deployment shift can invalidate those premises without changing executable bytes. Artifact identity is therefore necessary for some bindings but insufficient for reusing the clinical claim.

### 48. Does this make the software regulatorily compliant or safety certified?

**Software engineering**

> No. It supplies evidence for specific claims inside a larger assurance case, one that connects requirements, hazards, assumptions, implementation, validation and change control. A proof earns its place when a reviewer can point to the exact claim it establishes and the exact artifact it applies to. Compliance is decided by the applicable process for the actual system. The language was designed with that world's constraints in mind; it is not qualified for it.

**If pressed:** FAA guidance recognizes DO-178C together with applicable supplements including DO-333 for formal methods and DO-330 for tools. That does not grant a new compiler automatic qualification or a project automatic certification credit. The proposed benefit is reviewable evidence and more precise change impact, with qualification and acceptance handled in the relevant project. [FAA AC 20-115D, §§1, 6, 8](https://www.faa.gov/documentLibrary/media/Advisory_Circular/AC_20-115D.pdf).

**PLT**

A formal result supplies a scoped implication: under $\Gamma$, artifact $p$ satisfies $P$ in a selected semantics. An assurance argument must connect $\Gamma$ and $P$ to system requirements, environmental evidence and the applicable acceptance process. Proof checking can reduce reliance on an unchecked analysis result, but the checker, encoding, compilation correspondence and physical assumptions remain part of the trust argument. There is no supplied adequacy theorem from this compiler judgment to regulatory acceptance. The contribution is inspectable traceability, including the explicit boundary of properties outside the formal model.

### 49. If a guarantee has a failure probability, how can I use it in a safety argument?

**Software engineering**

> You use it by stating three things: what the failure event is, what probability model it lives in, and what budget covers it. A theorem's one-in-a-million bad draw is not a one-in-a-million chance of harm; the system argument has to connect the numerical event to the hazard, with detection and fallback in between. For repeated use, each step gets a budget and the budgets add. A benchmark failure rate, a theorem's tail bound and a regulatory risk target are three different numbers and cannot be swapped.

**If pressed:** For individually justified failure events with budgets δᵢ, a union bound gives an upper bound by their sum without assuming independence. Adaptive sampling needs conditional guarantees that remain valid after the preceding history. A benchmark failure rate, a theorem's tail probability and a regulatory risk target cannot be substituted for one another. [A, §7.1.1; D, §7.3](#clef-manuscripts).

**PLT**

For a fixed finite sequence of events, $\Pr(\bigcup_tE_t^c)\le\sum_t\delta_t$ when each failure probability is bounded by $\delta_t$, without independence. In adaptive use, a sufficient premise is the corresponding bound conditional on each admissible preceding history. A fixed-matrix guarantee need not survive selecting the matrix after inspecting the randomization. Random stopping or indefinite repetition requires an appropriate cumulative or time-uniform argument; a summable deterministic budget is one route when the conditional bounds hold throughout. Numerical error magnitudes, statistical failure probabilities and cryptographic advantages require their own composition rules and cannot share a budget merely because each is a number.

### 50. How can adding proof work possibly reduce the work required to ship?

**Software engineering**

> It reduces work because a proof authorizes skipping something. A range bound lets you use narrower arithmetic; a support invariant lets you not store coordinates that cannot be nonzero; a dependency record lets a result survive an edit untouched. The savings come from the decisions the proof licenses, the way a type system lets a compiler drop runtime checks. The evidence has to cost less to obtain and maintain than those decisions save, and that is a measurement, not a promise.

**If pressed:** The same idea applies to bounded approximation: work can be skipped when the omitted contribution fits an accepted error budget. It does not follow that every approximate algorithm has a useful automatic bound or that every proof amortizes well. Measure first-use cost, repeated-use cost and invalidation frequency. [F, §10.3; D, §§8.5, 10.2](#clef-manuscripts).

**PLT**

A preservation theorem may permit replacing an operational construction with a cheaper one under a stated observation relation. If an invariant entails a check's success at its actual use site, the check may be removable; an exact reconstruction law may permit trading stored history for recomputation. Identities, lifetimes and premises must survive lowering. Zero loss of statistical geometry does not justify erasing an actual recovery resource. Semantic refinement establishes correctness of a replacement, not profitability. The latter requires a cost argument including proof acquisition, checking, reconstruction, retained state and invalidation.

## Questions that should decide the next experiment

### 51. Isn't this a collection of attractive local theorems with the hard integration hidden between them?

**Software engineering**

> Yes, that is the strongest objection, and the integration is the thing that has to be demonstrated. Each result has premises, and the preceding stage has to deliver exactly them: the right sample identity, arithmetic, model version and observation. The final evidence has to describe the binary that runs, not the source that was checked. Until that chain is inspectable end to end and survives real edits, the local theorems are a reading list, not a system.

**If pressed:** A checklist of individually true facts is insufficient. An exact solve of the wrong metric, a perfect proof about an obsolete model and a secure primitive used with reused randomness are all integration failures. The demonstration should inject those failures and show rejection at the responsible boundary, while accepting valid replacements and retaining unaffected work.

**PLT**

The sharp objection is that the difficult correspondence has merely moved into assumptions: a graph is checked, while its relationship to source behavior, foreign calls, emitted code or physical observations is asserted. A response must exhibit a chain of preservation or refinement judgments sharing artifact, state and observation identities. Each trusted boundary must be explicit, including unchecked encodings and imported results. Individually true lemmas do not compose if their premises describe different executions. The research burden is an end-to-end demonstration of binding and preservation; the expressive power of the graph is not evidence that its inhabitants satisfy those laws.

### 52. What is one experiment that would persuade an engineer without asking them to believe the whole theory?

**Software engineering**

> Build a small training service with a stated task, a stated set of admitted coordinates and a stated acceptance rule, and race it against credible baselines on full development cycles, search costs included. Then change the model, the sampler or the target, and show which evidence survived, which was invalidated and which candidate was rejected. Publish the artifacts, the resource accounting and the failed cases alongside the result. If the cost to reach a defensible result went down, an engineer does not need the theory to believe the number.

**If pressed:** Start with the offset-and-gain calibration because its metric and update can be checked independently. Extend to a meaningful domain workload only after that chain is observable. Give the baselines the same justified coordinate restrictions, data and quality criteria, then use ablations to isolate geometry, arithmetic and evidence reuse. The persuasive result is a measured reduction in the cost of reaching a defensible result.

**PLT**

Use the calibration $K=\begin{pmatrix}2&1\\1&1\end{pmatrix}$, $b=(2,1)^\mathsf T$, and $\ell(\alpha,\beta)=\tfrac12[(\alpha+1)^2+(\alpha+\beta+1)^2]$ at $(0,0)$. The solve gives $\delta=(1,0)$; its unit negative step reduces loss from $1$ to $0$. Replacing $K$ by $I$ gives $\delta=(2,1)$; the unit negative step raises loss to $2.5$ despite an exact solve. That direction is still infinitesimally descending, so the example distinguishes metric compliance and finite-step behavior from local descent. Add basis changes, omitted directions, compatible and incompatible singular systems, and stale evidence, recording the correct acceptance or rejection reason.

## Sources and claim boundaries

The answers distinguish **published mathematics**, **constructions in the current Clef manuscripts**, **proposed implementations**, and **performance or product targets**. The new restricted optimizer, resident Composer arrangement and ZK pathway are not presented here as completed production capabilities. Application examples describe what their contracts would need to establish. Historical demo counts and acceptance results in the August preparation are not new evidence for these October proposals.

### Clef manuscripts

These references name the current working manuscripts reviewed for this round, including their October additions. They are not a claim that every passage is already in an arXiv replacement. Local links assume sibling primary checkouts of `ship-of-theseus` and `arxiv-papers`.

| Key | Manuscript and relevant sections |
| --- | --- |
| A | [Adaptive Domain Models](../../arxiv-papers/adaptive-domain-models.md), §§2.3–2.5: support, restricted metric solve, conditioning and computed descent; §7: adaptive evidence; §9: evaluation and lifecycle cost |
| C | [Coexponential exploration](../../arxiv-papers/coexponential-exploration.md), §§5, 9.3, 10: protocols, joint metric assembly, contextual refinement, proof transport and replacement |
| N | [Negative and Fractional Types](../../arxiv-papers/negative-fractional-types-in-fidelity.md), §§2–3, 9–10: directed operations, value-specific cancellation, information geometry and quantum distinctions |
| F | [Fixed-Point Scaffolding](../../arxiv-papers/fixed-point-scaffolding.md), §§4–5, 7–10: preservation, unboxed realization, numerical premises, foreign calls and differential compilation |
| P | [Program Hypergraph](../../arxiv-papers/program-hypergraph-paper.md), §§2.4, 3–5, 8: joint obligations, support, target mapping and proposed geometry |
| D | [Decidable by Construction](../../arxiv-papers/decidable-by-construction.md), §§2, 5–8, 10: admitted proof procedures, modes, distributed error budgets and evaluation |
| T | [DTS/DMM](../../arxiv-papers/dts-dmm-paper.md): dimensional persistence, memory and representation contracts |

### Specification owners

**S.** `FidelityFramework/clef-lang-spec`, revision `03e7846596abc4ac258e7ddd13fbf5c9d3f18ba8`:

- [Backend Lowering Architecture, lines 20–65](https://forge.spkez.dev/FidelityFramework/clef-lang-spec/src/commit/03e7846596abc4ac258e7ddd13fbf5c9d3f18ba8/spec/backend-lowering-architecture.md#L20-L65): substrate interpretation and admission; arithmetic preservation.
- [Conformance, lines 75–90](https://forge.spkez.dev/FidelityFramework/clef-lang-spec/src/commit/03e7846596abc4ac258e7ddd13fbf5c9d3f18ba8/spec/conformance.md#L75-L90): proposition, region, representation, assumptions and checking mechanism; evidence adapters and invalidation.
- [Credential Authority, lines 14–47 and 61–64](https://forge.spkez.dev/FidelityFramework/clef-lang-spec/src/commit/03e7846596abc4ac258e7ddd13fbf5c9d3f18ba8/spec/credential-authority.md#L14-L64): protected root custody, bounded delegation and cryptographic profile ownership.

### External sources

- **U.** John Urschel, [On the Growth Factor of Random Matrices](https://arxiv.org/html/2610.06785v1), 5 October 2026. Theorem 1.2 concerns a fixed nonsingular real matrix with Haar preconditioning and no-pivot elimination. Theorem 1.4 and Corollary 1.5 concern Gaussian input and partial pivoting. Lemma 3.1 supplies the real beta-coordinate law.
- **K.** Jacek Karwowski, Frank Nielsen and Sam Staton, [Compositional Information Geometry of Probabilistic Programs](https://arxiv.org/html/2610.17886v1), 13 October 2026. §§4–5 give the geometric construction, §8 distinguishes observations and natural gradients, and §9 delineates further work.
- **Q1.** Karol Życzkowski and Hans-Jürgen Sommers, [Induced measures in the space of mixed quantum states](https://arxiv.org/pdf/quant-ph/0012101), §II.C and Appendix A: real and complex squared-coordinate laws.
- **Q2.** James Stokes et al., [Quantum Natural Gradient](https://arxiv.org/html/1909.02108v3): quantum geometric tensor and Fubini–Study geometry. Quantum-state geometry is an additional interpretation, not a consequence of matching one classical measurement law.
- **J.** [KEM-IND-CCA-Preserving Compilation of Jasmin's ML-KEM](https://arxiv.org/html/2511.11292v2): a specific probabilistic security-preservation result; the stated adversary excludes side channels.
- **H.** [HACL* overview](https://hacl-star.github.io/Overview.html): functional correctness, memory safety and secret independence are separately scoped properties.
- **Z.** [Halo2 explanation of proofs](https://zcash.github.io/halo2/concepts/proofs.html) and Jens Groth, [On the Size of Pairing-based Non-interactive Arguments](https://discovery.ucl.ac.uk/id/eprint/1501201/1/Groth_SNARK9.pdf): public statements, private witnesses and proof-system properties. These references supply vocabulary, not a backend selection or implementation claim for Clef.
- **R.** [NIST Hardware Roots of Trust](https://csrc.nist.gov/Projects/Hardware-Roots-of-Trust): the hardware, firmware and software basis of critical trust functions. The product motivation is [Braidpoint's post-quantum credential](https://braidpoint.tech/portfolio/post-quantum-credential/).

### Maintenance record

This companion belongs to the existing `scaffold/` preparation material. Its new-file justification is a dated rehearsal round for the two October papers and their consequences across the existing manuscript corpus; it does not replace the August answers or introduce another implementation owner.

Repository evidence used fresh/latest retrieval generation 131, snapshot `a82dabf4eaa29dcf0cd4e019339fe26a0738106f5eb03c2e21b2d71e875979a3`, with matching current snapshot and the sequence `schema → find → pgq → sources` for the specification excerpts. `ship-of-theseus` and `arxiv-papers` were outside the index, so bounded local reads were permitted. Manuscript working-tree additions were kept distinct from indexed specification evidence. Scoped LAN preparation contributed candidate challenges; the cited sources govern the answers.
