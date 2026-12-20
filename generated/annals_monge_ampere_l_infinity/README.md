# `annals_monge_ampere_l_infinity`

L-infinity estimates for complex Monge–Ampère and fully non-linear equations on Kähler manifolds

- Problem ID: `annals_monge_ampere_l_infinity`
- Group: `formalization-evaluation`
- Status: `draft`
- Visible: yes
- Statement Revision: 1
- Tags: annals
- Submitter: Kim Morrison
- Holes (6): `MongeAmpereLInfinity.theorem_1` (theorem), `MongeAmpereLInfinity.theorem_1_rescaled` (theorem), `MongeAmpereLInfinity.theorem_2` (theorem), `MongeAmpereLInfinity.theorem_4` (theorem), `MongeAmpereLInfinity.theorem_5` (theorem), `MongeAmpereLInfinity.theorem_6` (theorem)
- Notes: Stated against Tau Ceti's complex Hessian equation: admissible pairs `IsAdmissiblePair` with the
structural condition `HasStructuralConstant` (∏ ∂f/∂λ_j ≥ γ), the equation `IsNormalizedSolution`
(c > 0, F continuous, φ of class C², λ ∈ Γ, f(λ) = c e^F pointwise, sup φ = 0 attained), the
eigenvalues `relEigenvalueFunction` of ω_t + i∂∂̄φ relative to ω_X, the normalization
`IsNormalizedHessianDensity` (∫ e^{nF} ω_X^n = ∫ ω_X^n), the entropy `hessianEntropy`, integrals
`formPowIntegral` against ω^n, the backgrounds `degeneratingKahlerForm` χ ω_X t = χ + t ω_X with
volumes `degeneratingKahlerVolume`, and the Gårding cones `hessianCone`. Theorem 1 appears twice:
`theorem_1` as stated in the paper (right-hand side e^F with F normalised), and
`theorem_1_rescaled` in the form its proof establishes (right-hand side c e^F with c^n bounded),
which implies the first and follows from it applied to (f / c, Γ) with structural constant γ / A. The energy of Theorem 2 is the paper's (1.8),
V_t⁻¹ ∫ (-φ) f(λ)^n ω_X^n. The Monge–Ampère and Hessian equations of Theorems 4 and 6 are the
equations of the pairs ((∏ λ_j)^{1/n}, Γ_n) and ((σ_k / binom(n, k))^{1/k}, Γ_k), that is
(ω_t + i∂∂̄φ)^n = c^n e^{nF} ω_X^n and (ω_t + i∂∂̄φ)^k ∧ ω_X^(n-k) = c^k e^{kF} ω_X^n. Constants are
uniform over t ∈ (0, 1] and over all admissible pairs with the given γ. X is compact, Hausdorff
and connected; without connectedness the statements are false.

- Source: B. Guo, D. H. Phong and F. Tong, `On L^∞ estimates for complex Monge–Ampère equations`, Annals of Math, 198 (1) 2023, 393–418, https://doi.org/10.4007/annals.2023.198.1.4 (arXiv:2106.02224). Theorems 1, 2, 4, 5 and 6, numbered as in the arXiv text.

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
