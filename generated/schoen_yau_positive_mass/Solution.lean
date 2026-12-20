import ChallengeDeps
import Submission

open LeanEval.Geometry
open Bundle CovariantDerivative Filter MeasureTheory Metric Set Topology
open scoped ContDiff Manifold RealInnerProductSpace

theorem schoen_yau_positive_mass {E : Type} [NormedAddCommGroup E] [NormedSpace ℝ E] [FiniteDimensional ℝ E]
    {H : Type} [TopologicalSpace H] (I : ModelWithCorners ℝ E H) [I.Boundaryless]
    (M : Type) [TopologicalSpace M] [ChartedSpace H M] [T3Space M] [ConnectedSpace M]
    [IsManifold I ∞ M]
    [RiemannianBundle (fun x : M ↦ TangentSpace I x)]
    [IsContMDiffRiemannianBundle I ∞ E (fun x : M ↦ TangentSpace I x)]
    [IsContinuousRiemannianBundle E (fun x : M ↦ TangentSpace I x)]
    {n : ℕ} (hn2 : 2 ≤ n) (hn6 : n ≤ 6) (hdim : Module.finrank ℝ E = n + 1)
    (hcomp : @CompleteSpace M (TauCeti.MetricSpace.ofRiemannianMetric I M).toUniformSpace)
    (hR : ∀ x : M, 0 ≤ (leviCivitaConnection I M).scalarCurvature x)
    {R τ m : ℝ} {Ψ : EuclideanSpace ℝ (Fin (n + 1)) → M}
    (haf : SchoenYauPositiveMass.IsAsymptoticallyFlatSingleEnd I M n R τ Ψ)
    (hm : SchoenYauPositiveMass.HasADMMass I Ψ m) :
    0 ≤ m ∧
      (m = 0 → Nonempty (TauCeti.RiemannianIsometry I 𝓘(ℝ, EuclideanSpace ℝ (Fin (n + 1)))
        M (EuclideanSpace ℝ (Fin (n + 1))))) := by
  exact Submission.schoen_yau_positive_mass I M hn2 hn6 hdim hcomp hR haf hm
