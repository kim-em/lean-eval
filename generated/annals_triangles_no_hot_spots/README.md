# `annals_triangles_no_hot_spots`

Euclidean triangles have no hot spots

- Problem ID: `annals_triangles_no_hot_spots`
- Group: `formalization-evaluation`
- Status: `draft`
- Visible: yes
- Statement Revision: 1
- Tags: annals
- Submitter: Kim Morrison
- Notes: Stated against Tau Ceti's Neumann spectrum. The triangle is an `Affine.Triangle` in
`EuclideanSpace ℝ (Fin 2)`; the closed triangle is the convex hull of its vertices and T its
interior. The second Neumann eigenvalue is Tau Ceti's
`PDE.mixedEigenvalue volume T ∅ (fun _ ↦ 1) 0 0 1` (min-max eigenvalues of -Δ with no Dirichlet
part, indexed from 0), and a second Neumann eigenfunction is a nonzero u ∈ H¹(T) with
∫ ∇u · ∇v = μ₂ ∫ u v for every v ∈ H¹(T). Since u is only defined almost everywhere, the conclusion
is stated for any f continuous on the closed triangle and equal to u almost everywhere on T: every
maximum or minimum point of f over the closed triangle lies on the boundary.

- Source: C. Judge and S. Mondal, `Euclidean triangles have no hot spots`, Annals of Math, 191 (1) 2020, 167–211, https://doi.org/10.4007/annals.2020.191.1.3, with `Erratum: Euclidean triangles have no hot spots`, Annals of Math, 195 (1) 2022, 337–362, https://doi.org/10.4007/annals.2022.195.1.5 (arXiv:1802.01800). The hot spots conjecture for triangles.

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
