import Mathlib.Analysis.InnerProductSpace.Laplacian
import Mathlib.Analysis.InnerProductSpace.PiL2
import Mathlib.Analysis.SpecialFunctions.Trigonometric.Basic

open Filter
open scoped InnerProductSpace Laplacian Real Topology

namespace LeanEval
namespace Analysis

/-!
# Savin's Theorem on De Giorgi's Conjecture in Dimensions $1 \le n \le 8$

Ennio De Giorgi (1978, *Convergence problems for functionals and operators*,
Proc. Int. Meeting on Recent Methods in Nonlinear Analysis, Pitagora, 131–188)
conjectured that entire bounded solutions $u \in C^2(\mathbb{R}^n)$ to the
Allen–Cahn equation $-\Delta u = u - u^3$ with $|u| \le 1$ and
$\partial_{x_n} u > 0$ are one-dimensional in dimensions $n \le 8$ (previously
established for $n = 2$ by Ghoussoub–Gui 1998 and for $n = 3$ by
Ambrosio–Cabré 2000). Ovidiu Savin (2009, *Regularity of flat level sets in
phase transitions*, *Ann. of Math.* (2) 169, 41–78, Theorem 2.4(a)) proved
De Giorgi's conjecture for all $1 \le n \le 8$ under the additional asymptotic
profile condition $\lim_{x_n \to \pm\infty} u(x', x_n) = \pm 1$.
-/

namespace SavinDeGiorgi

/-- One-dimensional Allen–Cahn transition profile
$x \mapsto \tanh\!\big((\langle e, x \rangle - c) / \sqrt{2}\big)$. -/
noncomputable def allenCahnPlanarWave {n : ℕ}
    (e : EuclideanSpace ℝ (Fin n)) (c : ℝ) (x : EuclideanSpace ℝ (Fin n)) : ℝ :=
  Real.tanh ((⟪e, x⟫_ℝ - c) / √2)

end SavinDeGiorgi



end Analysis
end LeanEval
