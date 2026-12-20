import TauCeti.Geometry.Symplectic.Manifold.AlmostComplex.Topology
import TauCeti.Geometry.Symplectic.Manifold.AlmostComplex.Pullback
import TauCeti.Geometry.Manifold.Complex.AlmostComplexStructure
import TauCeti.Geometry.Symplectic.Manifold.CauchyRiemann.Operator
import TauCeti.Geometry.Symplectic.JHolomorphic.GeneralizedTangent
import TauCeti.Geometry.Manifold.VectorBundle.CauchyRiemann.ZeroOne.Sections
import TauCeti.Geometry.Manifold.Complex.FundamentalClass
import TauCeti.Topology.VectorBundle.Orientation.Complex.FirstChernClass
import TauCeti.AlgebraicTopology.Cohomology.FundamentalClass
import TauCeti.Analysis.Complex.RiemannSurface.Degree
import TauCeti.Analysis.Complex.RiemannSurface.LocalMultiplicity
import TauCeti.AlgebraicTopology.Singular.SurfaceGenus
import TauCeti.Geometry.Manifold.ContMDiffMap.Chart.Topology
import EvalTools.Markers

/-!
# Main statements from "Transversality and super-rigidity for multiply covered holomorphic curves"

We formalise Theorems A, B and C of C. Wendl, *Transversality and super-rigidity for
multiply covered holomorphic curves*, Ann. of Math. 198 (1) (2023) 93–230,
https://doi.org/10.4007/annals.2023.198.1.2 (arXiv:1609.09867).

Let `(M, ω)` be a symplectic manifold of dimension `2n ≥ 4`, `J_fix` an `ω`-compatible almost
complex structure and `𝒰 ⊆ M` open with compact closure. `J(M, ω; 𝒰, J_fix)` is the space of
smooth `ω`-compatible almost complex structures agreeing with `J_fix` outside `𝒰`, with the
`C^∞` topology. Then for `J` in a comeagre subset:

* (Theorem A) if `dim M ≥ 6`, every simple `J`-holomorphic curve of index `0` meeting `𝒰` is
  super-rigid; the same holds for `dim M = 4` and curves of genus `0` or `1`;
* (Theorem B) every unbranched cover of a simple `J`-holomorphic curve meeting `𝒰` is Fredholm
  regular;
* (Theorem C) a branched cover `u ∘ φ` of a simple curve meeting `𝒰` with
  `ind(u) ≥ (n - 1) r`, where `r` is the number of critical values of `φ`, is a `C^∞` limit of
  Fredholm regular covers `u_ε ∘ φ_ε` (with the complex structures on both domains perturbed).

## Conventions and the Tau Ceti objects used

* A closed Riemann surface is a compact connected Hausdorff complex manifold `S` modelled on `ℂ`;
  its almost complex structure is `j = SmoothAlmostComplexStructure.ofComplexManifold ℂ S` on the
  underlying real surface, modelled on `𝓘(ℝ, ℂ)`. `M` is modelled on `𝓘(ℝ, E)`.
* `n = dim_ℂ G`, where `G` is a complex model fibre with `dim_ℝ E = 2 dim_ℂ G`. It is a parameter
  of the statements; one exists because `M` is symplectic.
* A `J`-holomorphic curve is a smooth map `u : S → M` (a `ContMDiffMap`) with `du ∘ j = J ∘ du`
  (`TauCeti.IsPseudoholomorphic`).
* `u^*(TM, J)` is Tau Ceti's complex vector bundle
  `(J.pullbackComplexStructure u).Fiber`, with model fibre `G`.
* The linearized Cauchy–Riemann operator `D_u` is Tau Ceti's
  `TauCeti.linearizedCauchyRiemannOperator u J`, acting on sections of `u^*(TM, J)`. At a
  `J`-curve it is a smooth real Cauchy–Riemann operator
  (`TauCeti.isRealCauchyRiemannOperator_linearizedCauchyRiemannOperator`,
  `TauCeti.contMDiffCovariantDerivativeOn_linearizedCauchyRiemannOperator`). Its normalization is
  `½ J` times the linearization of the defect `du ∘ j - J(u) ∘ du`, which is exactly half of
  Wendl's `D_u η = ∇η + J ∇η ∘ j + (∇_η J) du ∘ j`. A positive constant factor changes neither
  the kernel nor the range, nor whether a form is valued in a given subbundle.
