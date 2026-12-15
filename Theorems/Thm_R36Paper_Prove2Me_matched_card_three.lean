import Mathlib.Combinatorics.SimpleGraph.Clique
import Definitions.Def_R36Paper_Prove2Me_Good

open SimpleGraph Finset

namespace R36Paper.Prove2Me

variable {V : Type*} [Fintype V] [DecidableEq V] {G : SimpleGraph V} [DecidableRel G.Adj]

theorem matched_card_three (h : Good G) (C D : Finset V)
    (hC : C.card = 4) (hD : D.card = 4) (hCD : Disjoint C D)
    (hiC : ∀ a ∈ C, ∀ b ∈ C, ¬ G.Adj a b)
    (hiD : ∀ a ∈ D, ∀ b ∈ D, ¬ G.Adj a b)
    (z : V) (hz : z ∈ D) (hzC : ∀ c ∈ C, ¬ G.Adj c z) :
    (D.filter (fun d => ¬ (∀ c ∈ C, ¬ G.Adj c d))).card = 3 := by
  sorry

end R36Paper.Prove2Me
