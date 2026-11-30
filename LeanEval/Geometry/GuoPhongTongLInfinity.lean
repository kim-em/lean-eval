import TauCeti.Geometry.Manifold.Complex.HessianEquation
import TauCeti.Geometry.Manifold.Complex.HessianEntropy
import TauCeti.Geometry.Manifold.Complex.DegeneratingKahler
import EvalTools.Markers

/-!
# `L^∞` estimates for complex Monge–Ampère and fully non-linear equations

We formalise Theorems 1 and 2 of B. Guo, D. H. Phong and F. Tong, *On `L^∞` estimates for complex
Monge–Ampère equations*, Ann. of Math. 198 (1) (2023),
https://doi.org/10.4007/annals.2023.198.1.4 (arXiv:2106.02224), stated with Tau Ceti's complex
Hessian equation.

Let `(X, ω_X)` be a compact Kähler manifold of complex dimension `n`, `V = ∫_X ω_X^n`, and let
`(f, Γ)` be an admissible pair with structural constant `γ > 0`, that is
`det (∂ f(λ[h]) / ∂ h_{ij}) = ∏_j ∂f/∂λ_j ≥ γ` on `Γ`. For `p > n` the entropy of `F` is
`Ent_p(F) = V⁻¹ ∫_X e^{nF} |F|^p ω_X^n`.

* **Theorem 1** (fixed background). If `φ ∈ C²(X)` solves `f(λ[h_φ]) = e^F`, `sup_X φ = 0`,
  `λ[h_φ] ∈ Γ`, where `λ[h_φ]` are the eigenvalues of `ω_X + i∂∂̄φ` relative to `ω_X` and
  `∫_X e^{nF} ω_X^n = V`, then `sup_X |φ| ≤ C` with `C` depending only on `n`, `p`, `γ`, `ω_X`
  and `Ent_p(F)`.
* **Theorem 2** (degenerating backgrounds). Let `χ` be a closed semipositive real (1,1)-form and
  `ω_t = χ + t ω_X`, `V_t = ∫_X ω_t^n` for `t ∈ (0, 1]`. If `φ_t ∈ C²(X)` solves
  `f(λ[h_{t,φ_t}]) = c_t e^{F_t}`, `sup_X φ_t = 0`, `λ[h_{t,φ_t}] ∈ Γ`, where `λ[h_{t,φ}]` are
  the eigenvalues of `ω_t + i∂∂̄φ` relative to `ω_X`, `c_t > 0` and
  `∫_X e^{nF_t} ω_X^n = V`, then `sup_X |φ_t| ≤ C` with `C` depending only on `ω_X`, `χ`, `p`,
  `n`, `γ` and upper bounds for `c_t^n / V_t`, the energy
  `E_t(φ_t) = V_t⁻¹ ∫_X (-φ_t) f(λ[h_{t,φ_t}])^n ω_X^n` and `Ent_p(F_t)`.

## Conventions

* `X` is a complex manifold modelled on `𝓘(ℂ, E)`, with `n = finrank ℂ E`. It is compact,
  Hausdorff and connected. Its complex structure is
  `J = TauCeti.SmoothAlmostComplexStructure.ofComplexManifold E X`, and a Kähler form is a smooth
  real two-form `ω` with `ω.IsKahler J`: closed, `J`-invariant, `ω(v, Jv) > 0` for `v ≠ 0`.
* A closed semipositive real (1,1)-form `χ` is a smooth real two-form with `χ.IsClosed`,
  `χ.Invariant J` and `χ(v, Jv) ≥ 0` for every tangent vector `v`, the hypotheses under which
  Tau Ceti proves `ω_t = TauCeti.SmoothTwoForm.degeneratingKahlerForm χ ω t` Kähler for `t > 0`.
* `(f, Γ)` satisfies `TauCeti.IsAdmissiblePair Γ f` (`Γ` an open symmetric cone with
  `Γ_n ⊆ Γ ⊆ Γ_1`; `f` `C¹` on `Γ`, symmetric, homogeneous of degree one, with positive partial
  derivatives) and `TauCeti.HasStructuralConstant Γ f γ` (`∏_j ∂f/∂λ_j ≥ γ` on `Γ`).
* The equation is `TauCeti.IsNormalizedSolution ω α Γ f F c φ` with background `α = ω_X` (Theorem
  1, with `c = 1`) or `α = ω_t` (Theorem 2): `c > 0`, `F` continuous, `φ` of class `C²` with
  `λ ∈ Γ` everywhere, `f(λ) = c e^F` pointwise, `φ ≤ 0` and `φ = 0` somewhere. The eigenvalues
  are `TauCeti.relEigenvalueFunction E ω α φ x`, those of `α + i∂∂̄φ` relative to `ω_X`.
* The normalization `∫_X e^{nF} ω_X^n = V` is `TauCeti.IsNormalizedHessianDensity ω F`, the
  entropy is `TauCeti.hessianEntropy ω p F`, integrals `∫_X g ω^n` are `TauCeti.formPowIntegral ω
  g`, and `V_t` is `TauCeti.SmoothTwoForm.degeneratingKahlerVolume χ ω t`.
-/

