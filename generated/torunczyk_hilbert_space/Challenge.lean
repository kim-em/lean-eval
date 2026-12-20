import ChallengeDeps

open LeanEval.Topology

theorem torunczyk_hilbert_space (X : Type) [TopologicalSpace X] [PolishSpace X]
    (hAR : TorunczykHilbertSpace.IsAbsoluteRetract X)
    (hdisc : TorunczykHilbertSpace.HasDiscreteCubes X) :
    Nonempty (X ≃ₜ TorunczykHilbertSpace.Ell2Real) := by
  sorry
