# `voevodsky_norm_residue`

Voevodsky's norm residue isomorphism theorem (Bloch–Kato conjecture)

- Problem ID: `voevodsky_norm_residue`
- Group: `formalization-evaluation`
- Status: `draft`
- Visible: yes
- Statement Revision: 1
- Tags: none
- Submitter: Edward Lockhart
- Notes: Stated against Tau Ceti (KummerCoeff, kummerMapCanonical, TopPairing.cup, ContinuousCohomology.degreeZeroClass): for every field F, integer m invertible in F, and n >= 0, the mod-m Milnor K-group K_n^M(F) / m is isomorphic to continuous Galois cohomology H^n_cont(G_F, mu_m^(tensor n)) via an isomorphism sending every pure Milnor symbol {u_0, ..., u_{n-1}} mod m to the iterated cup product of Kummer classes.

- Source: V. Voevodsky, On motivic cohomology with Z/l-coefficients, Ann. of Math. (2) 174 (2011), no. 1, 401–438; V. Voevodsky, Motivic cohomology with Z/2-coefficients, Publ. Math. Inst. Hautes Études Sci. 98 (2003), 59–104; M. Rost, Chain lemma for splitting fields of symbols (1998); C. Haesemeyer and C. A. Weibel, The Norm Residue Theorem in Motivic Cohomology, Ann. of Math. Stud. 200, Princeton Univ. Press (2019).
- Informal solution: First verify Tate's Steinberg relation kappa(u) cup kappa(1 - u) = 0 in H^2(G_F, mu_m^(tensor 2)) so the Galois symbol h_{F, m}^n is well-defined, and reduce by primary decomposition and standard Kummer/transfer exact sequences from arbitrary m invertible in F to prime l != char(F), and by limit/reduction arguments to characteristic 0. Induct on n (with n = 0 trivial and n = 1 Kummer theory). Assuming the Bloch-Kato conjecture in degree n - 1 over all fields over F, compare motivic cohomology H^{p, q}(X, Z/l) and étale cohomology via the Beilinson-Lichtenbaum conjecture (proved equivalent in weight <= n - 1 by Suslin-Voevodsky) and prove Hilbert's Theorem 90 in weight n: for any pure symbol a = {a_1, ..., a_n} in K_n^M(F)/l with a nonzero, Rost builds a norm variety X_a: a smooth projective l-generic splitting variety of dimension d = l^(n-1) - 1 whose characteristic number s_d(X_a) is not divisible by l^2, and a Rost motive summand (constructed via Voevodsky's motivic Steenrod operations and Margolis homology of the Cech simplicial scheme C(X_a)), proving exactness of the Bloch-Kato splitting sequence and yielding bijectivity in degree n.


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
