import Mathlib
import Submission.Helpers

namespace Submission

theorem affine_plane_cancellation {k A : Type} [Field k] [PerfectField k] [CommRing A] [Algebra k A]
    (m : ℕ) (h : Nonempty (MvPolynomial (Fin m) A ≃ₐ[k] MvPolynomial (Fin (m + 2)) k)) :
    Nonempty (A ≃ₐ[k] MvPolynomial (Fin 2) k) := by
  sorry

end Submission
