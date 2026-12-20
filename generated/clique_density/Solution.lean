import Mathlib
import Submission

set_option autoImplicit false

theorem clique_density (n r s : ℕ) (hr : 3 ≤ r) (hs : 1 ≤ s) (α : ℝ)
    (hα0 : 0 ≤ α) (hα1 : α ≤ 1 / (s : ℝ))
    (G : SimpleGraph (Fin n)) [DecidableRel G.Adj]
    (hE : (s : ℝ) / (2 * ((s : ℝ) + 1)) * (1 - α ^ 2) * (n : ℝ) ^ 2 ≤ (G.edgeFinset.card : ℝ)) :
    (1 / ((s : ℝ) + 1) ^ r) * (Nat.choose (s + 1) r : ℝ) *
      (1 + α) ^ (r - 1) * (1 - ((r : ℝ) - 1) * α) * (n : ℝ) ^ r ≤
        ((G.cliqueFinset r).card : ℝ) := by
  exact Submission.clique_density n r s hr hs α hα0 hα1 G hE
