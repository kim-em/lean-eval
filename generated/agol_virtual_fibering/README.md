# `agol_virtual_fibering`

Agol's virtual fibering theorem

- Problem ID: `agol_virtual_fibering`
- Group: `formalization-evaluation`
- Status: `draft`
- Visible: yes
- Statement Revision: 1
- Tags: none
- Submitter: Edward Lockhart
- Notes: Stated against Tau Ceti (TauCeti.VirtualFiberingConjecture.{0} spelled out): every closed connected smooth hyperbolic 3-manifold has a connected finite-sheeted covering space that fibers over the circle S^1.

- Source: I. Agol, The virtual Haken conjecture (with an appendix by I. Agol, D. Groves, and J. Manning), Doc. Math. 18 (2013), 1045–1087; I. Agol, Criteria for virtual fibering, J. Topol. 1 (2008), 269–284.
- Informal solution: As in the proof of the virtual Haken theorem, combine Kahn-Markovic's surface subgroup theorem (2012), Bergeron-Wise cubulation (2012), and Agol's theorem that cubulated hyperbolic groups are virtually special (2013) to obtain a finite-index subgroup of pi_1(M) embedding into a right-angled Artin group (RAAG) and corresponding to an orientable irreducible cover M'. Every RAAG is virtually RFRS (residually finite rationally solvable), and subgroups inherit RFRS, so pi_1(M') is virtually RFRS. Since pi_1(M') is infinite, finitely generated and virtually RFRS, it has a finite-index RFRS subgroup with nonzero first Betti number, and Agol's 2008 virtual fibering criterion (for a closed irreducible orientable 3-manifold with RFRS fundamental group and a nonzero class in H^1) gives a finite-sheeted cover of M' that fibers over S^1; composing covers gives one for M.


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
