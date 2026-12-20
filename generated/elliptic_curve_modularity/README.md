# `elliptic_curve_modularity`

The modularity theorem for elliptic curves over Q

- Problem ID: `elliptic_curve_modularity`
- Group: `formalization-evaluation`
- Status: `draft`
- Visible: yes
- Statement Revision: 1
- Tags: none
- Submitter: Edward Lockhart
- Notes: Stated against Mathlib's WeierstrassCurve.LFunction (computed via local minimal models at every prime) and Tau Ceti's HeckeRing.GL2.Newform: every elliptic curve over Q has Hasse–Weil L-function coefficients matching the q-expansion of a weight-2 cuspidal newform of some positive level N with trivial nebentypus.

- Source: A. Wiles, Modular elliptic curves and Fermat's last theorem, Ann. of Math. (2) 141 (1995), 443–551; R. Taylor and A. Wiles, Ring-theoretic properties of certain Hecke algebras, Ann. of Math. (2) 141 (1995), 553–572; C. Breuil, B. Conrad, F. Diamond, and R. Taylor, On the modularity of elliptic curves over Q: wild 3-adic exercises, J. Amer. Math. Soc. 14 (2001), no. 4, 843–939.
- Informal solution: Follow Breuil-Conrad-Diamond-Taylor, building on Wiles and Taylor-Wiles. If the mod-5 representation rho_{E,5} restricted to Gal(Q_bar/Q(sqrt 5)) is irreducible, its modularity (via Wiles's 3-5 switch and BCDT's residual mod-5 results) and 5-adic modularity lifting give modularity of E. If rho_{E,3} restricted to Gal(Q_bar/Q(sqrt -3)) is absolutely irreducible, Langlands-Tunnell (PGL_2(F_3) = S_4 is solvable) gives residual modularity and 3-adic modularity lifting (R = T via Taylor-Wiles patching, extended by Diamond, Conrad-Diamond-Taylor and BCDT, who classify the potentially Barsotti-Tate 3-adic deformations with wild inertia at 3) gives modularity of E. The remaining exceptional curves, where neither condition holds, are handled separately in BCDT. In all cases one obtains a weight-2 newform f with trivial character and L(E, s) = L(f, s); Carayol's local-global compatibility identifies a_n(E) with a_n(f) for every n, including at the bad primes.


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