* Smooth sections of `u^*(TM, J)` are Mathlib's `ContMDiffSection`s; smooth `(0,1)`-forms with
  values in it are Tau Ceti's `TauCeti.smoothZeroOneSections`.
* The generalized tangent bundle `T_u ⊆ u^*TM` (Wendl, *Automatic transversality and orbifolds
  of punctured holomorphic curves in dimension four*, §3.3) is Tau Ceti's
  `TauCeti.generalizedTangentSpace`: the image of `du` at regular points and the line of the
  leading term of `du` at critical points.
* Tau Ceti constructs the normal operator `D^N` only for embedded curves
  (`TauCeti.SmoothEmbedding.normalCauchyRiemannOperator`), and the covers `u ∘ φ` in the theorems
  are in general not embedded. So the statements express `D^N_w = π_N ∘ D_w` on `N_w = w^*TM / T_w` through
  `D_w` and `T_w`. Tau Ceti proves that `D_w` maps sections of `T_w` to `T_w`-valued forms
  (`TauCeti.normalizedManifoldCauchyRiemannLinearization_apply_mem_generalizedTangentSpace`), so
  `D^N_w (π ξ) = π (D_w ξ)` is well defined, and every smooth section of `N_w`, or `N_w`-valued
  `(0,1)`-form, lifts to `w^*TM`. Hence `ker D^N_w = 0` says that `D_w ξ` valued in `T_w` forces
  `ξ` valued in `T_w`, and `D^N_w` is onto when every smooth `(0,1)`-form is `D_w ξ` modulo a
  `T_w`-valued form. Kernels and cokernels are taken on smooth sections; by elliptic regularity
  they are those of every `W^{k,p}` realization.
* The index is Wendl's `ind(u) = (n - 3) χ(S) + 2 c₁(u)`, where `c₁(u)` is Tau Ceti's first Chern
  class `TauCeti.firstChernClass` of `u^*(TM, J)` evaluated on the fundamental class of `S` in the
  complex orientation (`TauCeti.complexHomologicalOrientation`), and `χ(S) = 2 - 2g`.
* Fredholm regularity is surjectivity of `D^N`, by Wendl's Proposition 2.2 (from
  *Automatic transversality and orbifolds of punctured holomorphic curves in dimension four*,
  Corollary 3.13).
-/

open Bundle Set Filter Topology Function
open scoped Manifold TauCeti.ComplexManifold

/- The scope `ContDiff` would provide `∞`, but also makes `ω` a token. -/
local notation "∞" => ((⊤ : ℕ∞) : WithTop ℕ∞)

noncomputable section

namespace SuperRigidity

open TauCeti

/-! ### The `C^∞` topology on smooth almost complex structures -/

section Topology

variable {E H : Type} [NormedAddCommGroup E] [NormedSpace ℝ E] [TopologicalSpace H]
  {I : ModelWithCorners ℝ E H} {M : Type} [TopologicalSpace M] [ChartedSpace H M]
  [IsManifold I ∞ M]

variable (I M) in
/-- The `C^∞` topology on smooth almost complex structures, in the standard trivializations of
`End(TM)` (`TauCeti.SmoothAlmostComplexStructure.frameTopology`; for a finite-dimensional model it
does not depend on the covering frames, `frameTopology_eq_of_covers`). -/
@[instance_reducible]
def cInftyTopology : TopologicalSpace (SmoothAlmostComplexStructure I M) :=
  SmoothAlmostComplexStructure.frameTopology (ι := M)
    (fun x ↦ trivializationAt (E →L[ℝ] E)
      (fun x : M ↦ TangentSpace I x →L[ℝ] TangentSpace I x) x)
    (fun x ↦ ⟨_, (trivializationAt (E →L[ℝ] E)
      (fun x : M ↦ TangentSpace I x →L[ℝ] TangentSpace I x) x).open_baseSet⟩)
    (fun _ ↦ subset_rfl)

