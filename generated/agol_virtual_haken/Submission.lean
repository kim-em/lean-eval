import TauCeti.Geometry.Manifold.Riemannian.Hyperbolic.VirtualHaken
import Submission.Helpers

open scoped ContDiff Manifold

namespace Submission

theorem agol_virtual_haken (M : Type) [MetricSpace M] [ChartedSpace (EuclideanSpace ℝ (Fin 3)) M]
    [IsManifold (𝓡 3) ∞ M] [CompactSpace M] [ConnectedSpace M]
    (hM : TauCeti.IsHyperbolic (I := 𝓡 3) (M := M)) :
    TauCeti.IsVirtuallyHaken M := by
  sorry

end Submission
