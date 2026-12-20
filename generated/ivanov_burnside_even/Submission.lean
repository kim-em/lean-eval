import Mathlib
import Submission.Helpers

namespace Submission

theorem ivanov_burnside_even {m n : ℕ} (hm : 2 ≤ m) (hn : 2 ^ 48 ≤ n) (hdvd : 2 ^ 9 ∣ n) :
    ∃ (G : Type) (_ : Group G),
      Infinite G ∧
      (∃ g : Fin m → G, Subgroup.closure (Set.range g) = ⊤) ∧
      ∀ x : G, x ^ n = 1 := by
  sorry

end Submission
