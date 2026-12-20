import Mathlib
import Submission.Helpers

namespace Submission

theorem novikov_adian_burnside_odd {m n : ℕ} (hm : 2 ≤ m) (hodd : Odd n) (hn : 665 ≤ n) :
    ∃ (G : Type) (_ : Group G),
      Infinite G ∧
      (∃ g : Fin m → G, Subgroup.closure (Set.range g) = ⊤) ∧
      ∀ x : G, x ^ n = 1 := by
  sorry

end Submission
