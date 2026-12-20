import Mathlib.Algebra.Module.Torsion.Basic
import Mathlib.Analysis.InnerProductSpace.PiL2
import Mathlib.Geometry.Manifold.Instances.Real
import Mathlib.LinearAlgebra.BilinearForm.Basic
import TauCeti.AlgebraicTopology.Cohomology.Cup.Pairing

open CategoryTheory
open scoped ContDiff Manifold

namespace LeanEval
namespace Topology

/-!
# Donaldson's Diagonalizability Theorem for Smooth $4$-Manifolds

Simon K. Donaldson (1983, *An application of gauge theory to four-dimensional
topology*, *J. Differential Geom.* 18, 279–315; 1987, *The orientation of
Yang–Mills moduli spaces and $4$-manifold topology*, *J. Differential Geom.* 26,
397–428; Fields Medal 1986) proved via the moduli space of anti-self-dual
$\mathrm{SU}(2)$ Yang–Mills instantons that if a closed connected oriented
smooth $4$-manifold $(M, o)$ has positive-definite intersection form on
$H^2(M; \mathbb{Z}) / \mathrm{Tors}$, then that form is isometric over
$\mathbb{Z}$ to the standard diagonal form $\sum_{i=1}^n x_i y_i$ on
$\mathbb{Z}^n$ (without any assumption on $\pi_1(M)$).
-/

namespace DonaldsonDiagonalizability

/-- The integral intersection form $Q_M(\alpha, \beta) = \langle \alpha \smile \beta, [M] \rangle$
on $H^2(M; \mathbb{Z})$ of a closed homologically oriented $4$-manifold $(M, o)$. -/
noncomputable def intersectionForm
    {M : Type} [TopologicalSpace M] [T2Space M] [CompactSpace M]
    [ChartedSpace (EuclideanSpace ℝ (Fin 4)) M]
    (o : TauCeti.HomologicalOrientation M (EuclideanSpace ℝ (Fin 4)) 4) :
    LinearMap.BilinForm ℤ ((TopCat.of M).integralCohomology 2) :=
  o.cupPairing (finrank_euclideanSpace_fin (𝕜 := ℝ) (n := 4)) (ContinuousMap.id M) 2 rfl

end DonaldsonDiagonalizability



end Topology
end LeanEval
