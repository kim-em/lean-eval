import Mathlib.Dynamics.SymbolicDynamics.Basic
import Mathlib.MeasureTheory.Measure.ProbabilityMeasure
import Mathlib.Probability.ProductMeasure
import TauCeti.Dynamics.Ergodic.IsomorphicModNull
import TauCeti.Geometry.Manifold.ContMDiffMap.Chart.FiniteAtlas
import TauCeti.Geometry.Manifold.Diffeomorph.Holder
import EvalTools.Markers

/-!
# Exponential mixing implies Bernoulli

We formalise Theorem 1.1 of D. Dolgopyat, A. Kanigowski and F. Rodriguez Hertz, *Exponential
mixing implies Bernoulli*, Ann. of Math. 199 (3) (2024), 1225–1292,
https://doi.org/10.4007/annals.2024.199.3.5 (arXiv:2106.03147).

**Theorem 1.1.** Let `f` be a `C^{1+α}` diffeomorphism of a compact manifold `M` preserving a
smooth measure `μ`. If `f` is exponentially mixing, then it is Bernoulli.

## Conventions

* The manifold `M` is a compact Hausdorff smooth manifold without boundary modelled on
  `EuclideanSpace ℝ (Fin d)`, with its Borel `σ`-algebra. Connectedness is not assumed.
* `f` is a `C^{1+α}` diffeomorphism for some `0 < α ≤ 1`: Tau Ceti's
  `TauCeti.HolderDiffeomorph I I M M 1 α`, a `C^1` diffeomorphism which, with its inverse, has
  `α`-Hölder first derivatives in charts. At `α = 1` this is `C^{1,1}` (Lipschitz first
  derivatives), not `C^2`; such a map is also `C^{1+α'}` for every `α' < 1`.
* A smooth measure is a probability measure with a smooth positive density against Lebesgue measure
  in every chart.
* Exponential mixing is the paper's definition (1.1): there are `r ∈ ℕ`, `C` and `η > 0` with
  `|∫ φ · (ψ ∘ fⁿ) dμ - ∫ φ dμ ∫ ψ dμ| ≤ C e^{-ηn} ‖φ‖_{C^r} ‖ψ‖_{C^r}` for all `φ, ψ ∈ C^r(M)`
  and `n ∈ ℕ`. The `C^r` norm is Tau Ceti's `ContMDiffMap.finiteAtlasSeminorm` of a compact chart
  atlas `TauCeti.CompactChartAtlas`: the largest coordinate derivative of order at most `r` on the
  compact pieces of the atlas. Different atlases give equivalent norms
  (`ContMDiffMap.exists_finiteAtlasSeminorm_le`), so the choice of atlas only changes `C`.
* Bernoulli is the paper's definition: `(f, μ)` is isomorphic to the two-sided shift on
  `{1, …, ℓ}^ℤ` with a product measure `p^ℤ`. Isomorphism is Tau Ceti's isomorphism mod 0,
  `TauCeti.IsIsomorphicModNull`.
-/

open Function MeasureTheory TauCeti
open scoped ContDiff Manifold NNReal

namespace DolgopyatKanigowskiRodriguezHertz

universe u

/-- The model space of a manifold of dimension `d`. -/
abbrev Model (d : ℕ) := EuclideanSpace ℝ (Fin d)

variable {d : ℕ} {M : Type u} [TopologicalSpace M] [ChartedSpace (Model d) M]

/-- `μ` is a smooth measure: in every chart it has a smooth density, positive on the chart target,
against Lebesgue measure. -/
def IsSmoothMeasure [MeasurableSpace M] (μ : Measure M) : Prop :=
  ∀ x : M, ∃ ρ : Model d → ℝ,
    ContDiffOn ℝ ∞ ρ (extChartAt 𝓘(ℝ, Model d) x).target ∧
    (∀ y ∈ (extChartAt 𝓘(ℝ, Model d) x).target, 0 < ρ y) ∧
    ∀ s : Set (Model d), MeasurableSet s → s ⊆ (extChartAt 𝓘(ℝ, Model d) x).target →
      μ ((extChartAt 𝓘(ℝ, Model d) x).source ∩ extChartAt 𝓘(ℝ, Model d) x ⁻¹' s) =
        ∫⁻ y in s, ENNReal.ofReal (ρ y)

/-- `f` is exponentially mixing for `μ` (the paper's definition (1.1)): for some `r ∈ ℕ` the
correlations of `C^r` observables decay exponentially, measured in the `C^r` norm of a compact
chart atlas `A`. -/
def IsExponentiallyMixing [IsManifold 𝓘(ℝ, Model d) ∞ M] [MeasurableSpace M]
    (f : M → M) (μ : Measure M) : Prop :=
  ∃ (A : CompactChartAtlas 𝓘(ℝ, Model d) M) (r : ℕ) (C η : ℝ), 0 < η ∧
    letI : IsManifold 𝓘(ℝ, Model d) r M := IsManifold.of_le (n := ∞) (by exact_mod_cast le_top)
    ∀ (φ ψ : C^r⟮𝓘(ℝ, Model d), M; 𝓘(ℝ, ℝ), ℝ⟯) (n : ℕ),
      |∫ x, φ x * ψ (f^[n] x) ∂μ - (∫ x, φ x ∂μ) * ∫ x, ψ x ∂μ| ≤
        C * Real.exp (-η * n) *
          ContMDiffMap.finiteAtlasSeminorm A.center A.piece r le_rfl φ *
          ContMDiffMap.finiteAtlasSeminorm A.center A.piece r le_rfl ψ

/-- `T` on `(X, μ)` is Bernoulli: isomorphic mod 0 to the two-sided shift on `ℤ → Fin ℓ` with the
product of copies of a probability law `p` on `Fin ℓ`. -/
def IsBernoulli {X : Type u} [MeasurableSpace X] (T : X → X) (μ : Measure X) : Prop :=
  ∃ (ℓ : ℕ) (p : ProbabilityMeasure (Fin ℓ)),
    IsIsomorphicModNull T μ (SymbolicDynamics.FullShift.shift (1 : ℤ) : (ℤ → Fin ℓ) → (ℤ → Fin ℓ))
      (Measure.infinitePi fun _ : ℤ ↦ (p : Measure (Fin ℓ)))

/-- **Dolgopyat–Kanigowski–Rodriguez Hertz, Theorem 1.1.** A `C^{1+α}` diffeomorphism `f` of a
compact manifold `M` preserving a smooth probability measure `μ`, for which `f` is exponentially
mixing, is Bernoulli. -/
@[eval_problem]
theorem bernoulli_of_exponentiallyMixing [T2Space M] [CompactSpace M]
    [IsManifold 𝓘(ℝ, Model d) ∞ M] [MeasurableSpace M] [BorelSpace M]
    {α : ℝ≥0} (hα : 0 < α) (hα₁ : α ≤ 1)
    (f : HolderDiffeomorph 𝓘(ℝ, Model d) 𝓘(ℝ, Model d) M M 1 α)
    (μ : Measure M) [IsProbabilityMeasure μ] (hμ : IsSmoothMeasure (d := d) μ)
    (hf : MeasurePreserving f μ μ) (hmix : IsExponentiallyMixing (d := d) f μ) :
    IsBernoulli f μ := by
  sorry

end DolgopyatKanigowskiRodriguezHertz
