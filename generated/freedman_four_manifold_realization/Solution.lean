import ChallengeDeps
import Submission

open LeanEval.Topology
open CategoryTheory

theorem freedman_four_manifold_realization {V : Type} [AddCommGroup V] [Module ℚ V] (L : TauCeti.IntegralLattice V)
    (hU : L.IsUnimodular) :
    ∃ (M : Type) (_ : TopologicalSpace M) (_ : T2Space M) (_ : CompactSpace M)
      (_ : SimplyConnectedSpace M) (_ : ChartedSpace (EuclideanSpace ℝ (Fin 4)) M)
      (o : TauCeti.HomologicalOrientation M (EuclideanSpace ℝ (Fin 4)) 4),
      Nonempty
        ((FreedmanFourManifoldRealization.intersectionForm o).IsometryEquiv L.integralForm) := by
  exact Submission.freedman_four_manifold_realization L hU
