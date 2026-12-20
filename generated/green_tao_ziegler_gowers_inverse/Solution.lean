import ChallengeDeps
import Submission

open LeanEval.Combinatorics
open scoped BigOperators ComplexConjugate ContDiff Manifold

theorem green_tao_ziegler_gowers_inverse {s : ℕ} (hs : 1 ≤ s) {δ : ℝ} (hδ : 0 < δ) :
    ∃ (K : ℕ) (c : ℝ)
      (d : Fin K → ℕ)
      (G : Fin K → Type)
      (_ : ∀ m, Group (G m))
      (_ : ∀ m, MetricSpace (G m))
      (_ : ∀ m, ChartedSpace (EuclideanSpace ℝ (Fin (d m))) (G m))
      (_ : ∀ m, LieGroup 𝓘(ℝ, EuclideanSpace ℝ (Fin (d m))) ∞ (G m))
      (_ : ∀ m, SimplyConnectedSpace (G m))
      (Γ : ∀ m, Subgroup (G m))
      (F : ∀ m, ℕ → Subgroup (G m)),
      0 < c ∧
      (∀ m (x y z : G m), dist (x * z) (y * z) = dist x y) ∧
      (∀ m, DiscreteTopology (Γ m) ∧ CompactSpace (G m ⧸ Γ m)) ∧
      (∀ m, GreenTaoZiegler.IsDegreeFiltration s (F m) ∧
        ∀ i, CompactSpace (F m i ⧸ (Γ m).subgroupOf (F m i))) ∧
      ∀ (N : ℕ), 1 ≤ N → ∀ (f : ℕ → ℂ),
        (∀ n ∈ Finset.Icc 1 N, ‖f n‖ ≤ 1) →
        δ ≤ GreenTaoZiegler.intervalGowersNorm (s + 1) N f →
        ∃ (m : Fin K) (g : ℤ → G m) (Φ : G m ⧸ Γ m → ℂ),
          GreenTaoZiegler.IsPolySeq (F m) g ∧
          (∀ p, ‖Φ p‖ ≤ 1) ∧
          (∀ p q, dist (Φ p) (Φ q) ≤ GreenTaoZiegler.cosetDist (Γ m) p q) ∧
          c ≤ ‖((N : ℂ)⁻¹) * ∑ n ∈ Finset.Icc 1 N,
            f n * conj (Φ (g n : G m ⧸ Γ m))‖ := by
  exact Submission.green_tao_ziegler_gowers_inverse hs hδ
