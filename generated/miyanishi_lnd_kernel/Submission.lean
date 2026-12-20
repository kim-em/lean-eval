import Mathlib
import Submission.Helpers

namespace Submission

theorem miyanishi_lnd_kernel {k : Type} [Field k] [CharZero k]
    (D : Derivation k (MvPolynomial (Fin 3) k) (MvPolynomial (Fin 3) k))
    (hD_ne : D ≠ 0)
    (hD_nil : ∀ f : MvPolynomial (Fin 3) k, ∃ n : ℕ, (D^[n]) f = 0) :
    ∃ f g : MvPolynomial (Fin 3) k,
      AlgebraicIndependent k ![f, g] ∧
      (Algebra.adjoin k ({f, g} : Set (MvPolynomial (Fin 3) k)) :
        Set (MvPolynomial (Fin 3) k)) = {p | D p = 0} := by
  sorry

end Submission
