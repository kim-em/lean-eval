import TauCeti.Analysis.ODE.DiracSystem.Scattering.NonlinearFourier.Basic
import Submission

open MeasureTheory Filter Topology TauCeti

theorem pointwise_convergence (f : ℝ → ℝ) (hf : MemLp f 2 (volume.restrict (Set.Ioi 0))) :
    ∀ᵐ x : ℝ, Tendsto (fun T : ℝ ↦ diracScatteringRho (fun t ↦ (f t : ℂ)) T x) atTop
      (𝓝 (diracNonlinearFourierBoundary (fun t ↦ (f t : ℂ)) x)) := by
  exact Submission.pointwise_convergence f hf
