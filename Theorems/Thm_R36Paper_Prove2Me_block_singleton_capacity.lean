import Mathlib.Combinatorics.SimpleGraph.Clique
import Definitions.Def_R36Paper_Prove2Me_Good
import Definitions.Def_R36Paper_Prove2Me_blockLabel

open SimpleGraph Finset

namespace R36Paper.Prove2Me

variable {V : Type*} [Fintype V] [DecidableEq V] {G : SimpleGraph V} [DecidableRel G.Adj]

theorem block_singleton_capacity (h : Good G) (B L : Finset V)
    (hB : B.card = 4) (hBI : ∀ x ∈ B, ∀ y ∈ B, ¬ G.Adj x y)
    (hLB : Disjoint L B) (z : V) (hzB : z ∉ B) (hzL : z ∉ L)
    (hzBblack : ∀ b ∈ B, ¬ G.Adj z b)
    (hzLblack : ∀ s ∈ L, ¬ G.Adj s z) :
    (L.filter (fun s => (blockLabel G B s).card = 1)).card ≤ 4 := by
  sorry

end R36Paper.Prove2Me
