import ChallengeDeps
import Submission

open LeanEval.ConvexGeometry
open MeasureTheory

theorem klartag_lehec_bourgain_slicing :
    ∃ C : ℝ, 0 < C ∧
      ∀ (n : ℕ), 0 < n →
        ∀ K : Set (EuclideanSpace ℝ (Fin n)),
          Convex ℝ K → IsCompact K → (interior K).Nonempty →
            BourgainSlicing.isotropicConstant K ≤ C := by
  exact Submission.klartag_lehec_bourgain_slicing
