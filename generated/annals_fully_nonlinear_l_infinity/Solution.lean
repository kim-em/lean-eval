import TauCeti.Geometry.Manifold.Complex.HessianEquation
import Submission
/-!
# Main statements from "On `L^∞` estimates for fully non-linear partial differential equations"

We formalise Theorem 1 and Corollary 1 of B. Guo and D. H. Phong, *On `L^∞` estimates for fully
non-linear partial differential equations*, Ann. of Math. 200 (1) (2024), 365–398,
https://doi.org/10.4007/annals.2024.200.1.6 (arXiv:2204.12549), stated with Tau Ceti's complex
Hessian equation.

Let `(X, ω)` be a compact connected Hermitian manifold of complex dimension `n`. For a `C²`
function `φ`, let `λ[h_φ]` be the eigenvalues of `ω_φ = ω + i∂∂̄φ` relative to `ω`. Let
`(f, Γ)` satisfy the structural conditions (1)–(4) of the paper, with constant `γ`. Theorem 1:
for every `p > n`, a `C²` solution of `f(λ[h_φ]) = e^F`, `λ[h_φ] ∈ Γ`, normalised by
`sup φ = 0`, satisfies `sup |φ| ≤ C`, where `C` depends only on `X, ω, n, p, γ` and the entropy
`∫_X (1 + |F|^p) e^{nF} ω^n`.

## Conventions

* `X` is a complex manifold modelled on `𝓘(ℂ, E)`, with `n = finrank ℂ E`. It is compact,
  Hausdorff and connected. Its complex structure is
  `J = TauCeti.SmoothAlmostComplexStructure.ofComplexManifold E X`, and a Hermitian metric is a
  smooth real two-form `ω` with `ω.Compatible J`: `J`-invariant and `ω(v, Jv) > 0` for `v ≠ 0`.
* Conditions (1)–(4) on `(f, Γ)` are `TauCeti.IsAdmissiblePair Γ f` (`Γ` an open symmetric cone
  with `Γ_n ⊆ Γ ⊆ Γ_1`; `f` `C¹` on `Γ`, symmetric, homogeneous of degree one, with positive
  partial derivatives) and `TauCeti.HasStructuralConstant Γ f γ` (`∏_j ∂f/∂λ_j ≥ γ` on `Γ`).
  The paper also takes `f` positive on `Γ`; that is a separate hypothesis of `theorem_1`.
* The equation is `TauCeti.IsNormalizedSolution ω ω.val Γ f F 1 φ`: `F` continuous, `φ` of class
  `C²` with `λ ∈ Γ` everywhere, `f(λ) = e^F` pointwise, `φ ≤ 0` and `φ = 0` somewhere. The
  eigenvalues are `TauCeti.relEigenvalueFunction E ω ω.val φ x`, those of `ω + i∂∂̄φ` relative
  to `ω`.
* Integrals `∫_X g ω^n` are `TauCeti.formPowIntegral ω g`.
-/

open Module TauCeti
open scoped Manifold TauCeti.ComplexManifold

/- The scope `ContDiff` would provide `∞`, but also makes `ω` a token. -/
local notation "∞" => ((⊤ : ℕ∞) : WithTop ℕ∞)

noncomputable section

namespace FullyNonlinearLInfinity

variable {E : Type*} [NormedAddCommGroup E] [NormedSpace ℂ E] [FiniteDimensional ℂ E]
  {X : Type*} [TopologicalSpace X] [ChartedSpace E X] [IsManifold 𝓘(ℂ, E) ∞ X]

/-- **Guo–Phong, Theorem 1.** Let `(X, ω)` be a compact connected Hermitian manifold of complex
dimension `n`, `p > n`, `γ > 0` and `K`. There is `C` such that for every `(f, Γ)` satisfying the
structural conditions with constant `γ` and `f > 0` on `Γ`, every smooth `F` and every `C²`
solution `φ` of `f(λ[h_φ]) = e^F`, `λ[h_φ] ∈ Γ`, with `sup_X φ = 0` and
`∫_X (1 + |F|^p) e^{nF} ω^n ≤ K`, we have `sup_X |φ| ≤ C`. -/
theorem theorem_1 [T2Space X] [CompactSpace X] [ConnectedSpace X]
    (ω : SmoothTwoForm 𝓘(ℝ, E) X)
    (hω : ω.Compatible (SmoothAlmostComplexStructure.ofComplexManifold E X))
    (p : ℝ) (hp : (finrank ℂ E : ℝ) < p) (γ : ℝ) (hγ : 0 < γ) (K : ℝ) :
    ∃ C : ℝ, ∀ (Γ : Set (Fin (finrank ℂ E) → ℝ)) (f : (Fin (finrank ℂ E) → ℝ) → ℝ),
      IsAdmissiblePair Γ f → HasStructuralConstant Γ f γ → (∀ μ ∈ Γ, 0 < f μ) →
      ∀ (F φ : X → ℝ), ContMDiff 𝓘(ℝ, E) 𝓘(ℝ) ∞ F →
        IsNormalizedSolution ω ω.val Γ f F 1 φ →
        formPowIntegral ω (fun x ↦ (1 + |F x| ^ p) * Real.exp (finrank ℂ E * F x)) ≤ K →
        ∀ x, |φ x| ≤ C := Submission.FullyNonlinearLInfinity.theorem_1 ω hω p hp γ hγ K

/-- **Guo–Phong, Corollary 1.** Let `(X, ω)` be a compact connected Hermitian manifold of
complex dimension `n`, `p > n` and `K > 0`. There is `c > 0` such that for every `C²` function `φ`
with `ω_φ = ω + i∂∂̄φ > 0`, writing `e^{nF} = ω_φ^n / ω^n = det h_φ = ∏_j λ_j[h_φ]`: if
`∫_X e^{nF} |F|^p ω^n ≤ K` then `∫_X ω_φ^n = ∫_X e^{nF} ω^n ≥ c`.

The relative volume `e^{nF}` is the function `D` below, and `ω_φ > 0` is `λ[h_φ] ∈ Γ_n`. -/
theorem corollary_1 [T2Space X] [CompactSpace X] [ConnectedSpace X]
    (ω : SmoothTwoForm 𝓘(ℝ, E) X)
    (hω : ω.Compatible (SmoothAlmostComplexStructure.ofComplexManifold E X))
    (p : ℝ) (hp : (finrank ℂ E : ℝ) < p) (K : ℝ) (hK : 0 < K) :
    ∃ c : ℝ, 0 < c ∧ ∀ φ : X → ℝ, IsAdmissiblePotential ω ω.val {μ | ∀ i, 0 < μ i} φ →
      ∀ D : X → ℝ, (∀ x, D x = ∏ i, relEigenvalueFunction E ω ω.val φ x i) →
        formPowIntegral ω (fun x ↦ D x * |Real.log (D x) / finrank ℂ E| ^ p) ≤ K →
        c ≤ formPowIntegral ω D := Submission.FullyNonlinearLInfinity.corollary_1 ω hω p hp K hK

end FullyNonlinearLInfinity
