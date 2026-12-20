import Mathlib
import Submission.Helpers

namespace Submission

theorem connes_injective_iff_afd {H : Type} [NormedAddCommGroup H] [InnerProductSpace ℂ H]
    [CompleteSpace H] [TopologicalSpace.SeparableSpace H]
    (M : VonNeumannAlgebra H) :
    (∃ E : (H →L[ℂ] H) →L[ℂ] (H →L[ℂ] H),
      ‖E‖ ≤ 1 ∧ (∀ T, E T ∈ M) ∧ ∀ x ∈ M, E x = x) ↔
    (∃ F : ℕ → StarSubalgebra ℂ (H →L[ℂ] H),
      Monotone F ∧
      (∀ n, FiniteDimensional ℂ (F n)) ∧
      Set.centralizer (Set.centralizer (⋃ n, (F n : Set (H →L[ℂ] H)))) =
        (M : Set (H →L[ℂ] H))) := by
  sorry

end Submission
