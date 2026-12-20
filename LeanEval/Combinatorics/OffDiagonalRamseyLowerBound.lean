import Mathlib
import EvalTools.Markers

/-!
# Exponential Improvement for Off-Diagonal Ramsey Lower Bounds (Ma–Shen–Xie)

Paul Erdős (1947) introduced the probabilistic method to prove that for every
fixed constant `C ≥ 1`,
`r(ℓ, Cℓ) = Ω(ℓ · M_C ^ ℓ)` as `ℓ → ∞`,
where `p_C ∈ (0, 1 / 2]` is the unique solution to
`C = log p_C / log (1 - p_C)` and `M_C = p_C ^ (-1 / 2) = (1 - p_C) ^ (-C / 2)`.
For 78 years, the only refinement was a constant-factor improvement by Spencer
(1975) via the Lovász Local Lemma.

Jie Ma, Wujie Shen, and Shengjie Xie (2026) introduced the random sphere graph
`G_{k,p}(n)` on the high-dimensional sphere `S^k ⊂ ℝ^{k+1}` and proved the first
exponential improvement over Erdős's bound for every fixed `C > 1`: there exist
`ε = ε(C) > 0` and `ℓ₀ = ℓ₀(C) : ℕ` such that for every integer `ℓ ≥ ℓ₀`,
`r(ℓ, ⌈Cℓ⌉) ≥ (M_C + ε) ^ ℓ`.

## Formalization notes

* Following `LeanEval.Combinatorics.Ramsey`, a red–blue edge coloring of the
  complete graph on `Fin n` is encoded by a simple graph `G : SimpleGraph (Fin n)`,
  with red edges in `G` and blue edges in `Gᶜ`. The inequality `r(ℓ, k) ≥ B` is
  equivalent to: for every `n : ℕ` with `(n : ℝ) < B`, there exists
  `G : SimpleGraph (Fin n)` with `G.CliqueFree ℓ` and `Gᶜ.CliqueFree k`.
* As `p` varies over `(0, 1 / 2)`, `p ↦ Real.log p / Real.log (1 - p)` is a
  strictly decreasing smooth bijection onto `(1, ∞)` (with `Real.log (1 - p) < 0`
  and `p ^ (-(1 / 2 : ℝ)) > √2`). Quantifying `(C p : ℝ)` directly with `1 < C`,
  `0 < p`, `p < 1 / 2`, and `C = Real.log p / Real.log (1 - p)` covers every
  `C > 1` with its unique `p_C` without auxiliary definitions.
* Using `⌈C * (ℓ : ℝ)⌉₊` handles non-integer `Cℓ` directly from Theorem 1.1 under
  any rounding convention (since `r(ℓ, k)` is nondecreasing in `k`). Choosing
  `ℓ₀ ≥ 2` guarantees `ℓ ≥ 2` and `⌈C * (ℓ : ℝ)⌉₊ ≥ 2`, avoiding the degenerate
  `CliqueFree 0` / `CliqueFree 1` cases.

Reference: J. Ma, W. Shen, and S. Xie, *An exponential improvement for Ramsey
lower bounds*, Invent. Math. 245 (2026), no. 2, 1059–1115
(doi:10.1007/s00222-026-01421-9, arXiv:2507.12926), Theorem 1.1. Classical
baseline: P. Erdős, *Some remarks on the theory of graphs*, Bull. Amer. Math.
Soc. 53 (1947), 292–294; J. Spencer, *Ramsey's theorem—a new lower bound*,
J. Combin. Theory Ser. A 18 (1975), 108–115.
-/

set_option autoImplicit false

namespace LeanEval.Combinatorics.OffDiagonalRamseyLowerBound

/-- **Ma–Shen–Xie off-diagonal Ramsey lower bound** (Theorem 1.1): for every
constant `C > 1` and the unique `p ∈ (0, 1 / 2)` satisfying
`C = Real.log p / Real.log (1 - p)`, there exist `ε > 0` and `ℓ₀ : ℕ` such that
for all `ℓ ≥ ℓ₀`, `r(ℓ, ⌈Cℓ⌉) ≥ (p ^ (-1 / 2) + ε) ^ ℓ`, i.e., every
`n < (p ^ (-1 / 2) + ε) ^ ℓ` admits a simple graph `G` on `Fin n` with no
`ℓ`-clique in `G` and no `⌈C * ℓ⌉₊`-clique in `Gᶜ`. -/
@[eval_problem]
theorem off_diagonal_ramsey_lower_bound (C p : ℝ) (hC : 1 < C)
    (hp0 : 0 < p) (hp1 : p < 1 / 2)
    (hCp : C = Real.log p / Real.log (1 - p)) :
    ∃ ε : ℝ, 0 < ε ∧ ∃ ℓ₀ : ℕ, ∀ ℓ : ℕ, ℓ₀ ≤ ℓ →
      ∀ n : ℕ, (n : ℝ) < (p ^ (-(1 / 2 : ℝ)) + ε) ^ ℓ →
        ∃ G : SimpleGraph (Fin n), G.CliqueFree ℓ ∧ Gᶜ.CliqueFree ⌈C * (ℓ : ℝ)⌉₊ := by
  sorry

end LeanEval.Combinatorics.OffDiagonalRamseyLowerBound
