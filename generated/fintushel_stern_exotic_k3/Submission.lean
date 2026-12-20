import ChallengeDeps
import Submission.Helpers

open LeanEval.Topology
open CategoryTheory
open scoped ContDiff Manifold

namespace Submission

theorem fintushel_stern_exotic_k3 (X : Type) [TopologicalSpace X] [T2Space X] [CompactSpace X]
    [SimplyConnectedSpace X] [ChartedSpace (EuclideanSpace ℝ (Fin 4)) X]
    [IsManifold (𝓡 4) ∞ X]
    (hK3 : ∃ o : TauCeti.HomologicalOrientation X (EuclideanSpace ℝ (Fin 4)) 4,
      Nonempty ((FintushelSternExoticK3.intersectionForm o).IsometryEquiv
        FintushelSternExoticK3.k3IntersectionForm)) :
    ∃ Y : ℕ → FintushelSternExoticK3.SmoothFourManifold,
      (∀ i : ℕ, Nonempty (X ≃ₜ (Y i).Carrier)) ∧
      (∀ i j : ℕ, i ≠ j → IsEmpty (Diffeomorph (𝓡 4) (𝓡 4) (Y i).Carrier (Y j).Carrier ∞)) := by
  sorry

end Submission
