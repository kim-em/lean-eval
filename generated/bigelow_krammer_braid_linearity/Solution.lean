import Mathlib.Analysis.Complex.Basic
import Mathlib.LinearAlgebra.Matrix.GeneralLinearGroup.Defs
import TauCeti.GroupTheory.SpecificGroups.Braid.Basic
import Submission

theorem bigelow_krammer_braid_linearity (n : ℕ) :
    ∃ (d : ℕ) (ρ : TauCeti.BraidGroup n →* Matrix.GeneralLinearGroup (Fin d) ℂ),
      Function.Injective ρ := by
  exact Submission.bigelow_krammer_braid_linearity n
