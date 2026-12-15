import Mathlib.Combinatorics.SimpleGraph.Clique
import Definitions.Def_R36Paper_Prove2Me_Good

open SimpleGraph Finset

namespace R36Paper.Prove2Me

variable {V : Type*} [Fintype V] [DecidableEq V] {G : SimpleGraph V} [DecidableRel G.Adj]

theorem matching_transversal (h : Good G) (c d : Fin 3 → V)
    (hc : Function.Injective c) (hd : Function.Injective d)
    (hcd : ∀ i j, c i ≠ d j)
    (hcc : ∀ i j, ¬ G.Adj (c i) (c j))
    (hdd : ∀ i j, ¬ G.Adj (d i) (d j))
    (hcross : ∀ i j, i ≠ j → ¬ G.Adj (c i) (d j))
    (hmatch : ∀ i, G.Adj (c i) (d i)) (w : V) :
    ∃ S : Finset V, S.card = 3 ∧
      (∀ x ∈ S, ∀ y ∈ S, ¬ G.Adj x y) ∧
      (∀ x ∈ S, ¬ G.Adj w x) ∧
      (∀ x ∈ S, (∃ i, x = c i) ∨ (∃ i, x = d i)) := by
  sorry

end R36Paper.Prove2Me
