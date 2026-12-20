import TauCeti.LowDimTopology.Geometrization
import Submission.Helpers

open scoped ContDiff Manifold

namespace Submission

theorem perelman_geometrization (M : Type) [MetricSpace M] [ChartedSpace (EuclideanSpace ℝ (Fin 3)) M]
    [IsManifold (𝓡 3) ∞ M] [CompactSpace M] [ConnectedSpace M]
    [TauCeti.Orientable (𝓡 3) M] (hM : TauCeti.IsSphereBoundsBall M) :
    ∃ (n : ℕ) (T : Fin n → C(Circle × Circle, M)),
      TauCeti.IsGeometricTorusDecomposition T := by
  sorry

end Submission
