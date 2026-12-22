import Mathlib.Combinatorics.Digraph.Basic
import Mathlib.Combinatorics.SimpleGraph.Basic
import Mathlib.Topology.UnitInterval
import Mathlib.Topology.ContinuousMap.Basic

def HasPlaneDrawing {V : Type} (U : SimpleGraph V) : Prop :=
  ∃ (p : V → ℝ × ℝ) (a : U.edgeSet → C(unitInterval, ℝ × ℝ)),
    Function.Injective p ∧
    (∀ e, Function.Injective (a e)) ∧
    (∀ e, Sym2.map p e.val = s(a e 0, a e 1)) ∧
    (∀ e (t : unitInterval), 0 < t → t < 1 → ∀ v, a e t ≠ p v) ∧
    (∀ e f, e ≠ f → ∀ t u : unitInterval,
      0 < t → t < 1 → 0 < u → u < 1 → a e t ≠ a f u)

def AcyclicClass {V : Type} (D : Digraph V) (S : Set V) : Prop :=
  ∀ x : S, ¬ Relation.TransGen (fun u v : S => D.Adj u.val v.val) x x

def wishpool_target_prop : Prop :=
  ∀ (V : Type) [Fintype V] (D : Digraph V),
    (∀ x y, D.Adj x y → ¬ D.Adj y x) →
    HasPlaneDrawing (SimpleGraph.fromRel D.Adj) →
    ∃ c : V → Fin 2, ∀ i, AcyclicClass D {x | c x = i}
