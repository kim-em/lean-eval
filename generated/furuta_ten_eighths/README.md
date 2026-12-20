# `furuta_ten_eighths`

Furuta's 10/8 theorem for smooth spin 4-manifolds

- Problem ID: `furuta_ten_eighths`
- Group: `formalization-evaluation`
- Status: `draft`
- Visible: yes
- Statement Revision: 1
- Tags: none
- Submitter: Edward Lockhart
- Notes: Stated against Tau Ceti (HomologicalOrientation, integralCohomology, integralCup): for every closed simply connected oriented smooth 4-manifold with even indefinite intersection form (b_2^+ > 0 and b_2^- > 0), 10 * |sigma(M)| + 16 <= 8 * b_2(M), i.e. b_2(M) >= (10/8)|sigma(M)| + 2.

- Source: M. Furuta, Monopole equation and the 11/8-conjecture, Math. Res. Lett. 8 (2001), no. 3, 279–291.
- Informal solution: Reversing orientation if necessary, assume sigma(M) = -16 k <= 0 (using Rokhlin's theorem 16 | sigma(M)); since M is simply connected and even, M admits a spin structure and b_2(M) = 2 b_2^+(M) + 16 k, so the claim reduces to b_2^+(M) >= 2 k + 1 (which holds trivially from b_2^+ > 0 when k = 0). For k >= 1, the unperturbed Seiberg-Witten monopole map for the spin structure is Pin(2)-equivariant between infinite-dimensional Sobolev completions of spinors and forms. Furuta's finite-dimensional approximation (Bauer-Furuta invariant) compresses it to a continuous Pin(2)-equivariant map f : H^(k + p) + R_tilde^m -> H^p + R_tilde^(m + b_2^+) for some p, m (where H is the quaternions and R_tilde the sign representation) that is nonzero outside a ball, hence induces a based Pin(2)-map between the one-point compactifications (representation spheres). Applying tom Dieck's character formula / Adams operations in complex Pin(2)-equivariant K-theory to the induced map on Thom spaces gives 2^(b_2^+ - 1) divisible by 2^(2 k), forcing b_2^+ >= 2 k + 1.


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
