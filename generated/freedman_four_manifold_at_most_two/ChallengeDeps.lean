import Mathlib.AlgebraicTopology.FundamentalGroupoid.SimplyConnected
import Mathlib.Analysis.InnerProductSpace.PiL2
import Mathlib.LinearAlgebra.BilinearForm.Properties
import TauCeti.AlgebraicTopology.Cohomology.Cup.Pairing

open CategoryTheory

namespace LeanEval
namespace Topology

/-!
# Freedman's Classification of Simply Connected Topological $4$-Manifolds (At Most Two Types)

Michael H. Freedman (1982, *The topology of four-dimensional manifolds*, *J.
Differential Geom.* 17, 357–453, Theorem 1.5; see also Freedman–Quinn, *Topology
of 4-Manifolds*, Princeton Math. Ser. 39, 1990, Theorem 10.1; Fields Medal 1986)
proved that every unimodular symmetric integral bilinear form is realized by at
most two homeomorphism types of closed simply connected oriented topological
$4$-manifolds: a unique type in the even case, and exactly two types
(distinguished by the Kirby–Siebenmann triangulation obstruction in
$\mathbb{Z}/2\mathbb{Z}$) in the odd case.
-/

namespace FreedmanFourManifoldAtMostTwo

/-- The integral intersection form $Q_M(\alpha, \beta) = \langle \alpha \smile \beta, [M] \rangle$
on $H^2(M; \mathbb{Z})$ of a closed homologically oriented topological $4$-manifold $(M, o)$. -/
noncomputable def intersectionForm
    {M : Type} [TopologicalSpace M] [T2Space M] [CompactSpace M]
    [ChartedSpace (EuclideanSpace ℝ (Fin 4)) M]
    (o : TauCeti.HomologicalOrientation M (EuclideanSpace ℝ (Fin 4)) 4) :
    LinearMap.BilinForm ℤ ((TopCat.of M).integralCohomology 2) :=
  o.cupPairing (finrank_euclideanSpace_fin (𝕜 := ℝ) (n := 4)) (ContinuousMap.id M) 2 rfl

end FreedmanFourManifoldAtMostTwo



end Topology
end LeanEval
