import ChallengeDeps
import Submission

open LeanEval.AlgebraicTopology
open CategoryTheory ContRepresentation

theorem voevodsky_norm_residue (F : Type) [Field F] {m : ℕ} (hm : IsUnit (m : F)) (n : ℕ) :
    ∃ e : VoevodskyNormResidue.MilnorKGroupMod F m n ≃+
        continuousCohomology n (VoevodskyNormResidue.tateTwistRep F m n),
      ∀ u : Fin n → Fˣ,
        e (VoevodskyNormResidue.milnorSymbolMod F m n u) =
          VoevodskyNormResidue.iteratedKummerCup F m hm n u := by
  exact Submission.voevodsky_norm_residue F hm n
