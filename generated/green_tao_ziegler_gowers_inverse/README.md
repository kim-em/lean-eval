# `green_tao_ziegler_gowers_inverse`

Green–Tao–Ziegler inverse theorem for the Gowers U^{s+1}[N] norms

- Problem ID: `green_tao_ziegler_gowers_inverse`
- Group: `formalization-evaluation`
- Status: `draft`
- Visible: yes
- Statement Revision: 1
- Tags: none
- Submitter: Edward Lockhart
- Notes: For every s >= 1 and delta > 0, there exist c > 0 and a finite family of connected s-step filtered nilmanifolds G_m / Gamma_m (with right-invariant metrics) such that every 1-bounded f : [1, N] -> C with ||f||_{U^{s+1}[N]} >= delta correlates by at least c with a 1-bounded 1-Lipschitz s-step polynomial nilsequence n |-> Phi(g(n) Gamma_m). Stated purely in Mathlib.

- Source: B. Green, T. Tao, and T. Ziegler, An inverse theorem for the Gowers U^{s+1}[N]-norm, Ann. of Math. (2) 176 (2012), no. 2, 1231–1372, Theorem 1.3 (the statement is the polynomial formulation, Conjecture 4.5, equivalent by Appendix C); see also F. Manners, Quantitative bounds in the inverse theorem for the Gowers U^{s+1}-norm over cyclic groups (arXiv:1811.00718).
- Informal solution: Induct on s. For s = 1, Fourier inversion gives large correlation with a linear phase e(alpha n) on R / Z. Assuming GI(s - 1), take a 1-bounded f on [N] with ||f||_{U^{s+1}[N]} >= delta; then for >= c_1 N shifts h, the multiplicative derivative Delta_h f(n) = f(n + h) conj(f(n)) has ||Delta_h f||_{U^s[N]} >= c_1, so by GI(s - 1) correlates with an (s - 1)-step nilsequence n |-> F_h(g_h(n) Gamma). Using quantitative equidistribution of polynomial orbits on nilmanifolds (Green-Tao 2012), approximate symmetry arguments in additive combinatorics (Freiman/Balog-Szemerédi-Gowers/Bohr-nilbohr geometry of the frequency dependence h |-> g_h), bracket-polynomial linearization, and Mal'cev-basis group extensions constructing a degree-s nilmanifold covering the symmetry group of the family F_h(g_h(.)), integrate the approximate cocycle Delta_h f to obtain a single s-step polynomial nilsequence from a bounded-complexity catalog correlating with f.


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
