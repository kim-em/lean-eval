# `connes_injective_iff_afd`

Connes's equivalence of injectivity and hyperfiniteness for von Neumann algebras

- Problem ID: `connes_injective_iff_afd`
- Group: `formalization-evaluation`
- Status: `draft`
- Visible: yes
- Statement Revision: 1
- Tags: none
- Submitter: Edward Lockhart
- Notes: A von Neumann algebra M on a separable complex Hilbert space H admits a contractive linear projection E : B(H) -> B(H) onto M (which by Tomiyama's theorem is equivalent to injectivity / existence of a conditional expectation from B(H) onto M) if and only if M is approximately finite-dimensional (generated via the double commutant by an increasing sequence of finite-dimensional unital *-subalgebras of B(H)). Stated with zero custom definitions on top of Mathlib.

- Source: A. Connes, Classification of injective factors. Cases II_1, II_infinity, III_lambda, lambda != 1, Ann. of Math. (2) 104 (1976), no. 1, 73–115, Theorem 6 and Corollary 7; J. Tomiyama, On the projection of norm one in W*-algebras, Proc. Japan Acad. 33 (1957), 608–612.
- Informal solution: For AFD => injective, average Ad(u) over the compact unitary group of each finite-dimensional *-subalgebra F_n to obtain a norm-one projection of B(H) onto the commutant F_n'; a pointwise ultraweak cluster point of these projections along a free ultrafilter is a norm-one projection of B(H) onto the intersection of the F_n', which is M'. Hence M' is injective, and so is M = M'' (injectivity passes to commutants; Tomiyama, Arveson). For injective => AFD on a separable Hilbert space (Connes 1976), reduce via direct integral decomposition into factors, then via Takesaki's crossed-product duality for type III factors and tensor-product structure for type II_infinity to the crucial case of a separable injective II_1 factor N: composing the trace of N with a conditional expectation B(L^2(N)) -> N (Tomiyama) gives a hypertrace, from which Connes's noncommutative Day-Namioka/Følner argument produces approximate matrix subalgebras, shows N has property Gamma and is McDuff (N = N tensor R), and builds an exhausting tower of finite-dimensional *-subalgebras.


Do not modify `Challenge.lean` or `Solution.lean`. Those files are part of the
trusted benchmark and fixed by the repository.

Write your solution in `Submission.lean` and any additional local modules under
`Submission/`.

Participants may use declarations from the existing Mathlib imports. Broadening
the import header (especially to `import Mathlib`) can change elaboration of the
fixed statement; any added import must leave `lake build Solution` green. Helper
code not available through compatible imports must be inlined into the workspace.

Multi-file submissions are allowed through `Submission.lean` and additional local
modules under `Submission/`.

`lake test` runs comparator for this problem. The command expects a comparator
binary in `PATH`, or in the `COMPARATOR_BIN` environment variable.
