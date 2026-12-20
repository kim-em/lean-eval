import Mathlib
import Submission

set_option autoImplicit false

theorem off_diagonal_ramsey_lower_bound (C p : ℝ) (hC : 1 < C)
    (hp0 : 0 < p) (hp1 : p < 1 / 2)
    (hCp : C = Real.log p / Real.log (1 - p)) :
    ∃ ε : ℝ, 0 < ε ∧ ∃ ℓ₀ : ℕ, ∀ ℓ : ℕ, ℓ₀ ≤ ℓ →
      ∀ n : ℕ, (n : ℝ) < (p ^ (-(1 / 2 : ℝ)) + ε) ^ ℓ →
        ∃ G : SimpleGraph (Fin n), G.CliqueFree ℓ ∧ Gᶜ.CliqueFree ⌈C * (ℓ : ℝ)⌉₊ := by
  exact Submission.off_diagonal_ramsey_lower_bound C p hC hp0 hp1 hCp
