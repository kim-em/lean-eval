import ChallengeDeps
import Submission

open LeanEval.Combinatorics.DiamondSaturation

theorem ivan_jaffe_diamond_saturation (n : ℕ) : satDiam n = n + 1 := by
  exact Submission.ivan_jaffe_diamond_saturation n
