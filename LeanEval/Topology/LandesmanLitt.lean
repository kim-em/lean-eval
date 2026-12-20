import TauCeti.AlgebraicTopology.FundamentalGroup.RepresentationAction
import TauCeti.AlgebraicTopology.Singular.SurfaceGenus
import TauCeti.LowDimTopology.Surface.Orientation.MappingClass
import EvalTools.Markers

/-!
# Canonical representations of surface groups

We formalise Theorem 1.2.1 of A. Landesman and D. Litt, *Canonical representations of surface
groups*, Ann. of Math. 199 (2) (2024), 823–897,
https://doi.org/10.4007/annals.2024.199.2.6 (arXiv:2205.15352).

**Theorem 1.2.1.** For `g, n, r ≥ 0`, let `ρ : π₁(Σ_{g,n}) → GL_r(ℂ)` be an MCG-finite
representation, that is, one whose conjugacy class has finite orbit under the action of the
mapping class group `Mod_{g,n}`. If `r < √(g + 1)`, then `ρ` has finite image.

## Conventions

* `Σ_{g,n}` is `S.carrier = X ∖ P` for a Tau Ceti punctured surface `S : TauCeti.PuncturedSurface X`
  whose underlying compact connected oriented surface `X` (a charted space on the half-plane
  `EuclideanHalfSpace 2`) has no boundary (`BoundarylessManifold (𝓡∂ 2) X`). The `n` punctures are
  the finite set `S.punctures` of points of `X`, with no restriction on `n`.
* The genus `g` is `TauCeti.surfaceGenus X`, half the dimension of `H₁(X; ℚ)`, which is the genus of
  the closed surface `X`.
* `Mod_{g,n}` is `S.orientationPreservingCarrierMappingClasses`, the orientation-preserving
  mapping classes of `X ∖ P` (isotopy classes of orientation-preserving homeomorphisms, which may
  permute the punctures), as a subgroup of the ambient mapping class group of `X ∖ P`. It acts on
  conjugacy classes `MonoidHom.ConjugacyClass (FundamentalGroup S.carrier x) (GL (Fin r) ℂ)` of
  representations through the outer action of mapping classes on `π₁(X ∖ P, x)`
  (`TauCeti.mappingClassOuterAction`).
* This outer action is defined for path-connected spaces, so the path-connectedness of `X ∖ P`
  is a hypothesis. It holds for every punctured surface (a connected surface minus finitely many
  interior points), so the hypothesis does not restrict the statement.
-/

open scoped Manifold

namespace LandesmanLitt

open TauCeti

/-- **Landesman–Litt, Theorem 1.2.1.** Let `X ∖ P` be a closed oriented surface `X` of genus `g`
with finitely many punctures `P`, and `ρ : π₁(X ∖ P, x) → GL_r(ℂ)` a representation whose
conjugacy class has finite orbit under the orientation-preserving mapping class group of `X ∖ P`.
If `r < √(g + 1)`, then `ρ` has finite image. -/
@[eval_problem]
theorem finite_image_of_mcg_finite {X : Type} [TopologicalSpace X] [T2Space X]
    [ChartedSpace (EuclideanHalfSpace 2) X] [BoundarylessManifold (𝓡∂ 2) X]
    (S : PuncturedSurface X) [PathConnectedSpace S.carrier] (x : S.carrier) (r : ℕ)
    (ρ : FundamentalGroup S.carrier x →* GL (Fin r) ℂ)
    (hρ : (MulAction.orbit S.orientationPreservingCarrierMappingClasses ρ.conjugacyClass).Finite)
    (hr : (r : ℝ) < √((surfaceGenus X : ℝ) + 1)) :
    (Set.range ρ).Finite := by
  sorry

end LandesmanLitt
