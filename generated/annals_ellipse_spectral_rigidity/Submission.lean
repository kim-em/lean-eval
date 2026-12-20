import ChallengeDeps
import Submission.Helpers

open HezariZelditch
open MeasureTheory TopologicalSpace Set
open scoped ContDiff

namespace Submission

theorem ellipse_spectrally_determined :
    ∃ ε > 0, ∀ a b : ℝ, 0 < b → b ≤ a → eccentricity a b < ε →
      ∀ Ω : Opens (EuclideanSpace ℝ (Fin 2)), IsSmoothDomain Ω →
        ((∀ k, dirichletEigenvalue Ω k = dirichletEigenvalue (ellipse a b) k) ∨
          (∀ k, neumannEigenvalue Ω k = neumannEigenvalue (ellipse a b) k)) →
        ∃ φ : EuclideanSpace ℝ (Fin 2) ≃ᵢ EuclideanSpace ℝ (Fin 2),
          φ '' (ellipse a b : Set (EuclideanSpace ℝ (Fin 2))) = Ω := by
  sorry

end Submission
