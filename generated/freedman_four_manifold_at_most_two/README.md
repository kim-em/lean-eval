# `freedman_four_manifold_at_most_two`

Freedman's at-most-two homeomorphism types theorem for simply connected 4-manifolds

- Problem ID: `freedman_four_manifold_at_most_two`
- Group: `formalization-evaluation`
- Status: `draft`
- Visible: yes
- Statement Revision: 1
- Tags: none
- Submitter: Edward Lockhart
- Notes: Stated against Tau Ceti (HomologicalOrientation, integralCohomology, integralCup): among any three closed simply connected oriented topological 4-manifolds with pairwise isometric intersection forms, at least two are homeomorphic (reflecting that homeomorphism type is completely determined by the intersection form together with the Z/2Z-valued Kirby–Siebenmann invariant).

- Source: M. H. Freedman, The topology of four-dimensional manifolds, J. Differential Geom. 17 (1982), no. 3, 357–453, Theorem 1.5; M. H. Freedman and F. Quinn, Topology of 4-Manifolds, Princeton Math. Ser. 39 (1990).
- Informal solution: By Freedman's classification theorem (1982, Theorem 1.5; completed with Quinn's proof of existence of normal bundles and the Kirby-Siebenmann invariant for all topological 4-manifolds in Freedman-Quinn 1990), two closed simply connected oriented topological 4-manifolds M_i, M_j enjoy an orientation-preserving homeomorphism realizing a given isometry Q_{M_i} = Q_{M_j} if and only if their Kirby-Siebenmann invariants ks(M_i), ks(M_j) in Z/2Z coincide (in which case normal surgery builds a topological h-cobordism between them, trivialized by Freedman's simply connected 5-dimensional topological h-cobordism theorem). By the pigeonhole principle on Z/2Z, at least two of M_1, M_2, M_3 share the same Kirby-Siebenmann invariant and are therefore homeomorphic.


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
