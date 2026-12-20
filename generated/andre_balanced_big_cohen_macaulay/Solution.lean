import Mathlib
import Submission

theorem andre_balanced_big_cohen_macaulay (R : Type) [CommRing R] [IsLocalRing R] [IsNoetherianRing R] [IsDomain R]
    [IsAdicComplete (IsLocalRing.maximalIdeal R) R] :
    ∃ (B : Type) (_ : CommRing B) (_ : Algebra R B),
      IsLocalRing.maximalIdeal R • (⊤ : Submodule R B) ≠ ⊤ ∧
      ∀ x : List R,
        (x.length : WithBot ℕ∞) = ringKrullDim R →
        (Ideal.span {r : R | r ∈ x}).radical = IsLocalRing.maximalIdeal R →
        RingTheory.Sequence.IsRegular B x := by
  exact Submission.andre_balanced_big_cohen_macaulay R
