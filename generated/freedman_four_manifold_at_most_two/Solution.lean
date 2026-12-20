import ChallengeDeps
import Submission

open LeanEval.Topology
open CategoryTheory

theorem freedman_four_manifold_at_most_two {M₁ M₂ M₃ : Type}
    [TopologicalSpace M₁] [T2Space M₁] [CompactSpace M₁] [SimplyConnectedSpace M₁]
    [ChartedSpace (EuclideanSpace ℝ (Fin 4)) M₁]
    [TopologicalSpace M₂] [T2Space M₂] [CompactSpace M₂] [SimplyConnectedSpace M₂]
    [ChartedSpace (EuclideanSpace ℝ (Fin 4)) M₂]
    [TopologicalSpace M₃] [T2Space M₃] [CompactSpace M₃] [SimplyConnectedSpace M₃]
    [ChartedSpace (EuclideanSpace ℝ (Fin 4)) M₃]
    (o₁ : TauCeti.HomologicalOrientation M₁ (EuclideanSpace ℝ (Fin 4)) 4)
    (o₂ : TauCeti.HomologicalOrientation M₂ (EuclideanSpace ℝ (Fin 4)) 4)
    (o₃ : TauCeti.HomologicalOrientation M₃ (EuclideanSpace ℝ (Fin 4)) 4)
    (h₁₂ : Nonempty
      ((FreedmanFourManifoldAtMostTwo.intersectionForm o₁).IsometryEquiv
        (FreedmanFourManifoldAtMostTwo.intersectionForm o₂)))
    (h₁₃ : Nonempty
      ((FreedmanFourManifoldAtMostTwo.intersectionForm o₁).IsometryEquiv
        (FreedmanFourManifoldAtMostTwo.intersectionForm o₃))) :
    Nonempty (M₁ ≃ₜ M₂) ∨ Nonempty (M₁ ≃ₜ M₃) ∨ Nonempty (M₂ ≃ₜ M₃) := by
  exact Submission.freedman_four_manifold_at_most_two o₁ o₂ o₃ h₁₂ h₁₃
