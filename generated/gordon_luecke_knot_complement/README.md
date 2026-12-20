# `gordon_luecke_knot_complement`

Gordon–Luecke knot complement theorem

- Problem ID: `gordon_luecke_knot_complement`
- Group: `formalization-evaluation`
- Status: `draft`
- Visible: yes
- Statement Revision: 1
- Tags: none
- Submitter: Edward Lockhart
- Notes: Stated against Tau Ceti (TauCeti.SmoothCircleEmbedding): if two smooth knots in S^3 have homeomorphic complements, there exists a (not necessarily orientation-preserving) smooth diffeomorphism of S^3 mapping the image of one knot onto the image of the other.

- Source: C. McA. Gordon and J. Luecke, Knots are determined by their complements, J. Amer. Math. Soc. 2 (1989), no. 2, 371–415, Theorem 1.
- Informal solution: Given a homeomorphism between the knot exteriors X(K_1) and X(K_2), smoothing (Moise/Cerf) gives a diffeomorphism preserving the peripheral torus; filling X(K_1) along the slope r corresponding to the meridian of K_2 yields a Dehn surgery K_1(r) diffeomorphic to S^3. If r equals the meridian of K_1, the diffeomorphism extends across the tubular neighborhoods to a self-diffeomorphism of S^3 sending K_1 to K_2. Otherwise r is a nontrivial slope. If K_1 is the unknot, its exterior is a solid torus, so the exterior of K_2 is a solid torus and K_2 is also the unknot. If K_1 is nontrivial, the corollary of the cyclic surgery theorem (Culler-Gordon-Luecke-Shalen 1987) that a simply connected nontrivial surgery on a nontrivial knot has slope +/- 1 gives r = +/- 1. Intersecting a thin-position level sphere in S^3 = K_1 and a minimal spanning/planar surface in K_1(r) = S^3 produces two labelled intersection graphs Gamma_P, Gamma_Q on planar surfaces whose Scharlemann cycles and combinatorial parity/representing-all-types analysis (Gordon-Luecke 1989) yield a contradiction whenever K_1 is nontrivial.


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
