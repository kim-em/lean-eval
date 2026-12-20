# `off_diagonal_ramsey_lower_bound`

Ma–Shen–Xie: exponential improvement for off-diagonal Ramsey lower bounds

- Problem ID: `off_diagonal_ramsey_lower_bound`
- Group: `formalization-evaluation`
- Status: `draft`
- Visible: yes
- Statement Revision: 1
- Tags: none
- Submitter: Raj Parekh
- Notes: Pure Mathlib statement with no helper definitions, encoding red–blue colorings of K_n by G and Gᶜ (matching LeanEval.Combinatorics.Ramsey). Since p ↦ Real.log p / Real.log (1 - p) maps (0, 1/2) bijectively onto (1, ∞) with M_C = p^(-1/2) > √2, taking (C, p) explicitly avoids Classical.choose. Using ⌈C * (ℓ : ℝ)⌉₊ matches Theorem 1.1 directly under any rounding convention, and ℓ₀ ≥ 2 guarantees ℓ, ⌈C * ℓ⌉₊ ≥ 2, avoiding CliqueFree 0/1 degeneracies.

- Source: J. Ma, W. Shen, and S. Xie, An exponential improvement for Ramsey lower bounds, Invent. Math. 245 (2026), no. 2, 1059–1115 (doi:10.1007/s00222-026-01421-9, arXiv:2507.12926), Theorem 1.1. Classical baseline: P. Erdős, Bull. Amer. Math. Soc. 53 (1947), 292–294; J. Spencer, J. Combin. Theory Ser. A 18 (1975), 108–115. Subsequent simplified proof: Z. Hunter, A. Milojević, and B. Sudakov, Gaussian random graphs and Ramsey numbers, arXiv:2512.17718 (2025).
- Informal solution: Ma, Shen, and Xie (Invent. Math. 245(2):1059–1115, 2026; arXiv:2507.12926) prove Theorem 1.1 via the random sphere graph G_{k,p}(n) on S^k ⊂ ℝ^{k+1} with k = D² ℓ² (ℓ₀ ≫ D ≫ C): sample n i.i.d. uniform vertices on S^k and color x_i x_j red iff ⟨x_i, x_j⟩ ≤ -c_{k,p}/√k, where c_{k,p} = Φ⁻¹(1 - p) + O(1/k) gives edge probability p ∈ (p_C, 1/2). By the union bound (Theorem 3.1), ε = M_C³ ε₀/(6D) reduces Theorem 1.1 to red ℓ-clique and blue ⌈Cℓ⌉-clique probabilities ≤ (p_C - ε₀ ℓ/√k)^{C(ℓ,2)} and (1 - p_C - ε₀ ℓ/√k)^{C(⌈Cℓ⌉,2)}. Calling tuples perfect if |π_{[i]}(x_{i+1})| ≤ α_C √(ℓ/k), Beta projection concentration (Lemma 4.2) and faithful reordering show non-perfect tuples add only a (1 + 2^{-Cℓ}) factor (Theorems 7.1, 7.5). Factoring into neighborhood ratios Q_{[s]} and applying spherical-cap asymptotics (Lemma 4.3) yields Theorem 6.2; dual-basis spectral bounds (Lemma 8.4) and truncated-normal expectations give, for a perfect red clique x_{[s]} and z uniform in its perfect neighborhood N^{per}(x_{[s]}), E[⟨π_{[s]}(x_{s+1}), π_{[s]}(z)⟩ | A_{red,r} ∧ B_r] = (e^{-c²}/(2π p²))(s/k) + O(ℓ/(Dk)), and the blue analogue with (1 - p)² (Theorem 8.1). Downward induction (Theorem 9.2) gives effective bases summing to < 1 since f(p_C) = p_C⁻² - C(1 - p_C)⁻² > 0, so shifting p above p_C pushes both bases below p_C - ε₀/D and 1 - p_C - ε₀/D (Proposition 9.3). (Hunter–Milojević–Sudakov, arXiv:2512.17718, gave a shorter Gaussian-graph proof.)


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
