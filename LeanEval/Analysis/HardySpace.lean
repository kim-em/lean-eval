import Mathlib.Analysis.Fourier.AddCircle
import Mathlib.MeasureTheory.Function.L1Space.Integrable
import Mathlib.Topology.Algebra.Module.Complement
import EvalTools.Markers

namespace LeanEval
namespace Analysis

/-!
# Nonexistence of bounded projections from `L^1` onto `H^1`

The Hardy space `H^1` consists of those `L^1` functions on the unit circle whose
negative Fourier coefficients vanish. D. J. Newman showed that there is no bounded
linear projection from `L^1` onto `H^1`. The theorem below phrases the result
using `Submodule.ClosedComplemented`.
-/

open MeasureTheory Submodule

set_option linter.deprecated false in
/-- The boundary Hardy space `H^1`: those `L^1` functions whose negative Fourier
coefficients vanish. -/
def H1 : Submodule ℂ (Lp ℂ 1 (AddCircle.haarAddCircle (T := 1))) where
  carrier := {f | ∀ n : ℤ, n < 0 → fourierCoeff f n = 0}
  zero_mem' := by
    intro n _
    rw [show (0 : Lp ℂ 1 (AddCircle.haarAddCircle (T := 1))) = (0 : ℂ) • 0 from
      (zero_smul ℂ _).symm]
    exact (congrFun (fourierCoeff_congr_ae (Lp.coeFn_smul _ _)) n).trans
      ((fourierCoeff.const_smul _ _ _).trans (zero_smul ℂ _))
  add_mem' := by
    intro f g hf hg n hn
    calc fourierCoeff (⇑(f + g)) n = fourierCoeff (⇑f + ⇑g) n :=
          congrFun (fourierCoeff_congr_ae (Lp.coeFn_add f g)) n
      _ = fourierCoeff (⇑f) n + fourierCoeff (⇑g) n :=
          congrFun (fourierCoeff.add (L1.integrable_coeFn f) (L1.integrable_coeFn g)) n
      _ = 0 := by rw [hf n hn, hg n hn, add_zero]
  smul_mem' := by
    intro c f hf n hn
    calc fourierCoeff (⇑(c • f)) n = fourierCoeff (c • ⇑f) n :=
          congrFun (fourierCoeff_congr_ae (Lp.coeFn_smul c f)) n
      _ = c • fourierCoeff (⇑f) n := fourierCoeff.const_smul _ _ _
      _ = 0 := by rw [hf n hn, smul_zero]

/-- There is no bounded projection from `L^1` onto `H^1`. In the language of
topological vector spaces, `H^1` has no topological complement in `L^1`. -/
@[eval_problem]
theorem H1_not_closedComplemented :
    ¬ H1.ClosedComplemented := by
  sorry

end Analysis
end LeanEval
