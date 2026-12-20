# `annals_surface_measures_of_maximal_entropy`

Measures of maximal entropy for surface diffeomorphisms

- Problem ID: `annals_surface_measures_of_maximal_entropy`
- Group: `formalization-evaluation`
- Status: `draft`
- Visible: yes
- Statement Revision: 1
- Tags: annals
- Submitter: Kim Morrison
- Notes: Stated against Tau Ceti's measure-theoretic entropy. The surface is a compact smooth manifold
without boundary modelled on `EuclideanSpace ℝ (Fin 2)`, with a compatible metric and its Borel
σ-algebra, and f is a C^∞ diffeomorphism with positive topological entropy (Mathlib's
`coverEntropy f univ`). Measures of maximal entropy are Tau Ceti's `IsMeasureOfMaximalEntropy`.
The statement has three parts: the ergodic measures of maximal entropy form a finite set; if some
point has dense forward and backward orbits (the paper's topological transitivity) there is exactly
one measure of maximal entropy; if f is topologically mixing (Tau Ceti's `IsTopologicallyMixing`)
there is exactly one, and it is isomorphic mod 0 (Tau Ceti's `IsIsomorphicModNull`) to the two-sided
shift with a product measure on a countable alphabet.

- Source: J. Buzzi, S. Crovisier and O. Sarig, `Measures of maximal entropy for surface diffeomorphisms`, Annals of Math, 195 (2) 2022, 421–508, https://doi.org/10.4007/annals.2022.195.2.2 (arXiv:1811.02240). Main Theorem, §1.1.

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
