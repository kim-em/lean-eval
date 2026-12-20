import Mathlib
import Submission

theorem goldfeld_gross_zagier_class_number (K : Type) [Field K] [NumberField K]
    (hdeg : Module.finrank ℚ K = 2) (hneg : NumberField.discr K < 0) :
    let Δ : ℕ := (NumberField.discr K).natAbs
    (1 / 7000 : ℝ) * Real.log (Δ : ℝ) *
      (∏ p ∈ Δ.primeFactors.erase Δ,
        (1 - (Nat.floor (2 * Real.sqrt (p : ℝ)) : ℝ) / ((p : ℝ) + 1))) <
      (NumberField.classNumber K : ℝ) := by
  exact Submission.goldfeld_gross_zagier_class_number K hdeg hneg
