import TauCeti.Geometry.Manifold.Riemannian.Hyperbolic.VirtualFibering
import Submission.Helpers

open scoped ContDiff Manifold

namespace Submission

theorem agol_virtual_fibering (M : Type) [MetricSpace M] [ChartedSpace (EuclideanSpace ℝ (Fin 3)) M]
    [IsManifold (𝓡 3) ∞ M] [CompactSpace M] [ConnectedSpace M]
    (hM : TauCeti.IsHyperbolic (I := 𝓡 3) (M := M)) :
    TauCeti.IsVirtuallyFibered M := by
  sorry

end Submission
