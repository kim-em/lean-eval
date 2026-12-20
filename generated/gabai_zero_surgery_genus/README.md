# `gabai_zero_surgery_genus`

Gabai's zero-surgery genus theorem

- Problem ID: `gabai_zero_surgery_genus`
- Group: `formalization-evaluation`
- Status: `draft`
- Visible: yes
- Statement Revision: 1
- Tags: none
- Submitter: Edward Lockhart
- Notes: Stated against Tau Ceti (TauCeti.GabaiZeroSurgeryGenusTheorem): for every smooth knot K in S^3, the minimal genus of any generator of H_2 of the longitudinal 0-surgery on K equals the Seifert genus of K.

- Source: D. Gabai, Foliations and the topology of 3-manifolds. III, J. Differential Geom. 26 (1987), no. 3, 479–536, Corollary 8.3.
- Informal solution: Capping a minimal-genus Seifert surface S of K with a meridian disk of the surgery solid torus gives a closed oriented embedded surface S_hat in the 0-surgery Y_0 of genus g(K) representing a generator of H_2(Y_0; Z) = Z, establishing the upper bound minimalGenus(c) <= g(K). For the reverse inequality (nontrivial when g(K) >= 1), Gabai (1987) uses taut sutured manifold hierarchies on the exterior of K decomposed along S to construct a taut foliation of Y_0 extending S_hat as a compact leaf (transverse to the core of the surgery solid torus). By Thurston's theorem that compact leaves of taut foliations minimize the Thurston norm in their homology class (and Gabai's equality of singular and embedded Thurston norms, 1983), no embedded connected orientable surface representing +/- [S_hat] can have genus strictly smaller than g(S_hat) = g(K). This norm argument covers g(K) >= 2; for g(K) = 1 it does not exclude a sphere (both have norm 0), and one uses instead Gabai's conclusion that Y_0 is prime and the compact torus leaf is pi_1-injective, so Y_0 is not S^2 x S^1 and contains no nonseparating sphere.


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
