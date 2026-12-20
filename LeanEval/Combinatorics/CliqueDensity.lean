import Mathlib
import EvalTools.Markers

/-!
# The Clique Density Theorem (Reiher)

Christian Reiher (2016) proved the Lovász–Simonovits clique density conjecture:
for every integer `r ≥ 3` and every edge density `γ ∈ [0, 1/2)`, writing
`γ = s / (2 * (s + 1)) * (1 - α ^ 2)` with integer `s ≥ 1` and `α ∈ [0, 1 / s]`,
every simple graph `G` on `n` vertices with at least `γ * n ^ 2` edges contains
at least
`1 / (s + 1) ^ r * Nat.choose (s + 1) r * (1 + α) ^ (r - 1) * (1 - (r - 1) * α) * n ^ r`
cliques of size `r`.

Equivalently (Reiher, Remark 1.2(3)), as `s ≥ 1` and `α ∈ [0, 1 / s]` vary,
`γ = s / (2 * (s + 1)) * (1 - α ^ 2)` covers `[0, 1/2)` and the two choices
`(t, 0)` and `(t + 1, 1 / (t + 1))` at each critical value `γ = t / (2 * (t + 1))`
yield the same lower bound `(1 / (t + 1) ^ r) * Nat.choose (t + 1) r * n ^ r`.
Via the uniform weighted-graph embedding (`x_i = 1 / n` for `n > 0`, Claim 2.1 /
Section 2), the bound holds for every finite `n` with no asymptotic error term
(`n = 0` is immediate).
For `s ≤ r - 2` we have `Nat.choose (s + 1) r = 0`, matching Turán's theorem.

Reference: C. Reiher, *The clique density theorem*, Ann. of Math. (2) 184 (2016),
no. 3, 683–707 (doi:10.4007/annals.2016.184.3.1, arXiv:1212.2454),
Conjecture 1.1, Remark 1.2(3), and Claim 2.1 (proved as Theorem 5.1).
-/

set_option autoImplicit false

namespace LeanEval.Combinatorics.CliqueDensity

/-- **Reiher's clique density theorem** (Lovász–Simonovits conjecture):
for every `r ≥ 3`, `s ≥ 1`, `α ∈ [0, 1 / s]`, and every simple graph `G` on `n`
vertices with at least `(s / (2 * (s + 1))) * (1 - α ^ 2) * n ^ 2` edges, `G`
contains at least
`(1 / (s + 1) ^ r) * Nat.choose (s + 1) r * (1 + α) ^ (r - 1) * (1 - (r - 1) * α) * n ^ r`
cliques of size `r`. -/
@[eval_problem]
theorem clique_density (n r s : ℕ) (hr : 3 ≤ r) (hs : 1 ≤ s) (α : ℝ)
    (hα0 : 0 ≤ α) (hα1 : α ≤ 1 / (s : ℝ))
    (G : SimpleGraph (Fin n)) [DecidableRel G.Adj]
    (hE : (s : ℝ) / (2 * ((s : ℝ) + 1)) * (1 - α ^ 2) * (n : ℝ) ^ 2 ≤ (G.edgeFinset.card : ℝ)) :
    (1 / ((s : ℝ) + 1) ^ r) * (Nat.choose (s + 1) r : ℝ) *
      (1 + α) ^ (r - 1) * (1 - ((r : ℝ) - 1) * α) * (n : ℝ) ^ r ≤
        ((G.cliqueFinset r).card : ℝ) := by
  sorry

end LeanEval.Combinatorics.CliqueDensity
