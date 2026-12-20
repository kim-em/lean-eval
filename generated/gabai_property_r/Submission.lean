import TauCeti.LowDimTopology.DehnSurgery.NontrivialKnot
import Submission.Helpers

open Metric
open scoped ContDiff Manifold

namespace Submission

theorem gabai_property_r (K : TauCeti.SmoothCircleEmbedding (𝓡 3) (sphere (0 : EuclideanSpace ℝ (Fin 4)) 1))
    (hK : ¬ TauCeti.SmoothEmbedding.SmoothAmbientIsotopic K TauCeti.unknot) :
    TauCeti.HasPropertyR
      (TauCeti.isZero_reducedSingularHomologyFunctor_one_sphere_euclideanSpace_fin_four
        (ModuleCat.of ℤ ℤ))
      (TauCeti.isZero_reducedSingularHomologyFunctor_two_sphere_euclideanSpace_fin_four
        (ModuleCat.of ℤ ℤ))
      K := by
  sorry

end Submission
