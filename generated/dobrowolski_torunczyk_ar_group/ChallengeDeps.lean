import Mathlib

namespace LeanEval
namespace Topology

/-!
# The Dobrowolski–Toruńczyk Theorem on Polish AR Topological Groups

Tadeusz Dobrowolski and Henryk Toruńczyk (1981, *Separable complete ANRs
admitting a group structure are Hilbert manifolds*, *Topology Appl.* 12,
229–232) proved that every non-locally-compact Polish topological group that is
an absolute neighborhood retract is an $\ell^2$-manifold. The absolute retract
case formalized here follows (a contractible $\ell^2$-manifold is homeomorphic to
$\ell^2$): every non-locally-compact Polish topological group that is an
absolute retract for metrizable spaces is homeomorphic to the real separable
Hilbert space $\ell^2(\mathbb{N}, \mathbb{R})$ (vastly
generalizing the Anderson–Kadec theorem that all infinite-dimensional separable
Fréchet spaces are homeomorphic to $\ell^2$).
-/

namespace DobrowolskiTorunczykArGroup

/-- The real separable Hilbert space $\ell^2(\mathbb{N}, \mathbb{R})$. -/
abbrev Ell2Real : Type := lp (fun _ : ℕ ↦ ℝ) 2

/-- A topological space $X$ is an *absolute retract for metrizable spaces* if
$X$ is metrizable and every closed embedding of $X$ into a metrizable space $Z$
admits a continuous retraction $r : Z \to X$. -/
def IsAbsoluteRetract (X : Type) [TopologicalSpace X] : Prop :=
  TopologicalSpace.MetrizableSpace X ∧
    ∀ (Z : Type) [TopologicalSpace Z] [TopologicalSpace.MetrizableSpace Z] (e : X → Z),
      _root_.Topology.IsClosedEmbedding e → ∃ r : C(Z, X), ∀ x : X, r (e x) = x

end DobrowolskiTorunczykArGroup



end Topology
end LeanEval
