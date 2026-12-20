import ChallengeDeps

open LeanEval.SetTheory
open Cardinal FirstOrder Ordinal Set

universe u

theorem jensen_covering_lemma (h0 : ¬ JensenCoveringLemma.ZeroSharpExists.{u})
    {X : ZFSet.{u}} (hX_ord : ∀ x ∈ X, ZFSet.IsOrdinal x)
    (hX_uncount : aleph 1 ≤ #X.toSet) :
    ∃ Y ∈ JensenCoveringLemma.constructibleClass.{u},
      X ⊆ Y ∧ (∀ y ∈ Y, ZFSet.IsOrdinal y) ∧ #Y.toSet = #X.toSet := by
  sorry
