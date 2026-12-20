# `annals_torsion_free_abelian_borel_complete`

Torsion-free abelian groups are Borel complete

- Problem ID: `annals_torsion_free_abelian_borel_complete`
- Group: `formalization-evaluation`
- Status: `draft`
- Visible: yes
- Statement Revision: 1
- Tags: annals
- Submitter: Kim Morrison
- Notes: Stated against Tau Ceti's coding spaces of countable structures. Groups with domain ω in the
language {e, ·, ⁻¹} are points of the functional coding space
`FunctionalConfiguration Language.group ℕ` (function tables with the product topology), and TFAB_ω
is the set of configurations whose decoded operations satisfy the group axioms, commutativity and
xⁿ = e → x = e for n ≥ 1, with the operations read off the table as an element of ℕ and plain
functions ℕ → ℕ and ℕ → ℕ → ℕ. Graph_ω is Tau Ceti's `graphClass`
(symmetric irreflexive adjacency on ℕ). Borel completeness (the paper's Definition 1.6) is Tau
Ceti's `FunctionalConfiguration.BorelComplete`. The statement is the conjunction of Borel
completeness and the paper's stronger form: a continuous map from `graphClass` to TFAB_ω, between
subspaces, that preserves and reflects isomorphism.

- Source: G. Paolini and S. Shelah, `Torsion-free abelian groups are Borel complete`, Annals of Math, 199 (3) 2024, 1177–1224, https://doi.org/10.4007/annals.2024.199.3.4 (arXiv:2102.12371). Main Theorem.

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
