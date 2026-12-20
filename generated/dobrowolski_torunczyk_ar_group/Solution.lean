import ChallengeDeps
import Submission

open LeanEval.Topology

theorem dobrowolski_torunczyk_ar_group (G : Type) [Group G] [TopologicalSpace G] [IsTopologicalGroup G] [PolishSpace G]
    (hAR : DobrowolskiTorunczykArGroup.IsAbsoluteRetract G)
    (hnlc : ¬ LocallyCompactSpace G) :
    Nonempty (G ≃ₜ DobrowolskiTorunczykArGroup.Ell2Real) := by
  exact Submission.dobrowolski_torunczyk_ar_group G hAR hnlc
