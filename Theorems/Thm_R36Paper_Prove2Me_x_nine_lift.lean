import Mathlib.Combinatorics.SimpleGraph.Clique
import Definitions.Def_R36Paper_Prove2Me_Good

open SimpleGraph Finset

namespace R36Paper.Prove2Me

variable {V : Type*} [Fintype V] [DecidableEq V] {G : SimpleGraph V} [DecidableRel G.Adj]

theorem x_nine_lift (h : Good G) (B H : Finset V) (d : V)
    (hB : B.card = 3) (hH : H.card = 5) (hBH : Disjoint B H)
    (hBI : ∀ a ∈ B, ∀ b ∈ B, ¬ G.Adj a b)
    (hHNo3 : ∀ I ⊆ H, (∀ a ∈ I, ∀ b ∈ I, ¬ G.Adj a b) → I.card ≤ 2) :
    ∃ I ⊆ B ∪ H, I.card = 4 ∧ ∀ a ∈ I, ∀ b ∈ I, ¬ G.Adj a b := by
  sorry

end R36Paper.Prove2Me
