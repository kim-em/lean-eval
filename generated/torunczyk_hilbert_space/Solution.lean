import ChallengeDeps
import Submission

open LeanEval.Topology

theorem torunczyk_hilbert_space (X : Type) [TopologicalSpace X] [PolishSpace X]
    (hAR : TorunczykHilbertSpace.IsAbsoluteRetract X)
    (hdisc : TorunczykHilbertSpace.HasDiscreteCubes X) :
    Nonempty (X ≃ₜ TorunczykHilbertSpace.Ell2Real) := by
  exact Submission.torunczyk_hilbert_space X hAR hdisc
