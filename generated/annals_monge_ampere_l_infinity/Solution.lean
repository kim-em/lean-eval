import TauCeti.Analysis.MvPolynomial.NewtonMaclaurin
import TauCeti.Geometry.Manifold.Complex.HessianEquation
import TauCeti.Geometry.Manifold.Complex.HessianEntropy
import TauCeti.Geometry.Manifold.Complex.DegeneratingKahler
import Submission
/-!
# Main statements from "On `L^∞` estimates for complex Monge–Ampère equations"

We formalise Theorems 1, 2, 4, 5 and 6 of B. Guo, D. H. Phong and F. Tong, *On `L^∞` estimates
for complex Monge–Ampère equations*, Ann. of Math. 198 (1) (2023), 393–418,
https://doi.org/10.4007/annals.2023.198.1.4 (arXiv:2106.02224), stated with Tau Ceti's complex
Hessian equation. Theorem numbers are those of the arXiv text.

Let `(X, ω_X)` be a compact connected Kähler manifold of complex dimension `n`,
`V = ∫_X ω_X^n`, and `χ ≥ 0` a smooth closed real (1,1)-form. For `t ∈ (0, 1]` put
`ω_t = χ + t ω_X`, `V_t = ∫_X ω_t^n`, and for a `C²` function `φ` let `λ[h_{t,φ}]` be the
eigenvalues of `ω_t + i∂∂̄φ` relative to `ω_X`. Let `(f, Γ)` be an admissible pair with
structural constant `γ > 0`, that is `det (∂ f(λ[h]) / ∂ h_{ij}) = ∏_j ∂f/∂λ_j ≥ γ` on `Γ`. The
equations are `f(λ[h_{t,φ}]) = c_t e^{F_t}`, `sup_X φ = 0`, `λ ∈ Γ`, with `F_t` normalised by
`∫_X e^{n F_t} ω_X^n = V`. The paper bounds `sup_X |φ|` in terms of the entropy
`Ent_p(F) = V⁻¹ ∫_X e^{nF} |F|^p ω_X^n` (`p > n`), the relative volume `c_t^n / V_t` and the
energy `E_t(φ) = V_t⁻¹ ∫_X (-φ) f(λ[h_{t,φ}])^n ω_X^n`.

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
* The equation is `TauCeti.IsNormalizedSolution ω α Γ f F c φ` with background `α = ω_X` or
  `α = ω_t`: `c > 0`, `F` continuous, `φ` of class `C²` with `λ ∈ Γ` everywhere,
  `f(λ) = c e^F` pointwise, `φ ≤ 0` and `φ = 0` somewhere. The eigenvalues are
  `TauCeti.relEigenvalueFunction E ω α φ x`, those of `α + i∂∂̄φ` relative to `ω_X`.
* The normalization `∫_X e^{nF} ω_X^n = V` is `TauCeti.IsNormalizedHessianDensity ω F`, the
  entropy is `TauCeti.hessianEntropy ω p F`, integrals `∫_X g ω^n` are
  `TauCeti.formPowIntegral ω g`, and `V_t` is
  `TauCeti.SmoothTwoForm.degeneratingKahlerVolume χ ω t`.
* The Monge–Ampère equation `(ω_t + i∂∂̄φ)^n = c^n e^{nF} ω_X^n`, `ω_t + i∂∂̄φ > 0`, of
  Theorem 4 is the equation of the pair `((∏_j λ_j)^{1/n}, Γ_n)`, since
  `(ω_t + i∂∂̄φ)^n = (∏_j λ_j) ω_X^n`. The Hessian equation
  `(ω_t + i∂∂̄φ)^k ∧ ω_X^{n-k} = c^k e^{kF} ω_X^n`, `λ ∈ Γ_k`, of Theorem 6 is the equation of the
  pair `((σ_k / binom(n, k))^{1/k}, Γ_k)`, since
  `(ω_t + i∂∂̄φ)^k ∧ ω_X^{n-k} = (σ_k(λ) / binom(n, k)) ω_X^n`. The cone `Γ_k` is
  `TauCeti.hessianCone n k`.
-/

open Module MvPolynomial TauCeti
open scoped Manifold TauCeti.ComplexManifold

/- The scope `ContDiff` would provide `∞`, but also makes `ω` a token. -/
local notation "∞" => ((⊤ : ℕ∞) : WithTop ℕ∞)

