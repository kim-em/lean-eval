# `gabai_property_r`

Gabai's Property R theorem

- Problem ID: `gabai_property_r`
- Group: `formalization-evaluation`
- Status: `draft`
- Visible: yes
- Statement Revision: 1
- Tags: none
- Submitter: Edward Lockhart
- Notes: Stated against Tau Ceti (TauCeti.GabaiPropertyRTheorem spelled out): every smooth knot in S^3 not smoothly ambient isotopic to the unknot has Property R, meaning longitudinal 0-surgery along it is never homeomorphic to S^1 x S^2.

- Source: D. Gabai, Foliations and the topology of 3-manifolds. III, J. Differential Geom. 26 (1987), no. 3, 479–536, Corollary 8.3.
- Informal solution: Let K be a nontrivial smooth knot in S^3 and let S be a minimal-genus Seifert surface for K, so g(S) = g(K) >= 1. Capping boundary(S) with a meridian disk of the Dehn-filling solid torus produces a closed orientable surface S_hat of genus g(K) >= 1 generating H_2(Y_0; Z) in the 0-surgery Y_0. Constructing a sutured manifold hierarchy on the knot complement cut along S, Gabai (1987) produces a finite-depth taut foliation on Y_0 having S_hat as a compact leaf. By Gabai's Corollary 8.3, every embedded oriented nonseparating closed surface in Y_0 has genus at least g(K) >= 1, whereas S^1 x S^2 has an embedded nonseparating sphere, so Y_0 cannot be homeomorphic to S^1 x S^2.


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