end Topology

variable {E : Type} [NormedAddCommGroup E] [NormedSpace ℝ E] [FiniteDimensional ℝ E]
  {M : Type} [TopologicalSpace M] [ChartedSpace E M] [IsManifold 𝓘(ℝ, E) ∞ M]

/-- The space `J(M, ω; 𝒰, J_fix)` of smooth `ω`-compatible almost complex structures on `M` that
agree with `J_fix` outside `𝒰`. -/
def CompatibleRel (ω : SmoothTwoForm 𝓘(ℝ, E) M) (Jfix : SmoothAlmostComplexStructure 𝓘(ℝ, E) M)
    (𝒰 : Set M) : Type :=
  {J : SmoothAlmostComplexStructure 𝓘(ℝ, E) M //
    ω.Compatible J ∧ ∀ x ∉ 𝒰, J.toEndomorphism x = Jfix.toEndomorphism x}

/-- `J(M, ω; 𝒰, J_fix)` carries the subspace topology of the `C^∞` topology. -/
instance instTopologicalSpaceCompatibleRel (ω : SmoothTwoForm 𝓘(ℝ, E) M)
    (Jfix : SmoothAlmostComplexStructure 𝓘(ℝ, E) M) (𝒰 : Set M) :
    TopologicalSpace (CompatibleRel ω Jfix 𝒰) :=
  @instTopologicalSpaceSubtype _ _ (cInftyTopology 𝓘(ℝ, E) M)

/-! ### Curves, the linearized operator and the index -/

section Curves

variable {S : Type} [TopologicalSpace S] [ChartedSpace ℂ S] [IsManifold 𝓘(ℂ) ∞ S]

variable (S) in
/-- The almost complex structure `j` of a Riemann surface. -/
abbrev jS : SmoothAlmostComplexStructure 𝓘(ℝ, ℂ) S :=
  SmoothAlmostComplexStructure.ofComplexManifold ℂ S

/-- A `J`-holomorphic curve: a smooth map `u : S → M` with `du ∘ j = J ∘ du`. -/
def IsJCurve (J : SmoothAlmostComplexStructure 𝓘(ℝ, E) M) (u : C^∞⟮𝓘(ℝ, ℂ), S; 𝓘(ℝ, E), M⟯) :
    Prop :=
  IsPseudoholomorphic (jS S) J u

