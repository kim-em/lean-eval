import ChallengeDeps
import Submission.Helpers

open LeanEval.ConvexGeometry
open MeasureTheory

namespace Submission

theorem klartag_lehec_bourgain_slicing :
    ∃ C : ℝ, 0 < C ∧
      ∀ (n : ℕ), 0 < n →
        ∀ K : Set (EuclideanSpace ℝ (Fin n)),
          Convex ℝ K → IsCompact K → (interior K).Nonempty →
            BourgainSlicing.isotropicConstant K ≤ C := by
  sorry

end Submission
