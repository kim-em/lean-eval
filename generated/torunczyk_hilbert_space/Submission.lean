import ChallengeDeps
import Submission.Helpers

open LeanEval.Topology

namespace Submission

theorem torunczyk_hilbert_space (X : Type) [TopologicalSpace X] [PolishSpace X]
    (hAR : TorunczykHilbertSpace.IsAbsoluteRetract X)
    (hdisc : TorunczykHilbertSpace.HasDiscreteCubes X) :
    Nonempty (X ≃ₜ TorunczykHilbertSpace.Ell2Real) := by
  sorry

end Submission
