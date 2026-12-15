import Mathlib.Combinatorics.SimpleGraph.Clique
import Definitions.Def_R36Paper_Prove2Me_blockLabel

open SimpleGraph Finset

namespace R36Paper.Prove2Me

variable {V : Type*} [Fintype V] [DecidableEq V] {G : SimpleGraph V} [DecidableRel G.Adj]

structure XSparse (G : SimpleGraph V) [DecidableRel G.Adj] (L : Finset V) where
  p : V
  q : V
  H : Finset V
  pL : p ∈ L
  qL : q ∈ L
  pqne : p ≠ q
  pq : G.Adj p q
  Hsub : H ⊆ L
  Hcard : H.card = 5
  pHnot : p ∉ H
  qHnot : q ∉ H
  cover : insert p (insert q H) = L
  pHblack : ∀ s ∈ H, ¬ G.Adj p s
  qHblack : ∀ s ∈ H, ¬ G.Adj q s
  pDeg : (blockLabel G L p).card = 1
  qDeg : (blockLabel G L q).card = 1
  HnoThree : ∀ I ⊆ H, (∀ a ∈ I, ∀ b ∈ I, ¬ G.Adj a b) → I.card ≤ 2
  HtwoRegular : ∀ s ∈ H, (blockLabel G H s).card = 2

end R36Paper.Prove2Me
