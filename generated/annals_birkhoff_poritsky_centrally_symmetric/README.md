# `annals_birkhoff_poritsky_centrally_symmetric`

The Birkhoff-Poritsky conjecture for centrally-symmetric billiard tables

- Problem ID: `annals_birkhoff_poritsky_centrally_symmetric`
- Group: `formalization-evaluation`
- Status: `draft`
- Visible: yes
- Statement Revision: 1
- Tags: annals
- Submitter: Kim Morrison
- Notes: Stated against Tau Ceti's `StrictConvexBilliardTable`, additionally assumed C² with χ'' ≠ 0, and its lifted
billiard map `nextCollision` on the strip ℝ × (-1, 1), in the coordinates (s, v = cos δ), where the
boundary {δ = 0} is {v = 1}. Rotational invariant curves are taken as invariant graphs
(`IsInvariantGraph`) with rotation numbers `IsInvariantGraph.rotationNumber`; by Birkhoff's theorem
every rotational invariant curve of the billiard map is a graph, as the paper recalls in Section 3.
The curve α of 4-periodic orbits is a graph ψ₀ of rotation number 1/4 on which the fourth iterate
of the lift is a deck translation. The foliation of the domain {ψ₀(s) < v < 1} is a family of
invariant graphs partitioning it. Central symmetry and ellipses are defined inline.

- Source: M. Bialy and A. E. Mironov, `The Birkhoff-Poritsky conjecture for centrally-symmetric billiard tables`, Annals of Math, 196 (1) 2022, 389–413, https://doi.org/10.4007/annals.2022.196.1.2 (arXiv:2008.03566). Theorem 1.1.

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
