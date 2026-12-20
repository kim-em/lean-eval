# `annals_nonlinear_fourier_pointwise_convergence`

Pointwise convergence of the non-linear Fourier transform

- Problem ID: `annals_nonlinear_fourier_pointwise_convergence`
- Group: `formalization-evaluation`
- Status: `draft`
- Visible: yes
- Statement Revision: 1
- Tags: annals
- Submitter: Kim Morrison
- Notes: Stated against Tau Ceti's SU(1,1) scattering theory of the Dirac system. For a real potential
f with f ∈ L²(0, ∞) (Mathlib's `MemLp f 2 (volume.restrict (Set.Ioi 0))`), the scattering
functions a(t, z), b(t, z) are the lower entries of the matrix G(t, z) solving
G_t = [[0, e^{-2izt} f(t)], [e^{2izt} f(t), 0]] G, G(0, z) = 1 (§5 of the paper, equation
(5.3) in arXiv v14; Tau Ceti's `diracScatteringA`, `diracScatteringB`). For T ≥ 0 the truncated transform is
f⌃_T(x) = b(T, x)/a(T, x) (`diracScatteringRho`), and f⌃ on ℝ is the nontangential boundary
function of b(∞, ·)/a(∞, ·) on the upper half-plane (`diracNonlinearFourierBoundary`). The
problem asks that f⌃_T(x) → f⌃(x) as T → ∞ for almost every real x.

- Source: A. Poltoratski, `Pointwise convergence of the non-linear Fourier transform`, Annals of Math, 199 (2) 2024, 741–793, https://doi.org/10.4007/annals.2024.199.2.4 (arXiv:2103.13349). Theorem 1.

Do not modify `Challenge.lean` or `Solution.lean`. Those files are part of the
trusted benchmark and fixed by the repository.

Write your solution in `Submission.lean` and any additional local modules under
`Submission/`.

Participants may use declarations from the existing Mathlib imports. Broadening
the import header (especially to `import Mathlib`) can change elaboration of the
fixed statement; any added import must leave `lake build Solution` green. Helper
code not available through compatible imports must be inlined into the workspace.

Multi-file submissions are allowed through `Submission.lean` and additional local
modules under `Submission/`.

`lake test` runs comparator for this problem. The command expects a comparator
binary in `PATH`, or in the `COMPARATOR_BIN` environment variable.
