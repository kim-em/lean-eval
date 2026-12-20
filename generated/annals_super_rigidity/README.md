# `annals_super_rigidity`

Transversality and super-rigidity for multiply covered holomorphic curves

- Problem ID: `annals_super_rigidity`
- Group: `formalization-evaluation`
- Status: `draft`
- Visible: yes
- Statement Revision: 1
- Tags: annals
- Submitter: Kim Morrison
- Holes (4): `SuperRigidity.super_rigidity` (theorem), `SuperRigidity.super_rigidity_four` (theorem), `SuperRigidity.transversality_unbranched` (theorem), `SuperRigidity.transversality_branched` (theorem)
- Notes: Stated against Tau Ceti. Theorem A is split by dimension: `super_rigidity` (dim M ≥ 6) and
`super_rigidity_four` (dim M = 4, genus 0 or 1). n is the complex dimension of a model fibre G
with dim_ℝ M = 2n. The linearized Cauchy–Riemann operator is Tau Ceti's
`linearizedCauchyRiemannOperator` on the complex bundle u*(TM, J)
(`pullbackComplexStructure`), which is half of Wendl's D_u; smooth sections are
`ContMDiffSection`s and smooth (0,1)-forms are Tau Ceti's `smoothZeroOneSections`. The index is
Wendl's ind(u) = (n - 3)χ(S) + 2c₁(u), with c₁(u) Tau Ceti's `firstChernClass` of u*(TM, J)
evaluated on the complex fundamental class of S. The generalized tangent bundle T_u is Tau Ceti's
`generalizedTangentSpace`. Tau Ceti's normal operator exists only for embeddings, so D^N on
N = u*TM / T_u is expressed through D_u and T_u: super-rigidity (injectivity of D^N for all
covers) and Fredholm regularity (surjectivity of D^N, the criterion of the paper's
Proposition 2.2) are stated as D_u modulo T_u-valued sections and forms. In Theorem C, a
perturbed complex structure on a domain is a Riemann surface with a diffeomorphism from the
original, and closeness is in the C^∞ topologies of Tau Ceti.

- Source: C. Wendl, `Transversality and super-rigidity for multiply covered holomorphic curves`, Annals of Math, 198 (1) 2023, 93–230, https://doi.org/10.4007/annals.2023.198.1.2 (arXiv:1609.09867). Theorems A, B and C.

Do not modify `Challenge.lean` or `Solution.lean`. Those files are part of the
trusted benchmark and fixed by the repository.

This is a multi-hole problem: the challenge declares multiple `def`s,
`instance`s, and/or `theorem`s as `sorry`. Fill all of them in
`Submission.lean` (under `namespace Submission`) for comparator to accept
your solution.

Participants may use declarations from the existing Mathlib imports. Broadening
the import header (especially to `import Mathlib`) can change elaboration of the
fixed statement; any added import must leave `lake build Solution` green. Helper
code not available through compatible imports must be inlined into the workspace.

`lake test` runs comparator for this problem. The command expects a comparator
binary in `PATH`, or in the `COMPARATOR_BIN` environment variable.
