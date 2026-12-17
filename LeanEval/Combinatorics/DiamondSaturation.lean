import Mathlib
import EvalTools.Markers

namespace LeanEval.Combinatorics.DiamondSaturation

/-!
# The induced saturation number of the diamond

The diamond `D₂` is the Boolean lattice of rank two: a bottom, a top and two
incomparable middle elements. A family `F` of subsets of `[n]` is
diamond-saturated if it contains no induced copy of `D₂`, but adding any new set
to it creates one. The induced saturation number `sat*(n, D₂)` is the smallest
size of such a family.

A maximal chain `∅ ⊂ {0} ⊂ {0, 1} ⊂ ⋯ ⊂ [n]` is diamond-saturated, so
`sat*(n, D₂) ≤ n + 1`. Ivan and Jaffe proved the matching lower bound.

Reference: M.-R. Ivan and S. Jaffe, *The Exact Saturation Number for the
Diamond*, arXiv:2604.06521 (2026).
-/

variable {n : ℕ}

/-- `a b c d` form an induced copy of the diamond inside `𝒫([n])`: `a` is the
bottom, `d` the top, and `b`, `c` are incomparable middles. Strict inclusions
rule out the reverse relations, so the four sets are distinct and ordered
exactly as in `D₂`. -/
def IsDiamond (a b c d : Finset (Fin n)) : Prop :=
  a ⊂ b ∧ a ⊂ c ∧ b ⊂ d ∧ c ⊂ d ∧ ¬ b ⊆ c ∧ ¬ c ⊆ b

/-- The family `F` contains an induced diamond among its members. -/
def HasDiamond (F : Finset (Finset (Fin n))) : Prop :=
  ∃ a ∈ F, ∃ b ∈ F, ∃ c ∈ F, ∃ d ∈ F, IsDiamond a b c d

/-- `F` is diamond-saturated: it has no induced diamond, but adding any set
`S ∉ F` creates one. -/
def DiamondSaturated (F : Finset (Finset (Fin n))) : Prop :=
  ¬ HasDiamond F ∧ ∀ S : Finset (Fin n), S ∉ F → HasDiamond (insert S F)

/-- The sizes of diamond-saturated families of subsets of `[n]`. -/
def saturatedSizes (n : ℕ) : Set ℕ :=
  {m | ∃ F : Finset (Finset (Fin n)), DiamondSaturated F ∧ F.card = m}

/-- The induced saturation number `sat*(n, D₂)`. -/
noncomputable def satDiam (n : ℕ) : ℕ :=
  sInf (saturatedSizes n)

/-- Ivan–Jaffe: `sat*(n, D₂) = n + 1` for every `n`. -/
@[eval_problem]
theorem ivan_jaffe_diamond_saturation (n : ℕ) : satDiam n = n + 1 := by
  sorry

end LeanEval.Combinatorics.DiamondSaturation
