import ChallengeDeps
import Submission

open BirkhoffPoritsky
open Set
open TauCeti

variable {E : Type} [NormedAddCommGroup E] [InnerProductSpace ℝ E]
  [Fact (Module.finrank ℝ E = 2)]

theorem birkhoff_poritsky_centrally_symmetric {o : Orientation ℝ E (Fin 2)}
    (χ : StrictConvexBilliardTable o) (hχ : ContDiff ℝ 2 χ)
    (hκ : ∀ s, deriv (deriv χ) s ≠ 0)
    (hsymm : IsCentrallySymmetric (range χ))
    (ψ₀ : ℝ → ℝ) (hα : χ.IsInvariantGraph ψ₀) (hρ : hα.rotationNumber hχ = 1 / 4)
    (hper : ∀ s, ∃ k : ℤ, χ.nextCollision^[4] (s, ψ₀ s) = (s + k * χ.period, ψ₀ s))
    (hfol : ∃ F : Set (ℝ → ℝ),
      (∀ ψ ∈ F, χ.IsInvariantGraph ψ ∧ ∀ s, ψ₀ s < ψ s) ∧
      (∀ s v, ψ₀ s < v → v < 1 → ∃ ψ ∈ F, ψ s = v) ∧
      (∀ ψ ∈ F, ∀ ψ' ∈ F, ∀ s, ψ s = ψ' s → ψ = ψ')) :
    IsEllipse (range χ) := by
  exact Submission.birkhoff_poritsky_centrally_symmetric χ hχ hκ hsymm ψ₀ hα hρ hper hfol
