# `freedman_four_manifold_realization`

Freedman's realization theorem for unimodular intersection forms of 4-manifolds

- Problem ID: `freedman_four_manifold_realization`
- Group: `formalization-evaluation`
- Status: `draft`
- Visible: yes
- Statement Revision: 1
- Tags: none
- Submitter: Edward Lockhart
- Notes: Stated against Tau Ceti (HomologicalOrientation, integralCohomology, integralCup, IntegralLattice): every unimodular symmetric integral lattice is realized as the integral intersection form of a closed simply connected oriented topological 4-manifold.

- Source: M. H. Freedman, The topology of four-dimensional manifolds, J. Differential Geom. 17 (1982), no. 3, 357–453, Theorem 1.5; see also M. H. Freedman and F. Quinn, Topology of 4-Manifolds, Princeton Math. Ser. 39 (1990).
- Informal solution: Given a unimodular symmetric integral lattice L of rank r, plumb disk bundles over S^2 according to a matrix of L (adding 2-handles along a framed link in S^3 = boundary(B^4) whose linking matrix represents L) to construct a compact simply connected smooth 4-manifold W^4 with intersection form L and boundary Sigma^3 an integral homology 3-sphere (since det(L) = +/- 1). Using Casson handles and Freedman's disk embedding theorem (showing every flexible Casson handle is topologically homeomorphic to the standard open 2-handle D^2 x R^2 via infinite Bing-Whitehead decomposition-space shrinking), Freedman proves every integral homology 3-sphere Sigma^3 bounds a compact contractible topological 4-manifold C^4. Gluing W^4 and C^4 along Sigma^3 produces a closed simply connected oriented topological 4-manifold M with intersection form isometric to L.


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
