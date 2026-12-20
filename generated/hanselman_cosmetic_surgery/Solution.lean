import TauCeti.LowDimTopology.DehnSurgery.Cosmetic
import Submission

open Metric
open scoped ContDiff Manifold

theorem hanselman_cosmetic_surgery (o : TauCeti.HomologicalOrientation (sphere (0 : EuclideanSpace ℝ (Fin 4)) 1)
      (EuclideanSpace ℝ (Fin 3)) 3)
    (K : TauCeti.SmoothCircleEmbedding (𝓡 3) (sphere (0 : EuclideanSpace ℝ (Fin 4)) 1))
    (Φ : TauCeti.SolidTorus → sphere (0 : EuclideanSpace ℝ (Fin 4)) 1)
    (h : TauCeti.IsSolidTorusNeighborhood K Φ)
    (s₁ s₂ : TauCeti.Slope h.framedBoundaryTorus.H)
    (hK : ¬ TauCeti.SmoothEmbedding.SmoothAmbientIsotopic K TauCeti.unknot)
    (hc : h.IsPurelyCosmetic o s₁ s₂) (hne : s₁ ≠ s₂) :
    ∃ r : ℚ,
      (h.preferredFramedBoundaryTorus
        (TauCeti.isZero_reducedSingularHomologyFunctor_one_sphere_euclideanSpace_fin_four
          (ModuleCat.of ℤ ℤ))
        (TauCeti.isZero_reducedSingularHomologyFunctor_two_sphere_euclideanSpace_fin_four
          (ModuleCat.of ℤ ℤ))).value s₁ = r ∧
      (h.preferredFramedBoundaryTorus
        (TauCeti.isZero_reducedSingularHomologyFunctor_one_sphere_euclideanSpace_fin_four
          (ModuleCat.of ℤ ℤ))
        (TauCeti.isZero_reducedSingularHomologyFunctor_two_sphere_euclideanSpace_fin_four
          (ModuleCat.of ℤ ℤ))).value s₂ = ((-r : ℚ) : OnePoint ℚ) ∧
      (|r| = 2 ∨ ∃ q : ℕ, 0 < q ∧ |r| = (q : ℚ)⁻¹) := by
  exact Submission.hanselman_cosmetic_surgery o K Φ h s₁ s₂ hK hc hne
