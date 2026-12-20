# `ringel_youngs`

Ringel–Youngs theorem (Heawood conjecture)

- Problem ID: `ringel_youngs`
- Group: `formalization-evaluation`
- Status: `active`
- Visible: yes
- Statement Revision: 1
- Tags: none
- Submitter: Junyan Xu
- Source: G. Ringel and J. W. T. Youngs, Solution of the Heawood map-coloring problem, Proc. Nat. Acad. Sci. USA 60 (1968), 438–445; P. J. Heawood, Map-colour theorem, Quart. J. Pure Appl. Math. 24 (1890), 332–338; G. Ringel, Bestimmung der Maximalzahl der Nachbargebiete auf nichtorientierbaren Flächen, Math. Ann. 127 (1954), 181–214 (non-orientable case); P. Franklin, A six color problem, J. Math. Phys. 13 (1934), 363–369; G. Ringel, Map Color Theorem, Springer, 1974.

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
