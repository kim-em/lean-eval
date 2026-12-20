# `annals_fully_nonlinear_l_infinity`

L-infinity estimates for fully non-linear equations on Hermitian manifolds

- Problem ID: `annals_fully_nonlinear_l_infinity`
- Group: `formalization-evaluation`
- Status: `draft`
- Visible: yes
- Statement Revision: 1
- Tags: annals
- Submitter: Kim Morrison
- Holes (2): `FullyNonlinearLInfinity.theorem_1` (theorem), `FullyNonlinearLInfinity.corollary_1` (theorem)
- Notes: Stated against Tau Ceti's complex Hessian equation: admissible pairs `IsAdmissiblePair` with the
structural condition `HasStructuralConstant` (∏ ∂f/∂λ_j ≥ γ), the equation `IsNormalizedSolution`
with c = 1, the eigenvalues `relEigenvalueFunction` of ω + i∂∂̄φ relative to ω, admissible
potentials `IsAdmissiblePotential`, and integrals `formPowIntegral` against ω^n. The structural
conditions take f to be C¹ on an open cone Γ (the paper states no regularity); positivity of f on
Γ, which the paper assumes, is a separate hypothesis of Theorem 1. F is smooth, as in the paper.
The constant C is uniform over all admissible pairs with the given γ, as in the paper. Corollary 1
writes ∫ (ω + i∂∂̄φ)^n as ∫ det(h_φ) ω^n, with det(h_φ) = ∏ λ_j. X is compact, Hausdorff and
connected.

- Source: B. Guo and D. H. Phong, `On L^∞ estimates for fully non-linear partial differential equations`, Annals of Math, 200 (1) 2024, 365–398, https://doi.org/10.4007/annals.2024.200.1.6 (arXiv:2204.12549). Theorem 1 and Corollary 1.

Do not modify `Challenge.lean` or `Solution.lean`. Those files are part of the
trusted benchmark and fixed by the repository.

This is a multi-hole problem: the challenge declares multiple `def`s,
`instance`s, and/or `theorem`s as `sorry`. Fill all of them in
`Submission.lean` (under `namespace Submission`) for comparator to accept
your solution.

Participants may use declarations from the existing Mathlib imports. Broadening
the import header (especially to `import Mathlib`) can change elaboration of the
fixed statement; any added import must leave `lake build Solution` green. Helper
code not available through compatible imports must be inlined into the workspace.

`lake test` runs comparator for this problem. The command expects a comparator
binary in `PATH`, or in the `COMPARATOR_BIN` environment variable.
