import TauCeti.AlgebraicGeometry.EllipticCurve.BirchSwinnertonDyer.Statement
import Submission

theorem gross_zagier_kolyvagin (E : WeierstrassCurve ℚ) [E.IsElliptic]
    {F : ℂ → ℂ} {U : Set ℂ}
    (hF : LSeries.IsContinuationOn ((↑) ∘ E.LFunction) F U) (h₁ : 1 ∈ U)
    (hord : analyticOrderAt F 1 ≤ 1) :
    analyticOrderAt F 1 = (Module.finrank ℤ E.toAffine.Point : ℕ∞) ∧ Finite E.sha := by
  exact Submission.gross_zagier_kolyvagin E hF h₁ hord
