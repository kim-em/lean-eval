import ChallengeDeps
import Submission.Helpers

open LeanEval.ConvexGeometry.ErdosSzekeresConvexPolygon

set_option autoImplicit false

namespace Submission

theorem suk_erdos_szekeres_convex_polygon :
    ∃ N₀ : ℕ, ∀ n : ℕ, N₀ ≤ n →
      ∀ P : Finset (EuclideanSpace ℝ (Fin 2)),
        InGeneralPosition P →
        (2 : ℝ) ^ ((n : ℝ) + 6 * (n : ℝ) ^ ((2 : ℝ) / 3) * (Real.log (n : ℝ) / Real.log 2)) ≤
          (P.card : ℝ) →
        ∃ Q ⊆ P, Q.card = n ∧ InConvexPosition Q := by
  sorry

end Submission
