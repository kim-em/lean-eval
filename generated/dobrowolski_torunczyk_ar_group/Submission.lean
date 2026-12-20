import ChallengeDeps
import Submission.Helpers

open LeanEval.Topology

namespace Submission

theorem dobrowolski_torunczyk_ar_group (G : Type) [Group G] [TopologicalSpace G] [IsTopologicalGroup G] [PolishSpace G]
    (hAR : DobrowolskiTorunczykArGroup.IsAbsoluteRetract G)
    (hnlc : ¬ LocallyCompactSpace G) :
    Nonempty (G ≃ₜ DobrowolskiTorunczykArGroup.Ell2Real) := by
  sorry

end Submission
