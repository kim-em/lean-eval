import Mathlib.AlgebraicTopology.FundamentalGroupoid.SimplyConnected
import Mathlib.Analysis.InnerProductSpace.PiL2
import Mathlib.LinearAlgebra.BilinearForm.Properties
import TauCeti.AlgebraicTopology.Cohomology.Cup.Pairing

open CategoryTheory

namespace LeanEval
namespace Topology

/-!
# Freedman's Homeomorphism Classification of Even Simply Connected $4$-Manifolds

Michael H. Freedman (1982, *The topology of four-dimensional manifolds*, *J.
Differential Geom.* 17, 357–453, Theorem 1.5; Fields Medal 1986) proved via his
topological $h$-cobordism theorem and disk-embedding theorem for Casson handles
that any two closed simply connected oriented topological $4$-manifolds with
isometric even intersection forms are homeomorphic (including in particular the
four-dimensional topological Poincaré conjecture when the intersection form is
zero). Freedman's 1982 statement is for manifolds that are smooth away from a
point; the version for all closed topological $4$-manifolds stated here uses
Quinn's work and is Freedman–Quinn, *Topology of $4$-Manifolds*, §10.1.
-/

namespace FreedmanFourManifoldEvenClassification

/-- The integral intersection form $Q_M(\alpha, \beta) = \langle \alpha \smile \beta, [M] \rangle$
on $H^2(M; \mathbb{Z})$ of a closed homologically oriented topological $4$-manifold $(M, o)$. -/
noncomputable def intersectionForm
    {M : Type} [TopologicalSpace M] [T2Space M] [CompactSpace M]
    [ChartedSpace (EuclideanSpace ℝ (Fin 4)) M]
    (o : TauCeti.HomologicalOrientation M (EuclideanSpace ℝ (Fin 4)) 4) :
    LinearMap.BilinForm ℤ ((TopCat.of M).integralCohomology 2) :=
  o.cupPairing (finrank_euclideanSpace_fin (𝕜 := ℝ) (n := 4)) (ContinuousMap.id M) 2 rfl

end FreedmanFourManifoldEvenClassification



end Topology
end LeanEval
