# `ivan_jaffe_diamond_saturation`

Ivan–Jaffe: the induced saturation number of the diamond is n + 1

- Problem ID: `ivan_jaffe_diamond_saturation`
- Group: `formalization-evaluation`
- Status: `draft`
- Visible: yes
- Statement Revision: 1
- Tags: none
- Submitter: Himanshu Gupta
- Notes: Pure Mathlib statement. A family F of subsets of [n] (modelled as Finset (Finset (Fin n))) is diamond-saturated if it contains no induced copy of the diamond D₂ (four sets a ⊂ b, a ⊂ c, b ⊂ d, c ⊂ d with b, c incomparable) but F ∪ {S} contains one for every S ∉ F. satDiam n is the least size of such a family (sInf over the achievable sizes). The statement is for every n, including n = 0, 1, 2, where the only saturated families are small and the claim can be checked by hand.

- Source: M.-R. Ivan and S. Jaffe, The Exact Saturation Number for the Diamond, arXiv:2604.06521 (2026). Earlier bounds: R. R. Martin, H. C. Smith and S. Walker, Improved bounds for induced poset saturation, arXiv:1908.01108 (sqrt n); M.-R. Ivan and S. Jaffe, The Saturation Number for the Diamond is Linear, Bull. London Math. Soc. 58 (2026), e70305, arXiv:2507.05122 ((n+1)/5). Induced poset saturation was introduced by M. Ferrara, B. Kay, L. Kramer, R. R. Martin, B. Reiniger, H. C. Smith and E. Sullivan, The saturation number of induced subposets of the Boolean lattice, Discrete Math. 340 (2017), 2479–2487.
- Informal solution: Upper bound: a maximal chain ∅ ⊂ {0} ⊂ {0, 1} ⊂ ⋯ ⊂ [n] has n + 1 sets and no diamond, and adding any set S off the chain gives a diamond with S and a chain set as the two middles, so it is diamond-saturated. Lower bound: Ivan and Jaffe (arXiv:2604.06521) show that every diamond-saturated family has at least n + 1 members. If ∅ or [n] lies in F a direct argument applies; otherwise they build a nested sequence of subfamilies by repeatedly removing inclusion-minimal fibres, use a double induction to find enough distinct generator sets in F, use complement duality for the dual side, and handle the remaining case by an acyclic-graph (forest edge count) argument on pairs {S_i, S_i ∪ {i}}.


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
