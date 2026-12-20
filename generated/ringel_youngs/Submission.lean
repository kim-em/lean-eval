import ChallengeDeps
import Submission.Helpers

open LeanEval.GraphTheory

namespace Submission

theorem ringel_youngs (g : ℕ+) :
    let γ (n : ℝ) := Nat.floor ((7 + √(48 * n + 1)) / 2)
    iSupChromaticNumber (Quot (OrientableRel g 0)) = γ g ∧
    iSupChromaticNumber (Quot (NonOrientableRel g 0)) = if g = 2 then 6 else γ (g / 2) := by
  sorry

end Submission
