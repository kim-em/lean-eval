import ChallengeDeps
import Submission.Helpers

open LeanEval.Topology

namespace Submission

theorem torunczyk_hilbert_cube (X : Type) [MetricSpace X] [CompactSpace X]
    (hAR : TorunczykHilbertCube.IsAbsoluteRetract X)
    (hdisj : TorunczykHilbertCube.HasDisjointCubeMaps X) :
    Nonempty (X ≃ₜ TorunczykHilbertCube.HilbertCube) := by
  sorry

end Submission
