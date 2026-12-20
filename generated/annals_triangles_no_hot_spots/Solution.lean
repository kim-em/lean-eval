import ChallengeDeps
import Submission

open JudgeMondal
open MeasureTheory Set TopologicalSpace
open scoped InnerProductSpace
open TauCeti

theorem triangle_no_hot_spots (t : Affine.Triangle ℝ (EuclideanSpace ℝ (Fin 2)))
    (u : W1p volume (openTriangle t) 2) (hu : u ≠ 0)
    (heig : ∀ v : W1p volume (openTriangle t) 2,
      ⟪W1p.gradient u, W1p.gradient v⟫_ℝ =
        PDE.mixedEigenvalue volume (openTriangle t) ∅ (fun _ ↦ 1) 0 0 1 *
          ⟪W1p.value u, W1p.value v⟫_ℝ)
    (f : EuclideanSpace ℝ (Fin 2) → ℝ) (hf : ContinuousOn f (closedTriangle t))
    (hfu : (W1p.value u : EuclideanSpace ℝ (Fin 2) → ℝ) =ᵐ[volume.restrict (openTriangle t)] f)
    (x : EuclideanSpace ℝ (Fin 2)) (hx : x ∈ closedTriangle t)
    (hext : IsMaxOn f (closedTriangle t) x ∨ IsMinOn f (closedTriangle t) x) :
    x ∈ frontier (closedTriangle t) := by
  exact Submission.triangle_no_hot_spots t u hu heig f hf hfu x hx hext
