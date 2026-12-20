import TauCeti.Analysis.ODE.DiracSystem.Scattering.NonlinearFourier.Basic
import EvalTools.Markers

/-!
# Pointwise convergence of the non-linear Fourier transform

We formalise the main theorem of A. Poltoratski, *Pointwise convergence of the non-linear
Fourier transform*, Ann. of Math. 199 (2) (2024), 741–793,
https://doi.org/10.4007/annals.2024.199.2.4 (arXiv:2103.13349), Theorem 1.

**Theorem 1.** For every real `f ∈ L²(ℝ₊)`, `f⌃_T(x) → f⌃(x)` as `T → ∞` for almost every
`x ∈ ℝ`, where `f_T` is the restriction of `f` to `(0, T)`.

## Conventions

* The scattering matrix `G(t, z) = [[a#, b#], [b, a]]` of the potential `f` solves
  `G_t = [[0, e^{-2izt} f(t)], [e^{2izt} f(t), 0]] G` with `G(0, z) = 1`, as in §5 of the paper
  (equation (5.3) in arXiv v14). This is Tau Ceti's `TauCeti.diracScatteringMatrix`, with
  `a = TauCeti.diracScatteringA` and `b = TauCeti.diracScatteringB`.
* For `T ≥ 0`, the truncated transform is `f⌃_T(x) = b(T, x) / a(T, x)`
  (`TauCeti.diracScatteringRho f T x`). Since `a(T, ·)` and `b(T, ·)` depend only on `f` on
  `[0, T]`, this is the transform of the truncation `f_T`. Negative `T` play no role, since the
  limit is taken along `atTop`.
* The transform `f⌃` on `ℝ` is the nontangential boundary function of the holomorphic function
  `b(∞, ·) / a(∞, ·)` on the upper half-plane (`TauCeti.diracNonlinearFourierBoundary`). Tau Ceti
  shows it agrees with `b(T, ·) / a(T, ·)` on `ℝ` for potentials vanishing after `T`, and with the
  pointwise limit on `ℝ` for integrable potentials.
-/

open MeasureTheory Filter Topology TauCeti

namespace Poltoratski

/-- **Poltoratski, Theorem 1.** For a real potential `f ∈ L²(ℝ₊)`, the truncated non-linear
Fourier transforms `b(T, x) / a(T, x)` converge to the non-linear Fourier transform `f⌃(x)` as
`T → ∞`, for almost every real `x`. -/
@[eval_problem]
theorem pointwise_convergence (f : ℝ → ℝ) (hf : MemLp f 2 (volume.restrict (Set.Ioi 0))) :
    ∀ᵐ x : ℝ, Tendsto (fun T : ℝ ↦ diracScatteringRho (fun t ↦ (f t : ℂ)) T x) atTop
      (𝓝 (diracNonlinearFourierBoundary (fun t ↦ (f t : ℂ)) x)) := by
  sorry

end Poltoratski
