import TauCeti.AlgebraicTopology.FundamentalGroup.RepresentationAction
import TauCeti.AlgebraicTopology.Singular.SurfaceGenus
import TauCeti.LowDimTopology.Surface.Orientation.MappingClass
import TauCeti.LowDimTopology.Surface.Puncture.Connected
import Submission

open scoped Manifold
open TauCeti

theorem finite_image_of_mcg_finite {X : Type} [TopologicalSpace X] [T2Space X]
    [ChartedSpace (EuclideanHalfSpace 2) X] [BoundarylessManifold (𝓡∂ 2) X]
    (S : PuncturedSurface X) (x : S.carrier) (r : ℕ)
    (ρ : FundamentalGroup S.carrier x →* GL (Fin r) ℂ)
    (hρ : (MulAction.orbit S.orientationPreservingCarrierMappingClasses ρ.conjugacyClass).Finite)
    (hr : (r : ℝ) < √((surfaceGenus X : ℝ) + 1)) :
    (Set.range ρ).Finite := by
  exact Submission.finite_image_of_mcg_finite S x r ρ hρ hr