noncomputable section

namespace MongeAmpereLInfinity

variable {E : Type*} [NormedAddCommGroup E] [NormedSpace ℂ E] [FiniteDimensional ℂ E]
  {X : Type*} [TopologicalSpace X] [ChartedSpace E X] [IsManifold 𝓘(ℂ, E) ∞ X]

/-- **Guo–Phong–Tong, Theorem 1** (fixed background). Let `(X, ω_X)` be a compact connected
Kähler manifold of complex dimension `n`, `p > n`, `γ > 0` and `K` a bound for the entropy. There
is `C` such that for every admissible pair `(f, Γ)` with structural constant `γ`, every `F` with
`∫_X e^{nF} ω_X^n = ∫_X ω_X^n` and `Ent_p(F) ≤ K`, and every `C²` solution `φ` of
`f(λ[h_φ]) = e^F`, `λ[h_φ] ∈ Γ`, `sup_X φ = 0`, we have `sup_X |φ| ≤ C`. -/
theorem theorem_1 [T2Space X] [CompactSpace X] [ConnectedSpace X]
    (ω : SmoothTwoForm 𝓘(ℝ, E) X)
    (hω : ω.IsKahler (SmoothAlmostComplexStructure.ofComplexManifold E X))
    (p : ℝ) (hp : (finrank ℂ E : ℝ) < p) (γ : ℝ) (hγ : 0 < γ) (K : ℝ) :
    ∃ C : ℝ, ∀ (Γ : Set (Fin (finrank ℂ E) → ℝ)) (f : (Fin (finrank ℂ E) → ℝ) → ℝ),
      IsAdmissiblePair Γ f → HasStructuralConstant Γ f γ →
      ∀ (F φ : X → ℝ), IsNormalizedHessianDensity ω F → hessianEntropy ω p F ≤ K →
        IsNormalizedSolution ω ω.val Γ f F 1 φ →
        ∀ x, |φ x| ≤ C := Submission.MongeAmpereLInfinity.theorem_1 ω hω p hp γ hγ K

/-- **Guo–Phong–Tong, Theorem 1** (fixed background), in the form its proof establishes: the
right-hand side is `c e^F` with `F` normalised and `c^n` bounded by `A`. With `c = 1` this is
`theorem_1`; unlike `theorem_1` it has instances for the Hessian pairs `(σ_k^{1/k}, Γ_k)`,
`k < n`, which admit no solution with `c = 1` and normalised `F`. Conversely it follows from
`theorem_1` with structural constant `γ / A`, applied to the pair `(f / c, Γ)`. -/
theorem theorem_1_rescaled [T2Space X] [CompactSpace X] [ConnectedSpace X]
    (ω : SmoothTwoForm 𝓘(ℝ, E) X)
    (hω : ω.IsKahler (SmoothAlmostComplexStructure.ofComplexManifold E X))
    (p : ℝ) (hp : (finrank ℂ E : ℝ) < p) (γ : ℝ) (hγ : 0 < γ) (A K : ℝ) :
    ∃ C : ℝ, ∀ (Γ : Set (Fin (finrank ℂ E) → ℝ)) (f : (Fin (finrank ℂ E) → ℝ) → ℝ),
      IsAdmissiblePair Γ f → HasStructuralConstant Γ f γ →
      ∀ (F φ : X → ℝ) (c : ℝ), IsNormalizedHessianDensity ω F → hessianEntropy ω p F ≤ K →
        IsNormalizedSolution ω ω.val Γ f F c φ → c ^ finrank ℂ E ≤ A →
        ∀ x, |φ x| ≤ C := Submission.MongeAmpereLInfinity.theorem_1_rescaled ω hω p hp γ hγ A K

/-- **Guo–Phong–Tong, Theorem 2** (degenerating backgrounds). Let `(X, ω_X)` be a compact
connected Kähler manifold of complex dimension `n`, `χ` a closed semipositive real (1,1)-form,
`p > n`, `γ > 0`, and `A`, `B`, `K` upper bounds. There is `C` such that for every `t ∈ (0, 1]`,
every admissible pair `(f, Γ)` with structural constant `γ`, every `F` with
`∫_X e^{nF} ω_X^n = ∫_X ω_X^n`, every `c > 0` and every `C²` solution `φ` of
`f(λ[h_{t,φ}]) = c e^F`, `λ[h_{t,φ}] ∈ Γ`, `sup_X φ = 0` with `ω_t = χ + t ω_X`, if
`c^n / V_t ≤ A`, `E_t(φ) = V_t⁻¹ ∫_X (-φ) f(λ[h_{t,φ}])^n ω_X^n ≤ B` and `Ent_p(F) ≤ K`, then
`sup_X |φ| ≤ C`. -/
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
        ∀ x, |φ x| ≤ C := Submission.MongeAmpereLInfinity.theorem_2 ω hω χ hχc hχ hχ0 p hp γ hγ A B K

