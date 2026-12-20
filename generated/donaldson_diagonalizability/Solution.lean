import ChallengeDeps
import Submission

open LeanEval.Topology
open CategoryTheory
open scoped ContDiff Manifold

theorem donaldson_diagonalizability {M : Type} [TopologicalSpace M] [T2Space M] [CompactSpace M] [ConnectedSpace M]
    [ChartedSpace (EuclideanSpace ℝ (Fin 4)) M] [IsManifold (𝓡 4) ∞ M]
    (o : TauCeti.HomologicalOrientation M (EuclideanSpace ℝ (Fin 4)) 4)
    (hpos : ∀ α : (TopCat.of M).integralCohomology 2,
      α ∉ Submodule.torsion ℤ ((TopCat.of M).integralCohomology 2) →
      0 < DonaldsonDiagonalizability.intersectionForm o α α) :
    ∃ (n : ℕ) (f : (TopCat.of M).integralCohomology 2 →ₗ[ℤ] (Fin n → ℤ)),
      Function.Surjective f ∧
      LinearMap.ker f = Submodule.torsion ℤ ((TopCat.of M).integralCohomology 2) ∧
      ∀ α β : (TopCat.of M).integralCohomology 2,
        DonaldsonDiagonalizability.intersectionForm o α β =
          ∑ i : Fin n, f α i * f β i := by
  exact Submission.donaldson_diagonalizability o hpos
