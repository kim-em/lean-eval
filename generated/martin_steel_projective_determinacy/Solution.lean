import ChallengeDeps
import Submission

open LeanEval.SetTheory
open Cardinal FirstOrder Set

universe u

theorem martin_steel_projective_determinacy {n : ℕ} (hn : 1 ≤ n)
    {δ : Fin n → Cardinal.{u}} {κ : Cardinal.{u}}
    (hmono : StrictMono δ)
    (hwoodin : ∀ i : Fin n, MartinSteelProjectiveDeterminacy.IsWoodinCardinal (δ i))
    (hlt : ∀ i : Fin n, δ i < κ)
    (hκ : MartinSteelProjectiveDeterminacy.IsMeasurableCardinal κ)
    {A : Set (ℕ → ℕ)} (hA : MartinSteelProjectiveDeterminacy.IsProjectivePi (n + 1) A) :
    MartinSteelProjectiveDeterminacy.IsDetermined A := by
  exact Submission.martin_steel_projective_determinacy hn hmono hwoodin hlt hκ hA
