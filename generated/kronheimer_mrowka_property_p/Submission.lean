import TauCeti.LowDimTopology.DehnSurgery.NontrivialKnot
import Submission.Helpers

open Metric
open scoped ContDiff Manifold

namespace Submission

theorem kronheimer_mrowka_property_p (K : TauCeti.SmoothCircleEmbedding (𝓡 3) (sphere (0 : EuclideanSpace ℝ (Fin 4)) 1))
    (hK : ¬ TauCeti.SmoothEmbedding.SmoothAmbientIsotopic K TauCeti.unknot) :
    TauCeti.HasPropertyP K := by
  sorry

end Submission
