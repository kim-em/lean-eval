# `annals_anosov_flows_exponentially_mixing`

Smooth mixing Anosov flows in dimension three are exponentially mixing

- Problem ID: `annals_anosov_flows_exponentially_mixing`
- Group: `formalization-evaluation`
- Status: `draft`
- Visible: yes
- Statement Revision: 1
- Tags: annals
- Submitter: Kim Morrison
- Notes: Stated against Tau Ceti's Anosov flows and equilibrium states. M is a compact smooth manifold
without boundary modelled on `EuclideanSpace ℝ (Fin 3)`, with a smooth Riemannian metric whose
path-length distance is the extended distance of M (`IsRiemannianManifold`), and its Borel
σ-algebra. The flow g is jointly C^∞ and Anosov (Tau Ceti's `IsAnosovFlow`), and topologically
mixing (Tau Ceti's `Flow.IsTopologicallyMixing`: g^t U meets V for all large t). For every
Hölder potential F (Mathlib's `MemHolder` for the Riemannian distance) and every equilibrium
state ν of F (Tau Ceti's `Flow.IsFlowEquilibriumState`), g is exponentially mixing for ν, defined inline as in §1.1 of the
paper: for each Hölder exponent β ∈ (0, 1] there is κ > 0 such that for all β-Hölder A, B there is
C with |∫ A ∘ g^t · B dν − ∫ A dν ∫ B dν| < C e^{−κt} for all t > 0. The rate κ is chosen after ν,
so it may depend on the potential F (the paper writes κ(g, β) inside a definition for a fixed F).

- Source: M. Tsujii and Z. Zhang, `Smooth mixing Anosov flows in dimension three are exponentially mixing`, Annals of Math, 197 (1) 2023, 65–158, https://doi.org/10.4007/annals.2023.197.1.2 (arXiv:2006.04293). Theorem 1.1, implication (1) ⇒ (2) (the converse is immediate).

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
