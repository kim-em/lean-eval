import Mathlib
import EvalTools.Markers

/-!
# Suk's Upper Bound for the Erdős–Szekeres Convex Polygon Problem

Andrew Suk (2017) nearly settled the 1935 Erdős–Szekeres "Happy Ending" problem:
for all sufficiently large `n`, every finite set `P ⊂ ℝ²` in general position
(no three distinct points collinear) with at least `2 ^ (n + 6 * n ^ (2/3) * log₂ n)`
points contains `n` points in convex position (no point lies in the convex hull
of the remaining points).

This improved the 82-year-old `4 ^ (n - o(n))` upper bound of Erdős and Szekeres (1935)
to `2 ^ (n + o(n))`, matching their `2 ^ (n - 2) + 1` lower bound (1960) up to the
sublinear error term in the exponent.

Reference: A. Suk, *On the Erdős–Szekeres convex polygon problem*, J. Amer. Math. Soc.
30 (2017), no. 4, 1047–1053 (doi:10.1090/jams/869, arXiv:1604.08657), Theorem 1.1.
-/

set_option autoImplicit false

namespace LeanEval.ConvexGeometry.ErdosSzekeresConvexPolygon

/-- A finite set of points in `ℝ²` is in general position if no three distinct
points are collinear. -/
def InGeneralPosition (P : Finset (EuclideanSpace ℝ (Fin 2))) : Prop :=
  ∀ p ∈ P, ∀ q ∈ P, ∀ r ∈ P, p ≠ q → p ≠ r → q ≠ r →
    ¬ Collinear ℝ ({p, q, r} : Set (EuclideanSpace ℝ (Fin 2)))

/-- A finite set of points in `ℝ²` is in convex position if no point belongs to
the convex hull of the remaining points. -/
def InConvexPosition (Q : Finset (EuclideanSpace ℝ (Fin 2))) : Prop :=
  ∀ q ∈ Q, q ∉ convexHull ℝ ((Q : Set (EuclideanSpace ℝ (Fin 2))) \ {q})

/-- **Suk's theorem on the Erdős–Szekeres convex polygon problem** (Theorem 1.1):
there exists `N₀ : ℕ` such that for all `n ≥ N₀`, every finite set `P` of points in `ℝ²`
in general position of cardinality at least `2 ^ (n + 6 * n ^ (2 / 3) * log₂ n)`
contains a subset `Q ⊆ P` of cardinality `n` in convex position. -/
@[eval_problem]
theorem suk_erdos_szekeres_convex_polygon :
    ∃ N₀ : ℕ, ∀ n : ℕ, N₀ ≤ n →
      ∀ P : Finset (EuclideanSpace ℝ (Fin 2)),
        InGeneralPosition P →
        (2 : ℝ) ^ ((n : ℝ) + 6 * (n : ℝ) ^ ((2 : ℝ) / 3) * (Real.log (n : ℝ) / Real.log 2)) ≤
          (P.card : ℝ) →
        ∃ Q ⊆ P, Q.card = n ∧ InConvexPosition Q := by
  sorry

end LeanEval.ConvexGeometry.ErdosSzekeresConvexPolygon
