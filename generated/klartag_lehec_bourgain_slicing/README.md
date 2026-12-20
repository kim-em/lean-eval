# `klartag_lehec_bourgain_slicing`

Klartag–Lehec resolution of Bourgain's slicing problem

- Problem ID: `klartag_lehec_bourgain_slicing`
- Group: `formalization-evaluation`
- Status: `draft`
- Visible: yes
- Statement Revision: 1
- Tags: none
- Submitter: Edward Lockhart
- Notes: Pure Mathlib statement: there exists an absolute constant C > 0 such that for every dimension n ≥ 1 and every compact convex set K ⊂ ℝⁿ with nonempty interior, the affine-invariant isotropic constant L_K = (det Cov(K))^{1/(2n)} / vol_n(K)^{1/n} satisfies L_K ≤ C.

- Source: B. Klartag and J. Lehec, Affirmative resolution of Bourgain's slicing problem using Guan's bound, Geom. Funct. Anal. 35 (2025), 1147–1168, Theorem 1.2 (arXiv:2412.15044); Q. Guan, A note on Bourgain's slicing problem (arXiv:2412.09075, 2024); see also J. Bourgain, Amer. J. Math. 108 (1986), 1467–1476; R. Eldan, Geom. Funct. Anal. 23 (2013), 532–569; Y. Chen, J. Amer. Math. Soc. 34 (2021), 283–309; B. Klartag, Invent. Math. 233 (2023), 1311–1338; P. Bizeul, The slicing conjecture via small ball estimates (arXiv:2501.06854, 2025).
- Informal solution: Let L_n = sup_K L_K be the worst-case isotropic constant in dimension n; it suffices to show sup_n L_n < ∞. Run Eldan's stochastic localization from the uniform probability measure μ on an isotropic convex body K: d log p_t(x) = ⟨x - a_t, dW_t⟩ - |x - a_t|²/2 dt, with barycenter a_t and covariance matrix A_t = Cov(p_t). Each p_t is log-concave and t-strongly log-concave, and μ = E[p_t dx]. Guan's estimate controls the second moment of the covariance, E Tr(A_t²) = O(n), along the process. Klartag and Lehec combine it with Milman's M-ellipsoid / small-ball estimates for isotropic convex bodies to compare μ with the Gaussian-tilted measures p_T at time T ≍ 1/L_n², through the expected relative entropy E[D(p_T dx || μ)], and obtain a self-improving inequality for L_n which forces sup_n L_n < ∞. The argument bounds the isotropic constant only; it does not give a dimension-free bound on the KLS constant.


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
