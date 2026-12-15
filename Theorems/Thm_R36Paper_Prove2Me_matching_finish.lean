import Mathlib.Combinatorics.SimpleGraph.Clique
import Definitions.Def_R36Paper_Prove2Me_Good

open SimpleGraph Finset

namespace R36Paper.Prove2Me

variable {V : Type*} [Fintype V] [DecidableEq V] {G : SimpleGraph V} [DecidableRel G.Adj]

theorem matching_finish (h : Good G) (c d : Fin 3 → V)
    (hc : Function.Injective c) (hd : Function.Injective d)
    (hcd : ∀ i j, c i ≠ d j)
    (hcc : ∀ i j, ¬ G.Adj (c i) (c j))
    (hdd : ∀ i j, ¬ G.Adj (d i) (d j))
    (hcross : ∀ i j, i ≠ j → ¬ G.Adj (c i) (d j))
    (hmatch : ∀ i, G.Adj (c i) (d i))
    (a z v : V) (T : Finset V) (hT : T.card = 4)
    (ha : a ∉ T) (hv : v ∉ T) (haz : a ≠ z) (hav : a ≠ v)
    (hvz : G.Adj z v) (hazB : ¬ G.Adj a z) (havB : ¬ G.Adj a v)
    (haT : ∀ w ∈ T, ¬ G.Adj a w)
    (haC : ∀ i, a ≠ c i ∧ a ≠ d i ∧ ¬ G.Adj a (c i) ∧ ¬ G.Adj a (d i))
    (hzC : ∀ i, z ≠ c i ∧ z ≠ d i ∧ ¬ G.Adj z (c i) ∧ ¬ G.Adj z (d i))
    (hsep : ∀ w ∈ T, w ≠ z ∧ ∀ i, w ≠ c i ∧ w ≠ d i) : False := by
  sorry

end R36Paper.Prove2Me
