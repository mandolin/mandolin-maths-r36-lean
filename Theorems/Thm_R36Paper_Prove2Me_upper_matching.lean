import Mathlib.Combinatorics.SimpleGraph.Clique

open SimpleGraph Finset

namespace R36Paper.Prove2Me

theorem upper_matching : ∀ G : SimpleGraph (Fin 18), ¬ G.CliqueFree 3 ∨ ¬ Gᶜ.CliqueFree 6 := by
  sorry

end R36Paper.Prove2Me
