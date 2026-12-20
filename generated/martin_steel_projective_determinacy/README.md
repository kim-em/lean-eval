# `martin_steel_projective_determinacy`

Martin–Steel projective determinacy theorem

- Problem ID: `martin_steel_projective_determinacy`
- Group: `formalization-evaluation`
- Status: `draft`
- Visible: yes
- Statement Revision: 1
- Tags: none
- Submitter: Edward Lockhart
- Notes: Stated purely in Mathlib (universe-polymorphic in u so ZFC + large-cardinal models instantiate Type u without vacuity): if there exist n >= 1 strictly increasing Woodin cardinals delta_0 < ... < delta_{n-1} below a measurable cardinal kappa, then every boldface Pi^1_{n+1} subset of Baire space N^N is Gale-Stewart determined.

- Source: D. A. Martin and J. R. Steel, A proof of projective determinacy, J. Amer. Math. Soc. 2 (1989), 71–125, Main Theorem; A. Kanamori, The Higher Infinite, 2nd ed., Springer (2003), Chapter 6, §32.
- Informal solution: By Martin, the measurable cardinal kappa above delta_{n-1} makes every Pi^1_1 set kappa-homogeneously Suslin. Projecting a homogeneously Suslin set gives a weakly homogeneously Suslin set. Martin-Steel transfer theorem: if delta is a Woodin cardinal and B is delta^+-weakly homogeneously Suslin, then the complement of B is gamma-homogeneously Suslin for every gamma < delta (proved with alternating-chain iteration trees and the uniqueness of wellfounded cofinal branches). Alternate projection and this complementation step down through delta_{n-1} > ... > delta_0 to show that every Pi^1_{n+1} set is homogeneously Suslin, and conclude by Martin's theorem that homogeneously Suslin sets are determined (lift the game to an auxiliary closed game weighted by the homogeneity measures and apply Gale-Stewart).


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
