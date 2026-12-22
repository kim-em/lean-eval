import TauCeti.MeasureTheory.Function.Lp.Operator.SchurMultiplier.Norm
import TauCeti.Algebra.BigOperators.Fin
import TauCeti.Algebra.BigOperators.MultiIndexChoose
import EvalTools.Markers

/-!
# Schur multipliers in Schatten–von Neumann classes

We formalise the main theorem of J. M. Conde-Alonso, A. M. González-Pérez, J. Parcet and
E. Tablate, *Schur multipliers in Schatten-von Neumann classes*, Ann. of Math. 198 (3) (2023),
1229–1260, https://doi.org/10.4007/annals.2023.198.3.5 (arXiv:2201.05511), Theorem A.

**Theorem A.** If `M ∈ C^{[n/2]+1}(ℝ²ⁿ ∖ {x = y})` and `1 < p < ∞`, then
`‖S_M : S_p(ℝⁿ) → S_p(ℝⁿ)‖ ≲ p²/(p - 1) |||M|||_HMS`, where
`|||M|||_HMS = ∑_{|γ| ≤ [n/2]+1} ‖ |x - y|^{|γ|} (|∂_x^γ M(x, y)| + |∂_y^γ M(x, y)|) ‖_∞`.

## Conventions

* `S_p(ℝⁿ)` is the Schatten class of operators on the complex Hilbert space `L²(ℝⁿ)`. The norm of
  `S_M` on `S_p` is Tau Ceti's `TauCeti.schurMultiplierNorm`: the supremum in `[0, ∞]` of
  `‖S_M(A)‖_p` over Hilbert–Schmidt operators `A` with `‖A‖_p ≤ 1`, where `S_M` multiplies the
  kernel of `A` by `M`.
* The implicit constant depends only on the dimension `n`, not on `p` or `M`.
* `TauCeti.schurMultiplierNorm` takes a symbol in `L^∞(ℝⁿ × ℝⁿ)`. This is no restriction: the term
  `γ = 0` of `|||M|||_HMS` is `2 ‖M‖_∞`, so the bound says nothing for an `M` that is not
  essentially bounded.
* `M` is defined on all of `ℝⁿ × ℝⁿ`. For `n > 0` its values on the diagonal, a null set, affect
  neither side.
-/

open MeasureTheory TauCeti
open scoped ENNReal NNReal

namespace HormanderMikhlinSchur

/-- The partial derivative `∂^γ f` of a function on `ℝⁿ`, for a multi-index `γ`: the iterated
derivative of order `|γ|` evaluated on the list containing each basis vector `eᵢ` exactly `γᵢ`
times. -/
noncomputable def multiDeriv {n : ℕ} (γ : Fin n → ℕ) (f : EuclideanSpace ℝ (Fin n) → ℂ)
    (x : EuclideanSpace ℝ (Fin n)) : ℂ :=
  iteratedFDeriv ℝ (∑ i, γ i) f x fun j ↦ EuclideanSpace.single (multiIndexWord γ j) 1

/-- The Hörmander–Mikhlin–Schur norm
`|||M|||_HMS = ∑_{|γ| ≤ [n/2]+1} ‖ |x - y|^{|γ|} (|∂_x^γ M(x, y)| + |∂_y^γ M(x, y)|) ‖_∞`. -/
noncomputable def hmsNorm {n : ℕ}
    (M : EuclideanSpace ℝ (Fin n) × EuclideanSpace ℝ (Fin n) → ℂ) : ℝ≥0∞ :=
  ∑ γ ∈ multiIndicesLE (Fin n) (n / 2 + 1),
    eLpNorm (fun z ↦ ‖z.1 - z.2‖ ^ (∑ i, γ i) *
      (‖multiDeriv γ (fun x ↦ M (x, z.2)) z.1‖ + ‖multiDeriv γ (fun y ↦ M (z.1, y)) z.2‖))
      ∞ (volume.prod volume)

/-- **Conde-Alonso, González-Pérez, Parcet, Tablate, Theorem A.** There is a constant `C`
depending only on `n` such that, for `1 < p < ∞` and every essentially bounded symbol `M` of class
`C^{[n/2]+1}` off the diagonal of `ℝⁿ × ℝⁿ`, the Schur multiplier `S_M` satisfies
`‖S_M : S_p → S_p‖ ≤ C p²/(p - 1) |||M|||_HMS`. -/
@[eval_problem]
theorem schurMultiplierNorm_le_hmsNorm (n : ℕ) :
    ∃ C : ℝ≥0, ∀ (p : ℝ≥0∞) [Fact (1 ≤ p)], 1 < p → p < ∞ →
      ∀ (M : EuclideanSpace ℝ (Fin n) × EuclideanSpace ℝ (Fin n) → ℂ)
        (hM : MemLp M ∞ (volume.prod volume)),
        ContDiffOn ℝ (n / 2 + 1 : ℕ) M {z | z.1 ≠ z.2} →
          schurMultiplierNorm p (hM.toLp M) ≤ C * (p ^ 2 / (p - 1)) * hmsNorm M := by
  sorry

end HormanderMikhlinSchur
