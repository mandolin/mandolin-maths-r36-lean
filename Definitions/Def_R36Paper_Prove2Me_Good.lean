import Mathlib.Combinatorics.SimpleGraph.Clique

open SimpleGraph Finset

namespace R36Paper.Prove2Me

variable {V : Type*} [Fintype V] [DecidableEq V] {G : SimpleGraph V} [DecidableRel G.Adj]

structure Good (G : SimpleGraph V) : Prop where
  tri : ∀ {a b c : V}, G.Adj a b → G.Adj a c → ¬ G.Adj b c
  ind : ∀ S : Finset V, (∀ a ∈ S, ∀ b ∈ S, ¬ G.Adj a b) → S.card ≤ 5

end R36Paper.Prove2Me
