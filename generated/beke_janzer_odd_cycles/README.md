# `beke_janzer_odd_cycles`

Beke–Janzer: exact generalized Turán extremal characterization for odd cycles

- Problem ID: `beke_janzer_odd_cycles`
- Group: `formalization-evaluation`
- Status: `draft`
- Visible: yes
- Statement Revision: 1
- Tags: none
- Submitter: Raj Parekh
- Notes: Pure Mathlib statement (SimpleGraph.cycleGraph, Free, copyCount) plus IsBalancedCycleBlowup. Footnote 1 notes that the balanced blow-up is not necessarily unique (e.g., for n ≢ 0, ±1 (mod k), some cyclic placements of the larger parts are non-isomorphic), so IsBalancedCycleBlowup uses an existential balanced partition f : Fin n → Fin k. Odd k ≥ 7 is the paper's hypothesis (k = 5 is the triangle-free pentagon case of Grzesik and Hatami–Hladký–Král'–Norine–Razborov), and n ≥ n₀ is essential: Proposition 3.1 gives counterexamples for k ≤ n ≤ 3(k - 1)/2.

- Source: C. Beke and O. Janzer, On the Generalized Turán Problem for Odd Cycles, SIAM J. Discrete Math. 38 (2024), no. 3, 2416–2428 (doi:10.1137/24M1632632, arXiv:2309.13027), Theorem 1.1, footnote 1, and Proposition 3.1. Earlier results: P. Erdős (1984); A. Grzesik, J. Combin. Theory Ser. B 102 (2012), 1061–1066; H. Hatami et al., J. Combin. Theory Ser. A 120 (2013), 722–732; N. Alon and C. Shikhelman, J. Combin. Theory Ser. B 121 (2016), 146–172; A. Grzesik and B. Kielak, J. Graph Theory 99 (2022), 240–246.
- Informal solution: Following Section 2.1 of Beke–Janzer (SIAM J. Discrete Math. 38(3):2416–2428, 2024; arXiv:2309.13027), the proof is purely combinatorial for odd k ≥ 7. (1) Shorter odd cycles (Lemmas 2.1–2.3): Erdős–Gallai gives ex(n, C_ℓ, C_{k-2}) ≤ 2(k - 2 - ℓ) n^{ℓ-1} for odd 3 ≤ ℓ < k - 2 (Lemma 2.2), so the Graph Removal Lemma (Lemma 2.1) deletes o(n²) edges from a C_{k-2}-free graph G to get a {C₃, …, C_{k-2}}-free subgraph G' losing ≤ δ(n/k)^k copies of C_k (Lemma 2.3). (2) Weighting (Lemmas 2.4–2.7): weighting k-cycle tuples in G' by sequential sampling probabilities and applying HM–GM–AM (Lemma 2.4 and inequality (1)) with odd-girth case analysis (Lemma 2.6) gives N(C_k, G') ≤ (1 - (1 - M_{G'})/(k - 1))^{k-1} (n/k)^k, where M_{G'} = max_C |U(C)|/n counts 2-neighbors of C (Lemma 2.7). (3) Stability (Lemmas 2.8, 2.9, 2.11; Claims 2.10, 2.12): near-extremal C_k-count forces M_{G'} > 1 - ε₁, yielding a dense k-partite core W in G' that lifts to a k-partition B in G with G[B] inside the C_k-blow-up and every vertex outside B missing ≥ 1/4 of an adjacent part. (4) Exactness (Theorem 1.1): counting k-cycles by vertices outside B and comparing with absorbing V(G) \ B into the smallest part forces V(G) = B, complete blow-up edges, and balanced parts; conversely, every balanced blow-up is C_{k-2}-free with ∏_{i=0}^{k-1} ⌊(n + i)/k⌋ copies of C_k.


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
