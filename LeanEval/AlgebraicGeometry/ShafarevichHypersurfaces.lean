import Mathlib.NumberTheory.NumberField.Basic
import Mathlib.RingTheory.DedekindDomain.SInteger
import TauCeti.AlgebraicGeometry.AbelianScheme.Basic
import TauCeti.AlgebraicGeometry.AbelianVariety.NeronSeveri
import TauCeti.AlgebraicGeometry.EffectiveCartierDivisor.Invertible
import TauCeti.AlgebraicGeometry.GoodReduction.Subscheme
import TauCeti.CategoryTheory.Monoidal.Grp.Translation
import EvalTools.Markers

/-!
# The Shafarevich conjecture for hypersurfaces in abelian varieties

We formalise the main theorem of B. Lawrence and W. Sawin, *The Shafarevich conjecture for
hypersurfaces in abelian varieties*, Ann. of Math. 202 (3) (2025), 857–1000,
https://doi.org/10.4007/annals.2025.202.3.1 (arXiv:2004.09046), Theorem 1.1 (Theorem 9.4).

Let `K` be a number field, `S` a finite set of primes of `𝓞 K`, and `A` an abelian variety over
`K` with good reduction at all primes outside `S`.

**Theorem 1.1.** Suppose `dim A ≥ 4`. Fix an ample class `φ` in the Néron–Severi group of `A`.
There are, up to translation, only finitely many smooth hypersurfaces `H ⊆ A` representing `φ`,
with good reduction outside `S`.

## Conventions

* `𝓞 K[1/S]` is Mathlib's ring of `S`-integers `S.integer K`. The good reduction of `A` outside
  `S` is given by its model: an abelian scheme `𝒜` over `Spec 𝓞 K[1/S]` with an isomorphism `e` of
  its generic fibre with `A` over `Spec K`. Such a model is unique.
* A hypersurface `H ⊆ A` is an effective Cartier divisor, given by its ideal sheaf
  (`AlgebraicGeometry.Scheme.IdealSheafData.IsEffectiveCartier`). It is smooth if `H → Spec K` is.
* `H` has good reduction outside `S` if its closure in `𝒜` is smooth over `Spec 𝓞 K[1/S]`
  (`AlgebraicGeometry.Scheme.IdealSheafData.HasGoodReduction`).
* The Néron–Severi group is `Pic(A) / Pic⁰(A)` over `K`
  (`TauCeti.AlgebraicGeometry.AbelianVariety.NeronSeveri`). The ample class `φ` is the class of an
  ample `L ∈ Pic(A)`, and `H` represents `φ` if the class of `𝒪(H)`, the inverse of the ideal
  sheaf of `H`, is `φ`.
* Translations are by points of `A(K)`.
-/

open CategoryTheory Limits MonoidalCategory AlgebraicGeometry IsDedekindDomain
open TauCeti.AlgebraicGeometry
open scoped NumberField

namespace LawrenceSawin

/-- The class in the Néron–Severi group of `A` of the line bundle `𝒪(H)` of a hypersurface
`H ⊆ A`, the inverse of its ideal sheaf. -/
noncomputable def hypersurfaceClass {K : Type} [Field K] {A : AbelianVariety K}
    {H : A.toScheme.IdealSheafData} (hH : H.IsEffectiveCartier) : A.NeronSeveri :=
  TauCeti.GroupScheme.MumfordQuotient.mk (LineBundleClass.mk hH.toInvertibleSheaf)⁻¹

/-- **Lawrence–Sawin, Theorem 1.1.** Let `S` be a finite set of primes of a number field `K`, `A`
an abelian variety of dimension at least `4` over `K` with a model `𝒜` over the `S`-integers that
is an abelian scheme, and `L` an ample class in `Pic(A)`. There is a finite set `T` of closed
subschemes of `A` such that every smooth hypersurface `H ⊆ A` with the Néron–Severi class of `L`
and with good reduction outside `S` is a translate of a member of `T` by a point of `A(K)`. -/
@[eval_problem]
theorem finite_hypersurfaces {K : Type} [Field K] [NumberField K]
    (S : Set (HeightOneSpectrum (𝓞 K))) (hS : S.Finite)
    (A : AbelianVariety K) (hA : 4 ≤ A.dim)
    (𝒜 : AbelianScheme (Spec (.of (S.integer K))))
    (e : (Over.pullback (Spec.map (CommRingCat.ofHom (algebraMap (S.integer K) K)))).obj
      𝒜.toOver ≅ A.toOver)
    (L : LineBundleClass A.toScheme) (hL : L.IsAmple) :
    ∃ T : Set A.toScheme.IdealSheafData, T.Finite ∧
      ∀ (H : A.toScheme.IdealSheafData) (hH : H.IsEffectiveCartier),
        Smooth (H.subschemeι ≫ A.toOver.hom) →
        hypersurfaceClass hH = TauCeti.GroupScheme.MumfordQuotient.mk L →
        H.HasGoodReduction 𝒜.toOver.hom (e.inv.left ≫ pullback.fst _ _) →
        ∃ H₀ ∈ T, ∃ x : 𝟙_ (Over (Spec (.of K))) ⟶ A.toOver,
          H = H₀.comap (TauCeti.leftTranslation x).hom.left := by
  sorry

end LawrenceSawin
