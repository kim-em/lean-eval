import TauCeti.KnotTheory.SeifertSurface.Basic
import Submission

open Metric Set
open scoped ContDiff Manifold

theorem gordon_luecke_knot_complement (K₁ K₂ : TauCeti.SmoothCircleEmbedding (𝓡 3) (sphere (0 : EuclideanSpace ℝ (Fin 4)) 1))
    (e : ↥(range (K₁ : Circle → sphere (0 : EuclideanSpace ℝ (Fin 4)) 1))ᶜ ≃ₜ
      ↥(range (K₂ : Circle → sphere (0 : EuclideanSpace ℝ (Fin 4)) 1))ᶜ) :
    ∃ φ : sphere (0 : EuclideanSpace ℝ (Fin 4)) 1 ≃ₘ⟮𝓡 3, 𝓡 3⟯
        sphere (0 : EuclideanSpace ℝ (Fin 4)) 1,
      φ '' range (K₁ : Circle → sphere (0 : EuclideanSpace ℝ (Fin 4)) 1) =
        range (K₂ : Circle → sphere (0 : EuclideanSpace ℝ (Fin 4)) 1) := by
  exact Submission.gordon_luecke_knot_complement K₁ K₂ e
