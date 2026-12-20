# `suk_erdos_szekeres_convex_polygon`

Suk's upper bound for the Erdős–Szekeres convex polygon problem

- Problem ID: `suk_erdos_szekeres_convex_polygon`
- Group: `formalization-evaluation`
- Status: `draft`
- Visible: yes
- Statement Revision: 1
- Tags: none
- Submitter: Nisarg Patel
- Notes: Pure Mathlib statement using EuclideanSpace ℝ (Fin 2), Collinear, and convexHull with two 2-line helper definitions (InGeneralPosition and InConvexPosition, using pure Set difference (Q : Set _) \ {q} to avoid DecidableEq/Classical). For points in general position, q ∉ convexHull ℝ ((Q : Set _) \ {q}) for all q ∈ Q is exact for convex position. All logarithms in Suk (2017) are base 2 (Section 1), written explicitly as Real.log n / Real.log 2. The hypothesis compares P.card with the real number B(n) = 2^{n + 6 n^{2/3} log₂ n}, so it asks for ⌈B(n)⌉ points, whereas ES(n) ≤ B(n) means ⌊B(n)⌋ points suffice: the statement is Theorem 1.1 weakened by at most one point.

- Source: A. Suk, On the Erdős–Szekeres convex polygon problem, J. Amer. Math. Soc. 30 (2017), no. 4, 1047–1053 (doi:10.1090/jams/869, arXiv:1604.08657), Theorem 1.1. Original problem and bounds: P. Erdős and G. Szekeres, A combinatorial problem in geometry, Compositio Math. 2 (1935), 463–470; P. Erdős and G. Szekeres, On some extremum problems in elementary geometry, Ann. Univ. Sci. Budapest. Eötvös Sect. Math. 3–4 (1960/61), 53–62. Key dependencies: A. Pór and P. Valtr, The partitioned version of the Erdős–Szekeres theorem, Discrete Comput. Geom. 28 (2002), 625–637. Subsequent refinement: A. Holmsen, H. N. Mojarrad, J. Pach, and G. Tardos, Two extensions of the Erdős–Szekeres problem, J. Eur. Math. Soc. 22 (2020), no. 12, 3981–3995 (arXiv:1710.11415).
- Informal solution: Suk (J. Amer. Math. Soc. 30 (2017), 1047–1053; arXiv:1604.08657) proves ES(n) ≤ 2^{n + 6 n^{2/3} log₂ n} for all sufficiently large n. The tools (Section 2) are: Lemma 2.1 (a planar set in general position in which every four points are in convex position is in convex position); Theorem 2.2, the Erdős–Szekeres cups-caps theorem f(k, ℓ) = C(k+ℓ-4, k-2) + 1; Theorem 2.3, the reformulation of Theorem 2.2 for transitive 2-colourings of triples, observed by Hubard, Montejano, Mora and Suk; and Theorem 2.4, the positive-fraction Erdős–Szekeres theorem of Pór and Valtr: if |P| ≥ 2^{32k} there is a k-cup or k-cap X ⊂ P whose support regions T_1, ..., T_{k-1} each contain at least |P|/2^{32k} points of P. Proof (Section 3): let |P| = N = ⌊2^{n + 6 n^{2/3} log n}⌋, set k = ⌈n^{2/3}⌉, and apply Theorem 2.4 with parameter k + 3, getting a cap (say) X with parts P_i = T_i ∩ P of size at least N/2^{40k}. Each P_i carries a partial order ≺ (q lies in the convex hull of p and a fixed segment B_i), and Dilworth's theorem gives in each P_i a chain of size |P_i|^{1-α} or an antichain of size |P_i|^α, where α = 3 n^{-1/3} log n. Case 1: about n^{1/3}/2 pairwise non-adjacent parts contain large antichains; by Theorem 2.2 each contains an n-cup (done) or a ⌈2n^{2/3}⌉-cap, and these caps together form a cap of size at least n. Case 2: otherwise there are ⌈n^{1/3}⌉ consecutive parts with large chains; in a chain every triple is a left-cap or a right-cap and this colouring is transitive, so Theorem 2.3 applies. A left-cap in one part and a right-cap in the next part together are in convex position (Observation 3.1, via Lemma 2.1). With K = ⌈n^{2/3}⌉, induction on i shows that the i-th part contains an (n − iK + K)-right-cap, which together with the (iK − K)-left-cap of the previous part gives n points in convex position, or an iK-left-cap; at i = ⌈n^{1/3}⌉ the latter is itself an n-left-cap.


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
