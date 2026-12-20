# `annals_exponential_mixing_implies_bernoulli`

Exponential mixing implies Bernoulli

- Problem ID: `annals_exponential_mixing_implies_bernoulli`
- Group: `formalization-evaluation`
- Status: `draft`
- Visible: yes
- Statement Revision: 1
- Tags: annals
- Submitter: Kim Morrison
- Notes: Stated against Tau Ceti's Hölder diffeomorphisms and finite-atlas C^r norms. M is a compact
Hausdorff smooth manifold without boundary modelled on `EuclideanSpace ℝ (Fin d)`, with its Borel
σ-algebra, and f is a C^{1+α} diffeomorphism (Tau Ceti's `HolderDiffeomorph I I M M 1 α`) for some
0 < α ≤ 1. The probability measure μ is smooth: in every chart it has a smooth positive density
against Lebesgue measure. Exponential mixing is the paper's (1.1): for some r ∈ ℕ, C and η > 0,
the correlation of C^r observables φ, ψ at time n is at most C e^{-ηn} ‖φ‖_{C^r} ‖ψ‖_{C^r}, with
the C^r norm `ContMDiffMap.finiteAtlasSeminorm` of some compact chart atlas (all atlases give
equivalent norms). Bernoulli is the paper's definition: isomorphism mod 0 (Tau Ceti's
`IsIsomorphicModNull`) with the two-sided shift on `ℤ → Fin ℓ` with a product measure.

- Source: D. Dolgopyat, A. Kanigowski and F. Rodriguez Hertz, `Exponential mixing implies Bernoulli`, Annals of Math, 199 (3) 2024, 1225–1292, https://doi.org/10.4007/annals.2024.199.3.5 (arXiv:2106.03147). Theorem 1.1.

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