open Module TauCeti
open scoped Manifold TauCeti.ComplexManifold

/- The scope `ContDiff` would provide `∞`, but also makes `ω` a token. -/
local notation "∞" => ((⊤ : ℕ∞) : WithTop ℕ∞)

noncomputable section

namespace GuoPhongTong

variable {E : Type*} [NormedAddCommGroup E] [NormedSpace ℂ E] [FiniteDimensional ℂ E]
  {X : Type*} [TopologicalSpace X] [ChartedSpace E X] [IsManifold 𝓘(ℂ, E) ∞ X]

/-- **Guo–Phong–Tong, Theorem 1** (fixed background). Let `(X, ω_X)` be a compact connected
Kähler manifold of complex dimension `n`, `p > n`, `γ > 0` and `K` a bound for the entropy. There
is `C` such that for every admissible pair `(f, Γ)` with structural constant `γ`, every `F` with
`∫_X e^{nF} ω_X^n = ∫_X ω_X^n` and `Ent_p(F) ≤ K`, and every `C²` solution `φ` of
`f(λ[h_φ]) = e^F`, `λ[h_φ] ∈ Γ`, `sup_X φ = 0`, we have `sup_X |φ| ≤ C`. -/
@[eval_problem]
theorem theorem_1 [T2Space X] [CompactSpace X] [ConnectedSpace X]
    (ω : SmoothTwoForm 𝓘(ℝ, E) X)
    (hω : ω.IsKahler (SmoothAlmostComplexStructure.ofComplexManifold E X))
    (p : ℝ) (hp : (finrank ℂ E : ℝ) < p) (γ : ℝ) (hγ : 0 < γ) (K : ℝ) :
    ∃ C : ℝ, ∀ (Γ : Set (Fin (finrank ℂ E) → ℝ)) (f : (Fin (finrank ℂ E) → ℝ) → ℝ),
      IsAdmissiblePair Γ f → HasStructuralConstant Γ f γ →
      ∀ (F φ : X → ℝ), IsNormalizedHessianDensity ω F → hessianEntropy ω p F ≤ K →
        IsNormalizedSolution ω ω.val Γ f F 1 φ →
        ∀ x, |φ x| ≤ C := by
  sorry

/-- **Guo–Phong–Tong, Theorem 2** (degenerating backgrounds). Let `(X, ω_X)` be a compact
connected Kähler manifold of complex dimension `n`, `χ` a closed semipositive real (1,1)-form,
`p > n`, `γ > 0`, and `A`, `B`, `K` upper bounds. There is `C` such that for every `t ∈ (0, 1]`,
every admissible pair `(f, Γ)` with structural constant `γ`, every `F` with
`∫_X e^{nF} ω_X^n = ∫_X ω_X^n`, every `c > 0` and every `C²` solution `φ` of
`f(λ[h_{t,φ}]) = c e^F`, `λ[h_{t,φ}] ∈ Γ`, `sup_X φ = 0` with `ω_t = χ + t ω_X`, if
`c^n / V_t ≤ A`, `E_t(φ) = V_t⁻¹ ∫_X (-φ) f(λ[h_{t,φ}])^n ω_X^n ≤ B` and `Ent_p(F) ≤ K`, then
`sup_X |φ| ≤ C`. -/
@[eval_problem]
theorem theorem_2 [T2Space X] [CompactSpace X] [ConnectedSpace X]
    (ω : SmoothTwoForm 𝓘(ℝ, E) X)
    (hω : ω.IsKahler (SmoothAlmostComplexStructure.ofComplexManifold E X))
    (χ : SmoothTwoForm 𝓘(ℝ, E) X) (hχc : χ.IsClosed)
    (hχ : χ.Invariant (SmoothAlmostComplexStructure.ofComplexManifold E X))
    (hχ0 : ∀ (x : X) (v : E), 0 ≤ χ.val x ![v, Complex.I • v])
    (p : ℝ) (hp : (finrank ℂ E : ℝ) < p) (γ : ℝ) (hγ : 0 < γ) (A B K : ℝ) :
    ∃ C : ℝ, ∀ t ∈ Set.Ioc (0 : ℝ) 1,
      ∀ (Γ : Set (Fin (finrank ℂ E) → ℝ)) (f : (Fin (finrank ℂ E) → ℝ) → ℝ),
      IsAdmissiblePair Γ f → HasStructuralConstant Γ f γ →
      ∀ (F φ : X → ℝ) (c : ℝ), IsNormalizedHessianDensity ω F → hessianEntropy ω p F ≤ K →
        IsNormalizedSolution ω (SmoothTwoForm.degeneratingKahlerForm χ ω t).val Γ f F c φ →
        c ^ finrank ℂ E / SmoothTwoForm.degeneratingKahlerVolume χ ω t ≤ A →
        (SmoothTwoForm.degeneratingKahlerVolume χ ω t)⁻¹ *
            formPowIntegral ω (fun x ↦ -φ x *
              f (relEigenvalueFunction E ω (SmoothTwoForm.degeneratingKahlerForm χ ω t).val φ x)
                ^ finrank ℂ E) ≤ B →
        ∀ x, |φ x| ≤ C := by
  sorry

end GuoPhongTong
