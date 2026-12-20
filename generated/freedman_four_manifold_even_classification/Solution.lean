import ChallengeDeps
import Submission

open LeanEval.Topology
open CategoryTheory

theorem freedman_four_manifold_even_classification {M₁ M₂ : Type}
    [TopologicalSpace M₁] [T2Space M₁] [CompactSpace M₁] [SimplyConnectedSpace M₁]
    [ChartedSpace (EuclideanSpace ℝ (Fin 4)) M₁]
    [TopologicalSpace M₂] [T2Space M₂] [CompactSpace M₂] [SimplyConnectedSpace M₂]
    [ChartedSpace (EuclideanSpace ℝ (Fin 4)) M₂]
    (o₁ : TauCeti.HomologicalOrientation M₁ (EuclideanSpace ℝ (Fin 4)) 4)
    (o₂ : TauCeti.HomologicalOrientation M₂ (EuclideanSpace ℝ (Fin 4)) 4)
    (heven : ∀ x, Even (FreedmanFourManifoldEvenClassification.intersectionForm o₁ x x))
    (hiso : Nonempty
      ((FreedmanFourManifoldEvenClassification.intersectionForm o₁).IsometryEquiv
        (FreedmanFourManifoldEvenClassification.intersectionForm o₂))) :
    Nonempty (M₁ ≃ₜ M₂) := by
  exact Submission.freedman_four_manifold_even_classification o₁ o₂ heven hiso
