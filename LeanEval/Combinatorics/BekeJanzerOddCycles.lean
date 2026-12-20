import Mathlib
import EvalTools.Markers

/-!
# Generalized Turán Problem for Odd Cycles (Beke–Janzer)

For simple graphs `T` and `H`, the generalized Turán number `ex(n, T, H)` is the
maximum number of unlabeled copies of `T` in an `H`-free graph on `n` vertices.
Extending Erdős's pentagon conjecture (`ex(n, C₅, C₃) ≤ (n / 5)⁵`, proved via
flag algebras by Grzesik 2012 and Hatami–Hladký–Král'–Norine–Razborov 2013) and
strengthening Grzesik–Kielak (2022) (which forbade all shorter odd cycles
`C₃, C₅, …, C_{k-2}`), Csongor Beke and Oliver Janzer (2024) proved that for every
odd integer `k ≥ 7`, there exists `n₀` such that for all `n ≥ n₀`, a `C_{k-2}`-free
graph on `n` vertices maximizes the number of `k`-cycles if and only if it is a
balanced blow-up of `C_k`.

Two subtleties noted in the paper are reflected directly in the statement:
- **Non-uniqueness up to isomorphism:** Footnote 1 notes that the balanced blow-up
  is not necessarily unique; e.g., for `n ≢ 0, ±1 (mod k)`, some cyclic
  placements of the larger parts yield non-isomorphic balanced blow-ups of `C_k`,
  all of which are `C_{k-2}`-free and contain the exact same number
  `∏ i : Fin k, (n + i.val) / k` of `k`-cycles (at most `(n / k)^k` by AM-GM).
  Accordingly, `IsBalancedCycleBlowup` is defined via an existential vertex
  partition `f : Fin n → Fin k` rather than isomorphism to a single canonical
  blow-up.
- **Necessity of `n ≥ n₀` (Proposition 3.1):** For every odd `k ≥ 7` and every
  `k ≤ n ≤ 3(k - 1)/2`, taking a `(k - 1)`-cycle `v₁ … v_{k-1}` and new vertices
  `w₁, …, w_{n-k+1}` with `wᵢ` adjacent to `v_{2i-1}, v_{2i}, v_{2i+1}` (indices
  mod `k - 1`) gives a `C_{k-2}`-free graph with `(n - k + 1) · 2^{n - k + 1}`
  copies of `C_k`, strictly exceeding the `2^{n - k}` copies in a balanced blow-up
  of `C_k`.

Reference: C. Beke and O. Janzer, *On the Generalized Turán Problem for Odd Cycles*,
SIAM J. Discrete Math. 38 (2024), no. 3, 2416–2428 (doi:10.1137/24M1632632,
arXiv:2309.13027), Theorem 1.1, footnote 1, and Proposition 3.1.
-/

set_option autoImplicit false

namespace LeanEval.Combinatorics.BekeJanzerOddCycles

/-- A simple graph `G` on `Fin n` is a balanced blow-up of the `k`-cycle `C_k` if its
vertex set partitions into `k` independent sets (the fibers of `f : Fin n → Fin k`)
whose cardinalities pairwise differ by at most `1`, with edges between two vertices
if and only if their parts are adjacent in `SimpleGraph.cycleGraph k`. -/
def IsBalancedCycleBlowup {n : ℕ} (G : SimpleGraph (Fin n)) (k : ℕ) : Prop :=
  ∃ f : Fin n → Fin k,
    (∀ i j : Fin k,
      (Finset.univ.filter fun v : Fin n => f v = i).card ≤
        (Finset.univ.filter fun v : Fin n => f v = j).card + 1) ∧
    ∀ u v : Fin n, G.Adj u v ↔ (SimpleGraph.cycleGraph k).Adj (f u) (f v)

/-- **Beke–Janzer theorem on odd cycles** (Theorem 1.1): for every odd integer `k ≥ 7`,
there exists `n₀ : ℕ` such that for every `n ≥ n₀` and every simple graph `G` on `Fin n`,
`G` is `C_{k-2}`-free and maximizes the number of unlabeled copies of `C_k` among all
`C_{k-2}`-free simple graphs on `Fin n` if and only if `G` is a balanced blow-up of `C_k`. -/
@[eval_problem]
theorem beke_janzer_odd_cycles (k : ℕ) (hk_odd : Odd k) (hk : 7 ≤ k) :
    ∃ n₀ : ℕ, ∀ n ≥ n₀, ∀ G : SimpleGraph (Fin n),
      ((SimpleGraph.cycleGraph (k - 2)).Free G ∧
        ∀ H : SimpleGraph (Fin n),
          (SimpleGraph.cycleGraph (k - 2)).Free H →
          H.copyCount (SimpleGraph.cycleGraph k) ≤ G.copyCount (SimpleGraph.cycleGraph k)) ↔
      IsBalancedCycleBlowup G k := by
  sorry

end LeanEval.Combinatorics.BekeJanzerOddCycles
