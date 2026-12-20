import ChallengeDeps
import Submission

open LeanEval.Geometry
open Bundle CovariantDerivative Filter MeasureTheory Metric Set Topology
open scoped ContDiff Manifold RealInnerProductSpace

theorem bray_riemannian_penrose {E : Type} [NormedAddCommGroup E] [NormedSpace ℝ E] [FiniteDimensional ℝ E]
    {H : Type} [TopologicalSpace H] (I : ModelWithCorners ℝ E H) [I.Boundaryless]
    (M : Type) [TopologicalSpace M] [ChartedSpace H M] [T3Space M] [ConnectedSpace M]
    [IsManifold I ∞ M]
    [RiemannianBundle (fun x : M ↦ TangentSpace I x)]
    [IsContMDiffRiemannianBundle I ∞ E (fun x : M ↦ TangentSpace I x)]
    [IsContinuousRiemannianBundle E (fun x : M ↦ TangentSpace I x)]
    (hdim : Module.finrank ℝ E = 3)
    (hcomp : @CompleteSpace M (TauCeti.MetricSpace.ofRiemannianMetric I M).toUniformSpace)
    (hR : ∀ x : M, 0 ≤ (leviCivitaConnection I M).scalarCurvature x)
    {R τ m : ℝ} {Ψ : EuclideanSpace ℝ (Fin 3) → M}
    (haf : BrayRiemannianPenrose.IsAsymptoticallyFlatEnd3 I M R τ Ψ)
    (hRdecay : ∃ C q : ℝ, 3 < q ∧ ∀ x : EuclideanSpace ℝ (Fin 3), R < ‖x‖ →
      |(leviCivitaConnection I M).scalarCurvature (Ψ x)| ≤ C * ‖x‖ ^ (-q))
    (hm : BrayRiemannianPenrose.HasADMMass I Ψ m)
    {S : Type} [TopologicalSpace S] [T2Space S] [CompactSpace S] [Nonempty S]
    [MeasurableSpace S] [BorelSpace S]
    [ChartedSpace (EuclideanSpace ℝ (Fin 2)) S] [IsManifold (𝓡 2) ∞ S]
    [RiemannianBundle (fun x : S ↦ TangentSpace (𝓡 2) x)]
    [IsContMDiffRiemannianBundle (𝓡 2) ∞ (EuclideanSpace ℝ (Fin 2))
      (fun x : S ↦ TangentSpace (𝓡 2) x)]
    [IsContinuousRiemannianBundle (EuclideanSpace ℝ (Fin 2))
      (fun x : S ↦ TangentSpace (𝓡 2) x)]
    {f : S → M} (hf : BrayRiemannianPenrose.IsSmoothIsometricEmbedding I f)
    (hmin : ∀ x : S, BrayRiemannianPenrose.surfaceMeanCurvature I f x = 0)
    {Ω : Set M} (hΩ_open : IsOpen Ω) (hΩ_reg : interior (closure Ω) = Ω)
    (hΩ_conn : IsConnected Ω)
    (hΩ_end : Ψ '' {x : EuclideanSpace ℝ (Fin 3) | R < ‖x‖} ⊆ Ω)
    (hΩ_cpt : IsCompact (closure Ω \ (Ψ '' {x : EuclideanSpace ℝ (Fin 3) | R < ‖x‖})))
    (hΩ_bdry : frontier Ω = range f)
    (hΩ_outer : ∀ K ⊆ Ω, ¬ BrayRiemannianPenrose.IsClosedMinimalSurface I M K) :
    Real.sqrt (TauCeti.riemannianTotalVolume (𝓡 2) S / (16 * Real.pi)) ≤ m := by
  exact Submission.bray_riemannian_penrose I M hdim hcomp hR haf hRdecay hm hf hmin hΩ_open hΩ_reg hΩ_conn hΩ_end hΩ_cpt hΩ_bdry hΩ_outer