/-- A curve is simple if it is nonconstant and is not of the form `v ∘ φ` for a `J`-holomorphic
curve `v` and a holomorphic map `φ` of degree at least two between closed Riemann surfaces. -/
def IsSimple (J : SmoothAlmostComplexStructure 𝓘(ℝ, E) M) (u : C^∞⟮𝓘(ℝ, ℂ), S; 𝓘(ℝ, E), M⟯) :
    Prop :=
  (∃ z z', u z ≠ u z') ∧
    ∀ (S' : Type) [TopologicalSpace S'] [ChartedSpace ℂ S'] [IsManifold 𝓘(ℂ) ∞ S']
      [CompactSpace S'] [ConnectedSpace S'] [T2Space S'] (v : C^∞⟮𝓘(ℝ, ℂ), S'; 𝓘(ℝ, E), M⟯)
      (φ : S → S'),
      IsJCurve J v → MDifferentiable 𝓘(ℂ) 𝓘(ℂ) φ → ⇑u = v ∘ φ → RiemannSurface.degree φ ≤ 1

variable (G : Type) [NormedAddCommGroup G] [NormedSpace ℂ G] [FiniteDimensional ℂ G]
  [Fact (Module.finrank ℝ E = 2 * Module.finrank ℂ G)]

/-- `u^*(TM, J)` as a real vector bundle, by restriction of scalars, as in
`TauCeti.smoothZeroOneSections`. -/
local instance (J : SmoothAlmostComplexStructure 𝓘(ℝ, E) M)
    (u : C^∞⟮𝓘(ℝ, ℂ), S; 𝓘(ℝ, E), M⟯) :
    VectorBundle ℝ G (J.pullbackComplexStructure u).Fiber :=
  VectorBundle.restrictScalars ℝ ℂ G (J.pullbackComplexStructure u).Fiber

/-- A smooth section `ξ` of `w^*(TM, J)` is a section of the generalized tangent bundle `T_w`. -/
def IsTangentSection (J : SmoothAlmostComplexStructure 𝓘(ℝ, E) M)
    (w : C^∞⟮𝓘(ℝ, ℂ), S; 𝓘(ℝ, E), M⟯) (ξ : (z : S) → (J.pullbackComplexStructure w).Fiber z) :
    Prop :=
  ∀ z, (J.pullbackComplexStructure w).fiberEquiv z (ξ z) ∈
    generalizedTangentSpace 𝓘(ℝ, E) (⇑w) z

/-- A `w^*(TM, J)`-valued one-form `ζ` takes values in the generalized tangent bundle `T_w`. -/
def IsTangentForm (J : SmoothAlmostComplexStructure 𝓘(ℝ, E) M)
    (w : C^∞⟮𝓘(ℝ, ℂ), S; 𝓘(ℝ, E), M⟯)
    (ζ : (z : S) → TangentSpace 𝓘(ℝ, ℂ) z →L[ℝ] (J.pullbackComplexStructure w).Fiber z) : Prop :=
  ∀ z v, (J.pullbackComplexStructure w).fiberEquiv z (ζ z v) ∈
    generalizedTangentSpace 𝓘(ℝ, E) (⇑w) z

variable [CompactSpace S] [T2Space S]

variable (S) in
/-- The Euler characteristic `χ(S) = 2 - 2g` of a closed Riemann surface. -/
def eulerChar : ℤ := 2 - 2 * (surfaceGenus S : ℤ)

/-- The first Chern number `c₁(u) = ⟨c₁(u^*(TM, J)), [S]⟩` of a curve: Tau Ceti's first Chern class
of the complex vector bundle `u^*(TM, J)`, evaluated on the fundamental class of `S` in its complex
orientation. -/
def chernNumber (J : SmoothAlmostComplexStructure 𝓘(ℝ, E) M)
    (u : C^∞⟮𝓘(ℝ, ℂ), S; 𝓘(ℝ, E), M⟯) : ℤ :=
  ((complexHomologicalOrientation S).evalFundamentalClass Complex.finrank_real_complex
    (ModuleCat.of ℤ (ULift.{0} ℤ)) (ContinuousMap.id S)
    (firstChernClass G (J.pullbackComplexStructure u).Fiber)).down

/-- The index `ind(u) = (n - 3) χ(S) + 2 c₁(u)` of a closed `J`-holomorphic curve in a manifold of
dimension `2n` (Wendl, §1.1), the virtual dimension of the moduli space of unparametrized curves. -/
def index (J : SmoothAlmostComplexStructure 𝓘(ℝ, E) M) (u : C^∞⟮𝓘(ℝ, ℂ), S; 𝓘(ℝ, E), M⟯) : ℤ :=
  ((Module.finrank ℂ G : ℤ) - 3) * eulerChar S + 2 * chernNumber G J u

/-- A closed, connected, simple `J`-holomorphic curve `u` is super-rigid (Wendl, Definition 2.3)
if `ind(u) = 0`, `u` is an immersion, and for every holomorphic map `φ : S' → S` of positive
degree from a closed connected Riemann surface, the normal operator `D^N_{u ∘ φ}` is injective:
a smooth section `ξ` of `(u ∘ φ)^*(TM, J)` with `D_{u ∘ φ} ξ` valued in `T_{u ∘ φ}` is itself a
section of `T_{u ∘ φ}`. -/
structure IsSuperRigid (J : SmoothAlmostComplexStructure 𝓘(ℝ, E) M)
    (u : C^∞⟮𝓘(ℝ, ℂ), S; 𝓘(ℝ, E), M⟯) : Prop where
  index_eq_zero : index G J u = 0
  injective_mfderiv : ∀ z, Injective (mfderiv 𝓘(ℝ, ℂ) 𝓘(ℝ, E) u z)
  normal_injective :
    ∀ (S' : Type) [TopologicalSpace S'] [ChartedSpace ℂ S'] [IsManifold 𝓘(ℂ) ∞ S']
      [CompactSpace S'] [ConnectedSpace S'] [T2Space S'] (φ : C^∞⟮𝓘(ℝ, ℂ), S'; 𝓘(ℝ, ℂ), S⟯),
      MDifferentiable 𝓘(ℂ) 𝓘(ℂ) φ → 0 < RiemannSurface.degree φ →
      ∀ ξ : Cₛ^∞⟮𝓘(ℝ, ℂ); G, (J.pullbackComplexStructure (u.comp φ)).Fiber⟯,
        IsTangentForm J (u.comp φ) (linearizedCauchyRiemannOperator (u.comp φ) J ξ) →
        IsTangentSection J (u.comp φ) ξ

/-- A closed `J`-holomorphic curve `w` is Fredholm regular, in the form of Wendl's
Proposition 2.2: `D^N_w` is surjective. Every smooth `(0,1)`-form `ζ` with values in
`w^*(TM, J)` is `D_w ξ` for a smooth section `ξ`, modulo a form valued in `T_w`. -/
def IsFredholmRegular (J : SmoothAlmostComplexStructure 𝓘(ℝ, E) M)
    (w : C^∞⟮𝓘(ℝ, ℂ), S; 𝓘(ℝ, E), M⟯) : Prop :=
  ∀ ζ ∈ smoothZeroOneSections G (J.pullbackComplexStructure w).Fiber,
    ∃ ξ : Cₛ^∞⟮𝓘(ℝ, ℂ); G, (J.pullbackComplexStructure w).Fiber⟯,
      IsTangentForm J w (linearizedCauchyRiemannOperator w J ξ - ⇑ζ)

end Curves

/-! ### The main theorems -/

variable [T2Space M] [SecondCountableTopology M]
  (G : Type) [NormedAddCommGroup G] [NormedSpace ℂ G] [FiniteDimensional ℂ G]
  [Fact (Module.finrank ℝ E = 2 * Module.finrank ℂ G)]

/-- **Theorem A (super-rigidity), dimension at least six.** For generic
`J ∈ J(M, ω; 𝒰, J_fix)`, every simple `J`-holomorphic curve of index `0` that meets `𝒰` is
super-rigid. Here `n = dim_ℂ G ≥ 3`. -/
@[eval_problem]
theorem super_rigidity (ω : SmoothTwoForm 𝓘(ℝ, E) M) (hω : ω.IsSymplectic)
    (Jfix : SmoothAlmostComplexStructure 𝓘(ℝ, E) M) (hJfix : ω.Compatible Jfix)
    (𝒰 : Set M) (h𝒰 : IsOpen 𝒰) (h𝒰c : IsCompact (closure 𝒰))
    (hdim : 3 ≤ Module.finrank ℂ G) :
    ∀ᶠ J in residual (CompatibleRel ω Jfix 𝒰),
      ∀ (S : Type) [TopologicalSpace S] [ChartedSpace ℂ S] [IsManifold 𝓘(ℂ) ∞ S]
        [CompactSpace S] [ConnectedSpace S] [T2Space S] (u : C^∞⟮𝓘(ℝ, ℂ), S; 𝓘(ℝ, E), M⟯),
        IsJCurve J.1 u → IsSimple J.1 u → index G J.1 u = 0 → (∃ z, u z ∈ 𝒰) →
          IsSuperRigid G J.1 u := by
  sorry

/-- **Theorem A (super-rigidity), dimension four.** For generic `J ∈ J(M, ω; 𝒰, J_fix)`,
every simple `J`-holomorphic curve of index `0` and genus `0` or `1` that meets `𝒰` is
super-rigid. Here `n = dim_ℂ G = 2`. -/
@[eval_problem]
theorem super_rigidity_four (ω : SmoothTwoForm 𝓘(ℝ, E) M) (hω : ω.IsSymplectic)
    (Jfix : SmoothAlmostComplexStructure 𝓘(ℝ, E) M) (hJfix : ω.Compatible Jfix)
    (𝒰 : Set M) (h𝒰 : IsOpen 𝒰) (h𝒰c : IsCompact (closure 𝒰))
    (hdim : Module.finrank ℂ G = 2) :
    ∀ᶠ J in residual (CompatibleRel ω Jfix 𝒰),
      ∀ (S : Type) [TopologicalSpace S] [ChartedSpace ℂ S] [IsManifold 𝓘(ℂ) ∞ S]
        [CompactSpace S] [ConnectedSpace S] [T2Space S] (u : C^∞⟮𝓘(ℝ, ℂ), S; 𝓘(ℝ, E), M⟯),
        surfaceGenus S ≤ 1 →
        IsJCurve J.1 u → IsSimple J.1 u → index G J.1 u = 0 → (∃ z, u z ∈ 𝒰) →
          IsSuperRigid G J.1 u := by
  sorry

/-- **Theorem B (transversality, unbranched).** For generic `J ∈ J(M, ω; 𝒰, J_fix)`, every
unbranched holomorphic cover `u ∘ φ` of a simple `J`-holomorphic curve `u` that meets `𝒰` is
Fredholm regular. An unbranched cover is a holomorphic map with local multiplicity one
everywhere. Here `n = dim_ℂ G ≥ 2`. -/
@[eval_problem]
theorem transversality_unbranched (ω : SmoothTwoForm 𝓘(ℝ, E) M) (hω : ω.IsSymplectic)
    (Jfix : SmoothAlmostComplexStructure 𝓘(ℝ, E) M) (hJfix : ω.Compatible Jfix)
    (𝒰 : Set M) (h𝒰 : IsOpen 𝒰) (h𝒰c : IsCompact (closure 𝒰))
    (hdim : 2 ≤ Module.finrank ℂ G) :
    ∀ᶠ J in residual (CompatibleRel ω Jfix 𝒰),
      ∀ (S : Type) [TopologicalSpace S] [ChartedSpace ℂ S] [IsManifold 𝓘(ℂ) ∞ S]
        [CompactSpace S] [ConnectedSpace S] [T2Space S] (u : C^∞⟮𝓘(ℝ, ℂ), S; 𝓘(ℝ, E), M⟯),
        IsJCurve J.1 u → IsSimple J.1 u → (∃ z, u z ∈ 𝒰) →
        ∀ (S' : Type) [TopologicalSpace S'] [ChartedSpace ℂ S'] [IsManifold 𝓘(ℂ) ∞ S']
          [CompactSpace S'] [ConnectedSpace S'] [T2Space S']
          (φ : C^∞⟮𝓘(ℝ, ℂ), S'; 𝓘(ℝ, ℂ), S⟯),
          MDifferentiable 𝓘(ℂ) 𝓘(ℂ) φ → (∀ z, RiemannSurface.localMultiplicity φ z = 1) →
            IsFredholmRegular G J.1 (u.comp φ) := by
  sorry

/-- **Theorem C (transversality, branched).** For generic `J ∈ J(M, ω; 𝒰, J_fix)`: let `u` be a
simple `J`-holomorphic curve meeting `𝒰` with `ind(u) ≥ (n - 1) r` (here `n = dim_ℂ G ≥ 2`), and
`φ : S' → S` a holomorphic branched cover with `r` distinct critical values. Then there are
`J`-holomorphic `u_ε : (S, j_ε) → M` and holomorphic `φ_ε : (S', j'_ε) → (S, j_ε)` with
`j_ε, j'_ε, u_ε, φ_ε` arbitrarily `C^∞`-close to `j, j', u, φ`, such that `u_ε ∘ φ_ε` is Fredholm
regular.

A complex structure `j_ε` on the smooth surface underlying `S` is a Riemann surface `S_ε` with a
diffeomorphism `h : S ≃ S_ε`; then `j_ε = h^* j_{S_ε}`, and `u_ε`, `φ_ε` are read on `S` and `S'`
through `h` and `h'`. -/
@[eval_problem]
theorem transversality_branched (ω : SmoothTwoForm 𝓘(ℝ, E) M) (hω : ω.IsSymplectic)
    (Jfix : SmoothAlmostComplexStructure 𝓘(ℝ, E) M) (hJfix : ω.Compatible Jfix)
    (𝒰 : Set M) (h𝒰 : IsOpen 𝒰) (h𝒰c : IsCompact (closure 𝒰))
    (hdim : 2 ≤ Module.finrank ℂ G) :
    ∀ᶠ J in residual (CompatibleRel ω Jfix 𝒰),
      ∀ (S : Type) [TopologicalSpace S] [ChartedSpace ℂ S] [IsManifold 𝓘(ℂ) ∞ S]
        [CompactSpace S] [ConnectedSpace S] [T2Space S]
        (u : C^∞⟮𝓘(ℝ, ℂ), S; 𝓘(ℝ, E), M⟯),
        IsJCurve J.1 u → IsSimple J.1 u → (∃ z, u z ∈ 𝒰) →
        ∀ r : ℕ, ((Module.finrank ℂ G : ℤ) - 1) * r ≤ index G J.1 u →
        ∀ (S' : Type) [TopologicalSpace S'] [ChartedSpace ℂ S'] [IsManifold 𝓘(ℂ) ∞ S']
          [CompactSpace S'] [ConnectedSpace S'] [T2Space S']
          (φ : C^∞⟮𝓘(ℝ, ℂ), S'; 𝓘(ℝ, ℂ), S⟯),
          MDifferentiable 𝓘(ℂ) 𝓘(ℂ) φ → (∃ z z', φ z ≠ φ z') →
          (φ '' {z | 2 ≤ RiemannSurface.localMultiplicity φ z}).ncard = r →
          ∀ Wj ∈ @nhds _ (cInftyTopology 𝓘(ℝ, ℂ) S) (jS S),
          ∀ Wj' ∈ @nhds _ (cInftyTopology 𝓘(ℝ, ℂ) S') (jS S'),
          ∀ Wu ∈ @nhds _ ContMDiffMap.manifoldWeakWhitneyTopology u,
          ∀ Wφ ∈ @nhds _ ContMDiffMap.manifoldWeakWhitneyTopology φ,
          ∃ (Sε : Type) (_ : TopologicalSpace Sε) (_ : ChartedSpace ℂ Sε)
            (_ : IsManifold 𝓘(ℂ) ∞ Sε)
            (S'ε : Type) (_ : TopologicalSpace S'ε) (_ : ChartedSpace ℂ S'ε)
            (_ : IsManifold 𝓘(ℂ) ∞ S'ε)
            (h : Diffeomorph 𝓘(ℝ, ℂ) 𝓘(ℝ, ℂ) S Sε ∞)
            (h' : Diffeomorph 𝓘(ℝ, ℂ) 𝓘(ℝ, ℂ) S' S'ε ∞)
            (uε : C^∞⟮𝓘(ℝ, ℂ), Sε; 𝓘(ℝ, E), M⟯)
            (φε : C^∞⟮𝓘(ℝ, ℂ), S'ε; 𝓘(ℝ, ℂ), Sε⟯),
            IsJCurve J.1 uε ∧ MDifferentiable 𝓘(ℂ) 𝓘(ℂ) φε ∧
            (jS Sε).pullback h ∈ Wj ∧ (jS S'ε).pullback h' ∈ Wj' ∧
            uε.comp h.toContMDiffMap ∈ Wu ∧
            (h.symm.toContMDiffMap.comp (φε.comp h'.toContMDiffMap)) ∈ Wφ ∧
            IsFredholmRegular G J.1 (uε.comp φε) := by
  sorry

end SuperRigidity
