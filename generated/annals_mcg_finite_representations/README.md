# `annals_mcg_finite_representations`

MCG-finite representations of low rank have finite image

- Problem ID: `annals_mcg_finite_representations`
- Group: `formalization-evaluation`
- Status: `draft`
- Visible: yes
- Statement Revision: 1
- Tags: annals
- Submitter: Kim Morrison
- Notes: Stated against Tau Ceti's punctured surfaces and mapping class actions. The surface Σ_{g,n} is the
carrier X ∖ P of a Tau Ceti `PuncturedSurface X` whose compact oriented surface X has no boundary,
with any finite set P of punctures; the genus g is Tau Ceti's `surfaceGenus X`, half the dimension
of H₁(X; ℚ). Mod_{g,n} is `S.orientationPreservingCarrierMappingClasses`, the orientation-preserving
mapping classes of X ∖ P, acting on conjugacy classes of representations
π₁(X ∖ P, x) → GL_r(ℂ) through the outer action of mapping classes on the fundamental group. A
representation is MCG-finite when the orbit of its conjugacy class is finite. The outer action needs
X ∖ P path-connected, which Tau Ceti proves for every punctured surface. The conclusion is
that the image of ρ is finite when r < √(g + 1).

- Source: A. Landesman and D. Litt, `Canonical representations of surface groups`, Annals of Math, 199 (2) 2024, 823–897, https://doi.org/10.4007/annals.2024.199.2.6 (arXiv:2205.15352). Theorem 1.2.1.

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
