# `agol_virtual_haken`

Agol's virtual Haken theorem

- Problem ID: `agol_virtual_haken`
- Group: `formalization-evaluation`
- Status: `draft`
- Visible: yes
- Statement Revision: 1
- Tags: none
- Submitter: Edward Lockhart
- Notes: Stated against Tau Ceti (TauCeti.VirtualHakenConjecture.{0} spelled out): every closed connected smooth hyperbolic 3-manifold admits a connected finite-sheeted Haken cover.

- Source: I. Agol, The virtual Haken conjecture (with an appendix by I. Agol, D. Groves, and J. Manning), Doc. Math. 18 (2013), 1045–1087; building on J. Kahn and V. Markovic, Immersed essential surfaces in closed hyperbolic 3-manifolds, Ann. of Math. (2) 175 (2012), 1127–1190, and D. T. Wise, The Structure of Groups with a Quasiconvex Hierarchy, Ann. of Math. Stud. 209 (2021).
- Informal solution: Let G = pi_1(M) for a closed hyperbolic 3-manifold M (passing first to an orientable double cover if needed). By Kahn and Markovic (2012), M contains enough ubiquitous pi_1-injective quasi-Fuchsian immersed closed surfaces to separate points on the boundary at infinity of H^3, which via Sageev's construction gives a proper cocompact action of G on a CAT(0) cube complex X (Bergeron-Wise 2012). Agol (2013) proves that every hyperbolic group acting properly and cocompactly on a CAT(0) cube complex is virtually special in the sense of Haglund and Wise (inducing the cube complex hierarchy via Wise's malnormal special quotient theorem and the Agol-Groves-Manning weak separation / coloring theorem). A finite-index special subgroup of G embeds into a right-angled Artin group, has positive first Betti number (and separable quasiconvex surface subgroups), so the corresponding finite-sheeted cover of M contains an embedded two-sided incompressible surface and is Haken.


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
