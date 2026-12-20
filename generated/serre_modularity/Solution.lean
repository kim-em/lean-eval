import Mathlib.FieldTheory.Galois.Infinite
import Mathlib.FieldTheory.IsAlgClosed.AlgebraicClosure
import Mathlib.LinearAlgebra.Matrix.GeneralLinearGroup.Defs
import Mathlib.LinearAlgebra.Matrix.Trace
import Mathlib.RingTheory.Frobenius
import Mathlib.RingTheory.Unramified.Locus
import TauCeti.NumberTheory.ModularForms.Newforms.Fields
import Submission

open UpperHalfPlane
open scoped MatrixGroups

theorem serre_modularity {p : ℕ} (hp : p.Prime) {k : Type} [Field k] [Finite k] [CharP k p]
    (ρ : (AlgebraicClosure ℚ ≃ₐ[ℚ] AlgebraicClosure ℚ) →* GL (Fin 2) k)
    (hcont : IsOpen (ρ.ker : Set (AlgebraicClosure ℚ ≃ₐ[ℚ] AlgebraicClosure ℚ)))
    (hodd : ∀ c : AlgebraicClosure ℚ ≃ₐ[ℚ] AlgebraicClosure ℚ,
      c ≠ 1 → c * c = 1 → Matrix.det (ρ c : Matrix (Fin 2) (Fin 2) k) = -1)
    (hirr : ¬ ∃ v : Fin 2 → AlgebraicClosure k, v ≠ 0 ∧
      ∀ σ : AlgebraicClosure ℚ ≃ₐ[ℚ] AlgebraicClosure ℚ, ∃ a : AlgebraicClosure k,
        Matrix.mulVec ((ρ σ : Matrix (Fin 2) (Fin 2) k).map
          (algebraMap k (AlgebraicClosure k))) v = a • v) :
    ∃ (L : IntermediateField ℚ (AlgebraicClosure ℚ)) (_ : FiniteDimensional ℚ L)
      (_ : IsGalois ℚ L) (ρL : (L ≃ₐ[ℚ] L) →* GL (Fin 2) k),
      (∀ σ : AlgebraicClosure ℚ ≃ₐ[ℚ] AlgebraicClosure ℚ,
        ρ σ = ρL (AlgEquiv.restrictNormal σ L)) ∧
      ∃ (N : ℕ) (_ : NeZero N) (_ : p.Coprime N) (w : ℕ) (_ : 2 ≤ w)
        (f : HeckeRing.GL2.Newform N (w : ℤ))
        (lam : NumberField.RingOfIntegers (TauCeti.CoefficientField f) →+*
          AlgebraicClosure k),
        ∀ (ℓ : ℕ), ℓ.Prime → (hℓpN : ℓ.Coprime (p * N)) →
          ∃ (aℓ cℓ : NumberField.RingOfIntegers (TauCeti.CoefficientField f)),
            ((aℓ : TauCeti.CoefficientField f) : ℂ) = (qExpansion 1 f.toCuspForm).coeff ℓ ∧
            ((cℓ : TauCeti.CoefficientField f) : ℂ) =
              (f.χ (ZMod.unitOfCoprime ℓ
                (hℓpN.coprime_dvd_right (dvd_mul_left N p))) : ℂ) ∧
            ∀ (Q : Ideal (NumberField.RingOfIntegers L)) [Q.IsPrime]
              [Q.LiesOver (Ideal.span {(ℓ : ℤ)})],
              Algebra.IsUnramifiedAt ℤ Q ∧
              ∀ σ : L ≃ₐ[ℚ] L, IsArithFrobAt ℤ σ Q →
                algebraMap k (AlgebraicClosure k)
                  (Matrix.trace (ρL σ : Matrix (Fin 2) (Fin 2) k)) = lam aℓ ∧
                algebraMap k (AlgebraicClosure k)
                  (Matrix.det (ρL σ : Matrix (Fin 2) (Fin 2) k)) =
                    lam cℓ * (ℓ : AlgebraicClosure k) ^ (w - 1) := by
  exact Submission.serre_modularity hp ρ hcont hodd hirr
