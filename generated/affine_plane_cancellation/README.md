# `affine_plane_cancellation`

Fujita–Miyanishi–Sugie–Russell affine plane cancellation theorem

- Problem ID: `affine_plane_cancellation`
- Group: `formalization-evaluation`
- Status: `draft`
- Visible: yes
- Statement Revision: 1
- Tags: none
- Submitter: Edward Lockhart
- Notes: Solution of the two-dimensional Zariski cancellation problem over any perfect field k: if A[T_0, ..., T_{m-1}] is isomorphic as a k-algebra to k[X_0, ..., X_{m+1}] for some m >= 0, then A is isomorphic as a k-algebra to k[X_0, X_1]. Stated with zero new definitions on top of Mathlib.

- Source: T. Fujita, On Zariski problem, Proc. Japan Acad. Ser. A Math. Sci. 55 (1979), 106–110; M. Miyanishi and T. Sugie, Affine surfaces containing cylinderlike open sets, J. Math. Kyoto Univ. 20 (1980), 11–42; P. Russell, On affine-ruled rational surfaces, Math. Ann. 255 (1981), 287–302; T. Kambayashi, On the absence of nontrivial separable forms of the affine plane, J. Algebra 35 (1975), 449–456.
- Informal solution: First extend scalars from the perfect field k to an algebraic closure K: X = Spec(A_K) satisfies X x A^m = A^{m+2}, so X is a smooth factorial affine surface over K with trivial units (A_K^* = K^*), and the projection A^{m+2}_K = X x A^m_K -> X is a smooth surjective (in particular dominant and separable) morphism from affine space. By the Fujita-Miyanishi-Sugie-Russell characterization of the affine plane (proved via minimal SNC completions and the theory of open surfaces of logarithmic Kodaira dimension -infinity, valid also in positive characteristic by Russell 1981; see Kraft's Bourbaki survey, 1994-95, Theorem 1), a smooth factorial affine surface admitting a dominant separable morphism from affine space is isomorphic to A^2, so X = A^2_K. Finally, because k is perfect, A_K = K[X_0, X_1] descends to A = k[X_0, X_1] by Kambayashi's theorem (1975) that the affine plane has no nontrivial separable forms (using Jung-van der Kulk's amalgamated-product structure of Aut(k[x, y]) and Galois cohomology).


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