/-- **Guo–Phong–Tong, Theorem 4** (Monge–Ampère on degenerating backgrounds; Kołodziej,
Eyssidieux–Guedj–Zeriahi, Demailly–Pali). Let `(X, ω_X)` be a compact connected Kähler manifold
of complex dimension `n`, `χ` a closed semipositive real (1,1)-form, `q > n` and `K`. There is
`C` such that for every `t ∈ (0, 1]`, every `F` with `∫_X e^{nF} ω_X^n = ∫_X ω_X^n` and
`Ent_q(F) ≤ K`, every `c > 0` and every `C²` solution `φ` of
`(ω_t + i∂∂̄φ)^n = c^n e^{nF} ω_X^n`, `ω_t + i∂∂̄φ > 0`, `sup_X φ = 0`, we have
`sup_X |φ| ≤ C`. The equation is that of the pair `((∏_j λ_j)^{1/n}, Γ_n)`. -/
theorem theorem_4 [T2Space X] [CompactSpace X] [ConnectedSpace X]
    (ω : SmoothTwoForm 𝓘(ℝ, E) X)
    (hω : ω.IsKahler (SmoothAlmostComplexStructure.ofComplexManifold E X))
    (χ : SmoothTwoForm 𝓘(ℝ, E) X) (hχc : χ.IsClosed)
    (hχ : χ.Invariant (SmoothAlmostComplexStructure.ofComplexManifold E X))
    (hχ0 : ∀ (x : X) (v : E), 0 ≤ χ.val x ![v, Complex.I • v])
    (q : ℝ) (hq : (finrank ℂ E : ℝ) < q) (K : ℝ) :
    ∃ C : ℝ, ∀ t ∈ Set.Ioc (0 : ℝ) 1,
      ∀ (F φ : X → ℝ) (c : ℝ), IsNormalizedHessianDensity ω F → hessianEntropy ω q F ≤ K →
        IsNormalizedSolution ω (SmoothTwoForm.degeneratingKahlerForm χ ω t).val
          {μ | ∀ i, 0 < μ i} (fun μ ↦ (∏ i, μ i) ^ (finrank ℂ E : ℝ)⁻¹) F c φ →
        ∀ x, |φ x| ≤ C := Submission.MongeAmpereLInfinity.theorem_4 ω hω χ hχc hχ hχ0 q hq K

