import ChallengeDeps

open LeanEval.Topology

theorem torunczyk_hilbert_cube (X : Type) [MetricSpace X] [CompactSpace X]
    (hAR : TorunczykHilbertCube.IsAbsoluteRetract X)
    (hdisj : TorunczykHilbertCube.HasDisjointCubeMaps X) :
    Nonempty (X ≃ₜ TorunczykHilbertCube.HilbertCube) := by
  sorry
