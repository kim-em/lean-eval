# `annals_ellipse_spectral_rigidity`

One can hear the shape of ellipses of small eccentricity

- Problem ID: `annals_ellipse_spectral_rigidity`
- Group: `formalization-evaluation`
- Status: `draft`
- Visible: yes
- Statement Revision: 1
- Tags: annals
- Submitter: Kim Morrison
- Notes: Stated against Tau Ceti's min-max eigenvalues of the Laplacian. The Dirichlet spectrum is
`TauCeti.PDE.dirichletEigenvalue volume Ω (fun _ ↦ 1) 0 0 k` and the Neumann spectrum is
`TauCeti.PDE.mixedEigenvalue volume Ω ∅ (fun _ ↦ 1) 0 0 k`, both the eigenvalues of -Δ listed from
k = 0 in nondecreasing order with multiplicity; isospectral means these sequences agree. A smooth
domain is a connected bounded open set {ρ < 0} for a C^∞ function ρ with nonvanishing derivative
on {ρ = 0}. The ellipse with semi-axes a ≥ b > 0 is {(x₀/a)² + (x₁/b)² < 1}, of eccentricity
√(1 - (b/a)²). One ε serves both boundary conditions, and isometric means the image of the ellipse
under an isometry of the plane.

- Source: H. Hezari and S. Zelditch, `One can hear the shape of ellipses of small eccentricity`, Annals of Math, 196 (3) 2022, 1083–1134, https://doi.org/10.4007/annals.2022.196.3.4 (arXiv:1907.03882). Theorem 1.1.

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
