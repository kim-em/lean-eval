# `savin_de_giorgi_conjecture`

Savin's theorem on De Giorgi's conjecture in dimensions 1 ≤ n ≤ 8

- Problem ID: `savin_de_giorgi_conjecture`
- Group: `formalization-evaluation`
- Status: `draft`
- Visible: yes
- Statement Revision: 1
- Tags: none
- Submitter: Edward Lockhart
- Notes: Here Δ is Mathlib's analyst Laplacian Δu = ∑_i ∂²u/∂x_i² (Mathlib.Analysis.InnerProductSpace.Laplacian), so -Δu = u - u³ is the Euler–Lagrange equation Δu = W'(u) of the double-well potential W(u) = (1 - u²)²/4, whose unique monotone 1D transition profile with limits ±1 is t ↦ tanh(t/√2). Pairs with del_pino_kowalczyk_wei_de_giorgi, which shows sharpness of n ≤ 8 under identical hypotheses.

- Source: O. Savin, Regularity of flat level sets in phase transitions, Ann. of Math. (2) 169 (2009), no. 1, 41–78, Theorem 2.4(a); see also N. Ghoussoub and C. Gui, Math. Ann. 311 (1998), 481–491 (n = 2), and L. Ambrosio and X. Cabré, J. Amer. Math. Soc. 13 (2000), 725–742 (n = 3).
- Informal solution: First show that u is a global energy minimizer of the Allen–Cahn functional J_Ω(v) = ∫_Ω (|∇v|²/2 + (1 - v²)²/4) dx with respect to compactly supported perturbations satisfying |v| ≤ 1: following Alberti–Ambrosio–Cabré, the monotonicity ∂_ν u > 0 and pointwise limits lim_{s → ±∞} u(x + sν) = ±1 allow one to foliate ℝⁿ by the translates u_s(x) = u(x + sν) and construct a calibration (or apply a sliding maximum principle). Rescaling u_ε(x) = u(x/ε), Modica–Mortola BV compactness and energy monotonicity show that as ε → 0 along a subsequence, the level sets {u_ε = 0} converge locally to the boundary of an area-minimizing cone C ⊂ ℝⁿ. For 1 ≤ n ≤ 7, Simons's theorem (together with Fleming and Almgren) implies that every area-minimizing hypercone in ℝⁿ is a hyperplane. For n = 8 this fails (the Simons cone), but monotonicity ∂_ν u > 0 together with the limits ±1 makes the blow-down limit set a minimizing subgraph in the direction ν, and the Bernstein theorem for entire minimal graphs in ℝ⁸ (Bombieri–De Giorgi–Giusti, Simons) shows its boundary is a hyperplane. Therefore {u = 0} is asymptotically flat inside large balls B_R: it stays trapped in a slab {|⟨e_R, x⟩| ≤ θ R} with θ → 0 as R → ∞. Applying Savin's improvement-of-flatness theorem (Theorem 2.1, proved via a viscosity Harnack inequality and blow-up to the linearized Laplace equation on the limiting hyperplane) down from arbitrarily large scales R implies that every level set {u = t} is an affine hyperplane orthogonal to a fixed unit vector e. Hence u(x) = g(⟨e, x⟩), where g solves -g'' = g - g³ with g' > 0 and g(±∞) = ±1, giving g(s) = tanh((s - c)/√2) and ⟨e, ν⟩ > 0.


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
