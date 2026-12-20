# `torunczyk_hilbert_cube`

Toruńczyk's topological characterization of the Hilbert cube

- Problem ID: `torunczyk_hilbert_cube`
- Group: `formalization-evaluation`
- Status: `draft`
- Visible: yes
- Statement Revision: 1
- Tags: none
- Submitter: Edward Lockhart
- Notes: A compact metric space X that is an absolute retract for metrizable spaces and has the disjoint Hilbert-cube maps approximation property is homeomorphic to the Hilbert cube Q = [0, 1]^N. Stated purely in Mathlib.

- Source: H. Toruńczyk, On CE-images of the Hilbert cube and characterization of Q-manifolds, Fund. Math. 106 (1980), no. 1, 31–40; see also J. van Mill, Infinite-Dimensional Topology: Prerequisites and Introduction, North-Holland (1989), Chapter 7.
- Informal solution: Since X is a compact metric AR, X x Q is a Q-manifold by Edwards's ANR theorem; it is compact and contractible, hence homeomorphic to Q by Chapman's classification of compact Q-manifolds. The projection pi : X x Q -> X is a cell-like (CE) map. Using the disjoint Q-maps property of X and Z-set absorption in X x Q, one applies Bing's shrinking criterion iteratively to shrink the fibers {x} x Q of pi to arbitrarily small diameter via self-homeomorphisms of X x Q, showing pi is a near-homeomorphism and therefore X is homeomorphic to X x Q = Q.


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
