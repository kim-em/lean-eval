import ChallengeDeps
import Submission.Helpers

open LeanEval.Combinatorics.BekeJanzerOddCycles

set_option autoImplicit false

namespace Submission

theorem beke_janzer_odd_cycles (k : ℕ) (hk_odd : Odd k) (hk : 7 ≤ k) :
    ∃ n₀ : ℕ, ∀ n ≥ n₀, ∀ G : SimpleGraph (Fin n),
      ((SimpleGraph.cycleGraph (k - 2)).Free G ∧
        ∀ H : SimpleGraph (Fin n),
          (SimpleGraph.cycleGraph (k - 2)).Free H →
          H.copyCount (SimpleGraph.cycleGraph k) ≤ G.copyCount (SimpleGraph.cycleGraph k)) ↔
      IsBalancedCycleBlowup G k := by
  sorry

end Submission
