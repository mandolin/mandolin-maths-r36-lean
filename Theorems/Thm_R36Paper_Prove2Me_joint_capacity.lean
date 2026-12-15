import Mathlib.Algebra.BigOperators.Group.Finset.Basic
import Mathlib.Algebra.Group.Nat.Defs
import Definitions.Def_R36Paper_Prove2Me_singletonCount

open Finset
open scoped BigOperators

namespace R36Paper.Prove2Me

theorem joint_capacity {W : Type*} (L : Finset W) (p q : W → ℕ)
    (hp : (L.filter (fun s => p s = 1)).card ≤ 4)
    (hq : (L.filter (fun s => q s = 1)).card ≤ 4) :
    ∑ s ∈ L, singletonCount (p s) (q s) ≤ 8 := by
  sorry

end R36Paper.Prove2Me
