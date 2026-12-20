# `dobrowolski_torunczyk_ar_group`

Dobrowolski–Toruńczyk characterization of non-locally-compact Polish AR groups

- Problem ID: `dobrowolski_torunczyk_ar_group`
- Group: `formalization-evaluation`
- Status: `draft`
- Visible: yes
- Statement Revision: 1
- Tags: none
- Submitter: Edward Lockhart
- Notes: Every non-locally-compact Polish topological group G that is an absolute retract for metrizable spaces is homeomorphic to the real separable Hilbert space l^2(N, R). Stated purely in Mathlib.

- Source: T. Dobrowolski and H. Toruńczyk, Separable complete ANRs admitting a group structure are Hilbert manifolds, Topology Appl. 12 (1981), no. 3, 229–232.
- Informal solution: Because G is a Polish topological group that is not locally compact, no neighborhood of the identity has compact closure; hence every identity neighborhood contains an infinite discrete sequence of points bounded away from each other in a left-invariant compatible metric. Using multiplication in G together with the AR local equiconnectedness / homotopy extension structure to perturb continuous maps f_n : Q -> G along small discrete translates and strong Z-sets, one verifies Toruńczyk's discrete countable cells property on G, and concludes G is homeomorphic to l^2 by Toruńczyk's 1981 characterization of separable Hilbert space.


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
