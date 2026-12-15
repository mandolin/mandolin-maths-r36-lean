import Mathlib.Combinatorics.SimpleGraph.Clique
import Mathlib.Algebra.BigOperators.Group.Finset.Basic
import Definitions.Def_R36Paper_Prove2Me_Good
import Definitions.Def_R36Paper_Prove2Me_blockLabel
import Definitions.Def_R36Paper_Prove2Me_XSparse

open SimpleGraph Finset
open scoped BigOperators

namespace R36Paper.Prove2Me

variable {V : Type*} [Fintype V] [DecidableEq V] {G : SimpleGraph V} [DecidableRel G.Adj]

theorem x_sparse_structure_of_degree_sum (h : Good G) (L : Finset V)
    (hL : L.card = 7)
    (hNo4 : ∀ I ⊆ L, (∀ a ∈ I, ∀ b ∈ I, ¬ G.Adj a b) → I.card ≤ 3)
    (hsum : (∑ s ∈ L, (blockLabel G L s).card) ≤ 12) :
    Nonempty (XSparse G L) := by
  sorry

end R36Paper.Prove2Me
