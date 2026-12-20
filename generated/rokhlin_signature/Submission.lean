import ChallengeDeps
import Submission.Helpers

open LeanEval.Topology
open CategoryTheory QuadraticMap
open scoped ContDiff Manifold

namespace Submission

theorem rokhlin_signature {M : Type} [TopologicalSpace M] [T2Space M] [CompactSpace M] [SimplyConnectedSpace M]
    [ChartedSpace (EuclideanSpace ℝ (Fin 4)) M] [IsManifold (𝓡 4) ∞ M]
    (o : TauCeti.HomologicalOrientation M (EuclideanSpace ℝ (Fin 4)) 4)
    (heven : ∀ x, Even (RokhlinSignature.intersectionForm o x x)) :
    (16 : ℤ) ∣ RokhlinSignature.signature o := by
  sorry

end Submission
