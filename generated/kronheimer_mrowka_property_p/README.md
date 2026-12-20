# `kronheimer_mrowka_property_p`

Kronheimer–Mrowka Property P theorem

- Problem ID: `kronheimer_mrowka_property_p`
- Group: `formalization-evaluation`
- Status: `draft`
- Visible: yes
- Statement Revision: 1
- Tags: none
- Submitter: Edward Lockhart
- Notes: Stated against Tau Ceti (TauCeti.KronheimerMrowkaPropertyPTheorem spelled out): every smooth knot in S^3 not smoothly ambient isotopic to the unknot has Property P (no nontrivial Dehn surgery along it produces a simply connected 3-manifold).

- Source: P. B. Kronheimer and T. S. Mrowka, Witten's conjecture and Property P, Geom. Topol. 8 (2004), 295–310; M. Culler, C. McA. Gordon, J. Luecke, and P. B. Shalen, Dehn surgery on knots, Ann. of Math. (2) 125 (1987), 237–300.
- Informal solution: Let K be a nontrivial smooth knot in S^3. By the cyclic surgery theorem (Culler-Gordon-Luecke-Shalen 1987), any nontrivial surgery with trivial fundamental group must have slope +/- 1 (replacing K by its mirror, assume +1-surgery Y_1). By Gabai's taut foliation existence theorem (1983/1987) applied to a minimal-genus Seifert surface (genus g >= 1 since K is nontrivial), the 0-surgery Y_0 carries a smooth taut foliation, which by Eliashberg-Thurston (1998) perturbs to a weakly symplectically fillable contact structure; gluing a symplectic cap (Eliashberg 2004 / Etnyre 2004) embeds Y_0 as a separating hypersurface inside a closed symplectic 4-manifold X with b_2^+ > 1. Using Taubes's nonvanishing of Seiberg-Witten invariants for symplectic 4-manifolds, Kronheimer-Mrowka's Witten-type relation between Seiberg-Witten and SO(3) Donaldson/instanton Floer invariants, and Floer's exact surgery triangle connecting S^3, Y_0, and Y_1, one obtains a nontrivial projective SU(2) representation of pi_1(Y_1) that lifts to SU(2), proving pi_1(Y_1) != 1.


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
