import ChallengeDeps
import Submission

open LeanEval.Topology
open CategoryTheory QuadraticMap TensorProduct
open scoped ContDiff Manifold

theorem furuta_ten_eighths {M : Type} [TopologicalSpace M] [T2Space M] [CompactSpace M] [SimplyConnectedSpace M]
    [ChartedSpace (EuclideanSpace ℝ (Fin 4)) M] [IsManifold (𝓡 4) ∞ M]
    (o : TauCeti.HomologicalOrientation M (EuclideanSpace ℝ (Fin 4)) 4)
    (heven : ∀ x, Even (FurutaTenEighths.intersectionForm o x x))
    (hpos : 0 < FurutaTenEighths.b2Pos o) (hneg : 0 < FurutaTenEighths.b2Neg o) :
    10 * |FurutaTenEighths.signature o| + 16 ≤ 8 * (FurutaTenEighths.b2 M : ℤ) := by
  exact Submission.furuta_ten_eighths o heven hpos hneg
