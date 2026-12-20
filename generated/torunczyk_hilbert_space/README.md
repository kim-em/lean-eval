# `torunczyk_hilbert_space`

Toruńczyk's topological characterization of separable Hilbert space

- Problem ID: `torunczyk_hilbert_space`
- Group: `formalization-evaluation`
- Status: `draft`
- Visible: yes
- Statement Revision: 1
- Tags: none
- Submitter: Edward Lockhart
- Notes: A Polish space X that is an absolute retract for metrizable spaces and satisfies Toruńczyk's discrete countable Hilbert-cubes approximation property is homeomorphic to real separable Hilbert space l^2(N, R) (lp (fun _ : N => R) 2). Stated purely in Mathlib.

- Source: H. Toruńczyk, Characterizing Hilbert space topology, Fund. Math. 111 (1981), no. 3, 247–262; H. Toruńczyk, A correction of two papers concerning Hilbert manifolds, Fund. Math. 125 (1985), 89–93; see also C. Bessaga and A. Pełczyński, Selected Topics in Infinite-Dimensional Topology, PWN (1975), and J. van Mill, The Infinite-Dimensional Topology of Function Spaces, North-Holland (2001).
- Informal solution: First prove the stability theorem X x l^2 is homeomorphic to l^2 for every Polish AR X (via Toruńczyk's factor theorem showing X x l^2 is an AR embeddable as a retract and combining Henderson/West/Anderson-Kadec theory for l^2-manifolds and strong Z-sets). Then show that the projection pi : X x l^2 -> X is a near-homeomorphism using Bing's shrinking criterion with respect to arbitrary open covers: the discrete countable Hilbert-cubes property supplies strong Z-set absorption (a sigma-Z-set skeleton in X absorbing compacta while staying close to identity relative to any open cover), letting one shrink fibers of pi and produce a homeomorphism X = X x l^2 = l^2.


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
