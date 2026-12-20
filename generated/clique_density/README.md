# `clique_density`

Reiher's clique density theorem (Lovász–Simonovits conjecture)

- Problem ID: `clique_density`
- Group: `formalization-evaluation`
- Status: `draft`
- Visible: yes
- Statement Revision: 1
- Tags: none
- Submitter: Raj Parekh
- Notes: Pure Mathlib statement with no helper definitions, using Reiher's (s, α)-parametrization (Remark 1.2(3), Claim 2.1) where γ = s/(2(s+1)) · (1 - α²) sweeps [0, 1/2) and adjacent intervals agree at critical values γ = t/(2(t+1)). Uniform vertex weights x_i = 1/n (Section 2) yield the inequality for every finite n > 0 without asymptotic error (n = 0 is immediate), and for s ≤ r - 2 the binomial coefficient vanishes, matching Turán's theorem.

- Source: C. Reiher, The clique density theorem, Ann. of Math. (2) 184 (2016), no. 3, 683–707 (doi:10.4007/annals.2016.184.3.1, arXiv:1212.2454), Conjecture 1.1, Remark 1.2(3), and Claim 2.1 (proved as Theorem 5.1). Original conjecture: L. Lovász and M. Simonovits, On the number of complete subgraphs of a graph. II, Studies in Pure Mathematics, Birkhäuser, Basel, 1983, pp. 459–495. Earlier cases: A. A. Razborov, Combin. Probab. Comput. 17 (2008), no. 4, 603–618 (r = 3); V. Nikiforov, Trans. Amer. Math. Soc. 363 (2011), no. 3, 1599–1618 (r = 3, 4).
- Informal solution: Reiher (Ann. of Math. 184 (2016), no. 3, 683–707; arXiv:1212.2454) proves the weighted-graph version (Claim 2.1 / Theorem 5.1): for nonnegative vertex weights summing to 1 and symmetric edge weights a_{ij} ∈ [0, 1], G(K_r) ≥ F_r(G(K_2)). Taking x_i = 1/n and a_{ij} ∈ {0, 1} gives |E(G)| = G(K_2) n² and |K_r(G)| = G(K_r) n^r, and monotonicity of F_r on [0, 1/2) implies the finite simple-graph bound. First, the Hadžiivanov–Nikiforov convex lower bound (Proposition 3.1) is reproved via Cauchy–Schwarz, settling critical points α ∈ {0, 1/s} (Corollary 3.3) and giving Corollary 3.2. For contradiction, choose a counterexample of minimal r ≥ 3 and then minimal order n minimizing G(K_r) - F_r(G(K_2)) by compactness; minimality gives x_i > 0 and Corollary 3.3 gives α ∈ (0, 1/s), where F_r is differentiable with λ = F_r'(γ). Lagrange multipliers give G_i(K_{r-1}) = λ G_i(K_1) - μ and a_{ij}(λ - G_{ij}(K_{r-2})) ≥ 0; expanding ∑_i x_i G_i(K_1) G_i(K_{r-1}) yields (r-1) G(K_r) + (r+1) G(K_{r+1}) ≤ λ(γ + 3 G(K_3)) - 2γμ. Writing μ = ((r-2)r/(s+1)^r) C(s+1, r) (1+α)^{r-1} M with M > 1, applying induction (for r-1 and r) to each normalized neighborhood graph via Corollary 3.2 and Claims 4.1–4.5, and averaging over vertices yields (1 - M)((1 - α) - (1 + α)M) ≤ 0, contradicting M > 1.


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
