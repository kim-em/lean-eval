import TauCeti.Analysis.ODE.DiracSystem.Scattering.NonlinearFourier.Basic
import Submission.Helpers

open MeasureTheory Filter Topology TauCeti

namespace Submission

theorem pointwise_convergence (f : ℝ → ℝ) (hf : MemLp f 2 (volume.restrict (Set.Ioi 0))) :
    ∀ᵐ x : ℝ, Tendsto (fun T : ℝ ↦ diracScatteringRho (fun t ↦ (f t : ℂ)) T x) atTop
      (𝓝 (diracNonlinearFourierBoundary (fun t ↦ (f t : ℂ)) x)) := by
  sorry

end Submission
