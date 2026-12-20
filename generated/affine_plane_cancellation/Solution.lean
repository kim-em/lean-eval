import Mathlib
import Submission

theorem affine_plane_cancellation {k A : Type} [Field k] [PerfectField k] [CommRing A] [Algebra k A]
    (m : ℕ) (h : Nonempty (MvPolynomial (Fin m) A ≃ₐ[k] MvPolynomial (Fin (m + 2)) k)) :
    Nonempty (A ≃ₐ[k] MvPolynomial (Fin 2) k) := by
  exact Submission.affine_plane_cancellation m h
