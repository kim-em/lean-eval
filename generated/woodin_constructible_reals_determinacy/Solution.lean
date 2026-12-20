import ChallengeDeps
import Submission

open LeanEval.SetTheory
open Cardinal FirstOrder Ordinal Set

universe u

theorem woodin_constructible_reals_determinacy {δ : ℕ → Cardinal.{u}} {κ : Cardinal.{u}}
    (hmono : StrictMono δ)
    (hwoodin : ∀ n : ℕ, WoodinConstructibleRealsDeterminacy.IsWoodinCardinal (δ n))
    (hlt : (⨆ n : ℕ, δ n) < κ)
    (hκ : WoodinConstructibleRealsDeterminacy.IsMeasurableCardinal κ)
    (A : Set (ℕ → ℕ))
    (hA : WoodinConstructibleRealsDeterminacy.encodeRealSet.{u} A ∈
      WoodinConstructibleRealsDeterminacy.constructibleReals.{u}) :
    (∃ σ : List ℕ → ℕ,
      WoodinConstructibleRealsDeterminacy.encodeStrategy.{u} σ ∈
        WoodinConstructibleRealsDeterminacy.constructibleReals.{u} ∧
      ∀ τ : List ℕ → ℕ, WoodinConstructibleRealsDeterminacy.strategicPlay σ τ ∈ A) ∨
    (∃ τ : List ℕ → ℕ,
      WoodinConstructibleRealsDeterminacy.encodeStrategy.{u} τ ∈
        WoodinConstructibleRealsDeterminacy.constructibleReals.{u} ∧
      ∀ σ : List ℕ → ℕ, WoodinConstructibleRealsDeterminacy.strategicPlay σ τ ∉ A) := by
  exact Submission.woodin_constructible_reals_determinacy hmono hwoodin hlt hκ A hA
