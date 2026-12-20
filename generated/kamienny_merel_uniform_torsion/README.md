# `kamienny_merel_uniform_torsion`

Kamienny–Merel uniform boundedness of elliptic curve torsion

- Problem ID: `kamienny_merel_uniform_torsion`
- Group: `formalization-evaluation`
- Status: `draft`
- Visible: yes
- Statement Revision: 1
- Tags: none
- Submitter: Edward Lockhart
- Notes: For every d >= 1, there exists a uniform bound B such that for every number field K with [K : Q] <= d and every elliptic curve E over K, the K-rational torsion subgroup E(K)_tors (represented via Mathlib's WeierstrassCurve.Affine.Point, which includes the point at infinity 0) is finite and has cardinality at most B. Stated with zero new definitions on top of Mathlib.

- Source: L. Merel, Bornes pour la torsion des courbes elliptiques sur les corps de nombres, Invent. Math. 124 (1996), 437–449; building on B. Mazur, Modular curves and the Eisenstein ideal, Publ. Math. IHÉS 47 (1977), 33–186, and S. Kamienny, Torsion points on elliptic curves and q-coefficients of modular forms, Invent. Math. 109 (1992), 221–229.
- Informal solution: By an argument of Faltings and Frey, uniform boundedness of |E(K)_tors| reduces to showing that no elliptic curve over a number field of degree d has a K-rational point of prime order p > p_0(d). Such a point gives a K-point of X_1(p) and hence a point of the symmetric power X_0(p)^(d). Following Mazur and Kamienny, Merel maps X_0(p)^(d) to the winding quotient J_e of J_0(p) (which has rank 0 by Kolyvagin-Logachev), proves this map is a formal immersion at the cusp infinity for large p by showing T_1, ..., T_d act linearly independently on the winding element (modular symbols), and concludes that for d > 1 there is no such torsion point when p > d^(3 d^2). Degree 1 is Mazur's theorem.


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
