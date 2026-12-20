import ChallengeDeps
import Submission

open LeanEval.Combinatorics

theorem guth_katz_distinct_distances :
    ∃ c : ℝ, 0 < c ∧
      ∀ P : Finset (EuclideanSpace ℝ (Fin 2)), 2 ≤ P.card →
        c * (P.card : ℝ) / Real.log (P.card : ℝ) ≤
          ((GuthKatzDistinctDistances.distinctDistances P).card : ℝ) := by
  exact Submission.guth_katz_distinct_distances
