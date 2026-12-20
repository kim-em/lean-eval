import Mathlib.Data.Nat.Digits.Defs
import Mathlib.Data.Nat.Prime.Defs
import Mathlib.Data.Set.Finite.Basic
import Submission.Helpers

namespace Submission

theorem maynard_primes_restricted_digits {d : ℕ} (hd : d < 10) :
    {p : ℕ | p.Prime ∧ d ∉ Nat.digits 10 p}.Infinite := by
  sorry

end Submission
