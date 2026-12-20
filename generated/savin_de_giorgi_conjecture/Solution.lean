import ChallengeDeps
import Submission

open LeanEval.Analysis
open Filter
open scoped InnerProductSpace Laplacian Real Topology

theorem savin_de_giorgi_conjecture {n : ℕ} (hn₁ : 1 ≤ n) (hn₈ : n ≤ 8)
    {u : EuclideanSpace ℝ (Fin n) → ℝ} (hu_reg : ContDiff ℝ 2 u)
    (hu_bdd : ∀ x : EuclideanSpace ℝ (Fin n), |u x| ≤ 1)
    (hu_pde : ∀ x : EuclideanSpace ℝ (Fin n), -Δ u x = u x - u x ^ 3)
    {ν : EuclideanSpace ℝ (Fin n)} (hν : ‖ν‖ = 1)
    (hu_mono : ∀ x : EuclideanSpace ℝ (Fin n), 0 < fderiv ℝ u x ν)
    (hu_top : ∀ x : EuclideanSpace ℝ (Fin n), Tendsto (fun s : ℝ ↦ u (x + s • ν)) atTop (𝓝 1))
    (hu_bot : ∀ x : EuclideanSpace ℝ (Fin n), Tendsto (fun s : ℝ ↦ u (x + s • ν)) atBot (𝓝 (-1))) :
    ∃ (e : EuclideanSpace ℝ (Fin n)) (c : ℝ),
      ‖e‖ = 1 ∧ 0 < ⟪e, ν⟫_ℝ ∧
        ∀ x : EuclideanSpace ℝ (Fin n), u x = SavinDeGiorgi.allenCahnPlanarWave e c x := by
  exact Submission.savin_de_giorgi_conjecture hn₁ hn₈ hu_reg hu_bdd hu_pde hν hu_mono hu_top hu_bot
