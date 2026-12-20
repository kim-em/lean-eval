import Mathlib.Dynamics.SymbolicDynamics.Basic
import Mathlib.Geometry.Manifold.Diffeomorph
import Mathlib.Probability.ProductMeasure
import TauCeti.Dynamics.Entropy.Pressure.Equilibrium.Basic
import TauCeti.Dynamics.Ergodic.IsomorphicModNull
import TauCeti.Dynamics.TopologicalMixing
import EvalTools.Markers

/-!
# Measures of maximal entropy for surface diffeomorphisms

We formalise the Main Theorem of J. Buzzi, S. Crovisier and O. Sarig, *Measures of maximal entropy
for surface diffeomorphisms*, Ann. of Math. 195 (2) (2022), 421–508,
https://doi.org/10.4007/annals.2022.195.2.2 (arXiv:1811.02240), §1.1.

**Main Theorem.** Let `f` be a `C^∞` diffeomorphism of a closed surface with `h_top(f) > 0`.
* The number of ergodic measures of maximal entropy of `f` is finite.
* When `f` is topologically transitive, it has a unique measure of maximal entropy.
* When `f` is topologically mixing, its unique measure of maximal entropy is isomorphic to a
  Bernoulli scheme.

## Conventions

* A closed surface is a compact smooth manifold `X` without boundary modelled on
  `EuclideanSpace ℝ (Fin 2)`. It carries a compatible metric, used only through the uniform
  structure in the topological entropy; on a compact space this uniform structure is determined
  by the topology. The `σ`-algebra is the Borel one.
* Topological entropy is Mathlib's `Dynamics.coverEntropy f univ`. A measure of maximal entropy is
  Tau Ceti's `TauCeti.IsMeasureOfMaximalEntropy`: an invariant probability whose Kolmogorov–Sinai
  entropy `TauCeti.measureEntropy` equals the topological entropy.
* Topological transitivity is the paper's definition: some point has dense forward orbit and
  dense backward orbit.
* Topological mixing is Tau Ceti's `TauCeti.IsTopologicallyMixing`: for nonempty open `U`, `V`,
  `f^[n] '' U ∩ V` is nonempty for all large `n`.
* A Bernoulli scheme is the two-sided shift on `ℤ → A`, for a finite or countably infinite
  alphabet `A`, with the product of copies of a probability law on `A`. Isomorphism is Tau Ceti's
  isomorphism mod 0, `TauCeti.IsIsomorphicModNull`.
-/

open Dynamics Function MeasureTheory Set TauCeti
open scoped ContDiff Manifold

namespace BuzziCrovisierSarig

universe u

/-- The model space of a surface. -/
abbrev SurfaceModel := EuclideanSpace ℝ (Fin 2)

/-- The system `T` on `(X, μ)` is isomorphic mod 0 to a Bernoulli scheme: the two-sided shift on
`ℤ → A` with the product of copies of a probability law `p` on a countable alphabet `A`. -/
def IsBernoulli {X : Type u} [MeasurableSpace X] (T : X → X) (μ : Measure X) : Prop :=
  ∃ (A : Type u) (_ : Countable A),
    letI : MeasurableSpace A := ⊤
    ∃ p : ProbabilityMeasure A,
      IsIsomorphicModNull T μ (SymbolicDynamics.FullShift.shift (1 : ℤ) : (ℤ → A) → (ℤ → A))
        (Measure.infinitePi fun _ : ℤ ↦ (p : Measure A))

/-- **Buzzi–Crovisier–Sarig, Main Theorem.** Let `f` be a `C^∞` diffeomorphism of a closed
surface `X` with positive topological entropy. Then `f` has finitely many ergodic measures of
maximal entropy. If some point has dense forward and backward orbits, `f` has exactly one measure
of maximal entropy. If `f` is topologically mixing, it has exactly one measure of maximal entropy,
and that measure is isomorphic mod 0 to a Bernoulli scheme. -/
@[eval_problem]
theorem measures_of_maximal_entropy {X : Type u} [MetricSpace X] [CompactSpace X]
    [MeasurableSpace X] [BorelSpace X] [ChartedSpace SurfaceModel X]
    [IsManifold 𝓘(ℝ, SurfaceModel) ∞ X]
    (f : X ≃ₘ^∞⟮𝓘(ℝ, SurfaceModel), 𝓘(ℝ, SurfaceModel)⟯ X)
    (hpos : 0 < coverEntropy (f : X → X) univ) :
    {μ : ProbabilityMeasure X | Ergodic (f : X → X) (μ : Measure X) ∧
      IsMeasureOfMaximalEntropy (f : X → X) μ}.Finite ∧
    ((∃ x : X, DenseRange (fun n : ℕ ↦ (f : X → X)^[n] x) ∧
      DenseRange (fun n : ℕ ↦ (f.symm : X → X)^[n] x)) →
        ∃! μ : ProbabilityMeasure X, IsMeasureOfMaximalEntropy (f : X → X) μ) ∧
    (IsTopologicallyMixing (f : X → X) →
      ∃ μ : ProbabilityMeasure X, IsMeasureOfMaximalEntropy (f : X → X) μ ∧
        (∀ ν : ProbabilityMeasure X, IsMeasureOfMaximalEntropy (f : X → X) ν → ν = μ) ∧
        IsBernoulli (f : X → X) (μ : Measure X)) := by
  sorry

end BuzziCrovisierSarig