/-- **Guo–Phong–Tong, Theorem 5** (fully non-linear equations in `Γ_k` on degenerating
backgrounds). In the setting of `theorem_2`, fix `1 ≤ k ≤ n`, `q > n / k` and upper bounds `A`,
`L`. There is `C` such that for every `t ∈ (0, 1]`, every admissible pair `(f, Γ)` with
structural constant `γ`, every `F` with `∫_X e^{nF} ω_X^n = ∫_X ω_X^n` and
`∫_X e^{nqF} ω_X^n ≤ L` (the `q`-th power of `‖e^{nF}‖_{L^q}`), every `c > 0` with
`c^n / V_t ≤ A` and every `C²` solution `φ` of `f(λ[h_{t,φ}]) = c e^F`,
`λ[h_{t,φ}] ∈ Γ ∩ Γ_k`, `sup_X φ = 0`, we have `sup_X |φ| ≤ C`. -/
theorem theorem_5 [T2Space X] [CompactSpace X] [ConnectedSpace X]
    (ω : SmoothTwoForm 𝓘(ℝ, E) X)
    (hω : ω.IsKahler (SmoothAlmostComplexStructure.ofComplexManifold E X))
    (χ : SmoothTwoForm 𝓘(ℝ, E) X) (hχc : χ.IsClosed)
    (hχ : χ.Invariant (SmoothAlmostComplexStructure.ofComplexManifold E X))
    (hχ0 : ∀ (x : X) (v : E), 0 ≤ χ.val x ![v, Complex.I • v])
    (γ : ℝ) (hγ : 0 < γ) (k : ℕ) (hk : 1 ≤ k) (hkn : k ≤ finrank ℂ E) (q : ℝ)
    (hq : (finrank ℂ E : ℝ) / k < q) (A L : ℝ) :
    ∃ C : ℝ, ∀ t ∈ Set.Ioc (0 : ℝ) 1,
      ∀ (Γ : Set (Fin (finrank ℂ E) → ℝ)) (f : (Fin (finrank ℂ E) → ℝ) → ℝ),
      IsAdmissiblePair Γ f → HasStructuralConstant Γ f γ →
      ∀ (F φ : X → ℝ) (c : ℝ), IsNormalizedHessianDensity ω F →
        formPowIntegral ω (fun x ↦ Real.exp (finrank ℂ E * F x) ^ q) ≤ L →
        IsNormalizedSolution ω (SmoothTwoForm.degeneratingKahlerForm χ ω t).val Γ f F c φ →
        (∀ x, relEigenvalueFunction E ω (SmoothTwoForm.degeneratingKahlerForm χ ω t).val φ x ∈
          hessianCone (finrank ℂ E) k) →
        c ^ finrank ℂ E / SmoothTwoForm.degeneratingKahlerVolume χ ω t ≤ A →
        ∀ x, |φ x| ≤ C := Submission.MongeAmpereLInfinity.theorem_5 ω hω χ hχc hχ hχ0 γ hγ k hk hkn q hq A L

/-- **Guo–Phong–Tong, Theorem 6** (Hessian equations with a big class). Let `(X, ω_X)` be a
compact connected Kähler manifold of complex dimension `n`, `χ` a closed semipositive real
(1,1)-form with `∫_X χ^n > 0`, `1 ≤ k < n`, `q > n / k` and `L`. There is `C` such that for every
`t ∈ (0, 1]`, every `F` with `∫_X e^{nF} ω_X^n = ∫_X ω_X^n` and `∫_X e^{nqF} ω_X^n ≤ L`, every
`c > 0` and every `C²` solution `φ` of `(ω_t + i∂∂̄φ)^k ∧ ω_X^{n-k} = c^k e^{kF} ω_X^n`,
`λ[h_{t,φ}] ∈ Γ_k`, `sup_X φ = 0`, we have `sup_X |φ| ≤ C`. The equation is that of the pair
`((σ_k / binom(n, k))^{1/k}, Γ_k)`. -/
theorem theorem_6 [T2Space X] [CompactSpace X] [ConnectedSpace X]
    (ω : SmoothTwoForm 𝓘(ℝ, E) X)
    (hω : ω.IsKahler (SmoothAlmostComplexStructure.ofComplexManifold E X))
    (χ : SmoothTwoForm 𝓘(ℝ, E) X) (hχc : χ.IsClosed)
    (hχ : χ.Invariant (SmoothAlmostComplexStructure.ofComplexManifold E X))
    (hχ0 : ∀ (x : X) (v : E), 0 ≤ χ.val x ![v, Complex.I • v])
    (hbig : 0 < formPowIntegral χ 1)
    (k : ℕ) (hk : 1 ≤ k) (hkn : k < finrank ℂ E) (q : ℝ) (hq : (finrank ℂ E : ℝ) / k < q)
    (L : ℝ) :
    ∃ C : ℝ, ∀ t ∈ Set.Ioc (0 : ℝ) 1,
      ∀ (F φ : X → ℝ) (c : ℝ), IsNormalizedHessianDensity ω F →
        formPowIntegral ω (fun x ↦ Real.exp (finrank ℂ E * F x) ^ q) ≤ L →
        IsNormalizedSolution ω (SmoothTwoForm.degeneratingKahlerForm χ ω t).val
          (hessianCone (finrank ℂ E) k)
          (fun μ ↦ (eval μ (esymm (Fin (finrank ℂ E)) ℝ k) / (finrank ℂ E).choose k) ^
            (k : ℝ)⁻¹) F c φ →
        ∀ x, |φ x| ≤ C := Submission.MongeAmpereLInfinity.theorem_6 ω hω χ hχc hχ hχ0 hbig k hk hkn q hq L

end MongeAmpereLInfinity
