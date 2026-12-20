# `woodin_constructible_reals_determinacy`

Woodin's theorem that L(R) satisfies the Axiom of Determinacy

- Problem ID: `woodin_constructible_reals_determinacy`
- Group: `formalization-evaluation`
- Status: `draft`
- Visible: yes
- Statement Revision: 1
- Tags: none
- Submitter: Edward Lockhart
- Notes: Stated purely in Mathlib (universe-polymorphic in u): if delta_0 < delta_1 < ... is a strictly increasing sequence of Woodin cardinals with sup_n delta_n < kappa for a measurable cardinal kappa, then the inner model L(R) = L(V_{omega + 1}) satisfies the Axiom of Determinacy (AD^{L(R)}). Note that every strategy sigma : List N -> N is encoded in L(R), so the existence of a winning strategy in V and in L(R) agree automatically.

- Source: W. H. Woodin, Supercompact cardinals, sets of reals, and weakly homogeneous trees, Proc. Natl. Acad. Sci. USA 85 (1988), 6587–6591; P. B. Larson, The Stationary Tower: Notes on a Course by W. Hugh Woodin, AMS Univ. Lecture Ser. 32 (2004); I. Neeman, Determinacy in L(R), in Handbook of Set Theory, Springer (2010), 1877–1950.
- Informal solution: Follow either Woodin's stationary-tower proof (Larson 2004) or Neeman's / Steel's inner-model-theory proof (Neeman 2010): from kappa measurable above lam = sup_n delta_n, obtain R^# (Silver indiscernibles for L(R)) and construct the minimal iterable fine-structural mouse M_omega^# with omega Woodin cardinals (or prove generic absoluteness and universal Baireness / weakly homogeneously Suslin representations for all sets of reals in L(R) via the stationary tower Q_{<delta_n} and Martin-Steel transfer across the sequence (delta_n)). Using Neeman's Woodin-limit-of-Woodins determinacy games combined with iterability of M_omega^# (or proving by induction on the Steel scale hierarchy of L_alpha(R) that every set A in P(N^N) cap L(R) is delta_n-homogeneously Suslin for every n via stationary-tower generic elementary embeddings preserving the theory of L(R) with real and indiscernible parameters), conclude by Martin's theorem on determinacy of homogeneously Suslin sets that every A in P(N^N) cap L(R) has a winning strategy sigma : N^{<omega} -> N (which automatically lies in L(R) since L_0(R) = V_{omega + 1}).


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
