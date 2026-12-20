import ChallengeDeps
import Submission.Helpers

open LeanEval.Combinatorics

namespace Submission

theorem guth_katz_distinct_distances :
    ∃ c : ℝ, 0 < c ∧
      ∀ P : Finset (EuclideanSpace ℝ (Fin 2)), 2 ≤ P.card →
        c * (P.card : ℝ) / Real.log (P.card : ℝ) ≤
          ((GuthKatzDistinctDistances.distinctDistances P).card : ℝ) := by
  sorry

end Submission
