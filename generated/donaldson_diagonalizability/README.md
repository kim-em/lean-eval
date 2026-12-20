# `donaldson_diagonalizability`

Donaldson's diagonalizability theorem for smooth definite 4-manifolds

- Problem ID: `donaldson_diagonalizability`
- Group: `formalization-evaluation`
- Status: `draft`
- Visible: yes
- Statement Revision: 1
- Tags: none
- Submitter: Edward Lockhart
- Notes: Stated against Tau Ceti (HomologicalOrientation, integralCohomology, integralCup): if a closed connected oriented smooth 4-manifold has positive-definite intersection form on H^2(M; Z) / Tors, that form is isometric over Z to the standard diagonal form sum_i x_i y_i on Z^n for some n.

- Source: S. K. Donaldson, An application of gauge theory to four-dimensional topology, J. Differential Geom. 18 (1983), no. 2, 279–315; S. K. Donaldson, The orientation of Yang–Mills moduli spaces and 4-manifold topology, J. Differential Geom. 26 (1987), no. 3, 397–428.
- Informal solution: Reverse orientation so Q_M is negative-definite of rank n, and first do surgery on loops in M to kill the free part of H_1(M; Z); this leaves (H^2(M; Z)/Tors, Q_M) unchanged and makes b_1 = 0 (otherwise the charge-1 moduli space has dimension 5 + 3 b_1 rather than 5). Equip M with a smooth Riemannian metric and form the moduli space M_1 of charge-1 anti-self-dual (ASD) SU(2) connections modulo gauge equivalence (perturbed generically following Freed-Uhlenbeck, and handling nontrivial fundamental group / 2-torsion as in Donaldson 1987; or alternatively via Seiberg-Witten moduli spaces and Elkies's lattice theorem). By the Atiyah-Singer index theorem, M_1 is a smooth orientable 5-manifold outside finitely many reducible cones over CP^2 corresponding to pairs +/- alpha in H^2(M; Z) with Q_M(alpha, alpha) = -1 (each such class of H^2(M; Z)/Tors lifting to |Tors H^2(M; Z)| reducibles), and by Uhlenbeck compactness plus Taubes's grafting theorem its single end is collared by M x (0, lambda_0). Counting reducible endpoints with compatible orientations shows that the number m of pairs +/- alpha in H^2(M; Z)/Tors with Q_M(alpha, alpha) = -1 satisfies m >= n (after establishing orientability), producing n orthogonal vectors of square -1 spanning a unimodular sublattice and hence diagonalizing Q_M over Z.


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
