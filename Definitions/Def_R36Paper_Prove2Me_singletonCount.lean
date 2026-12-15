import Mathlib.Data.Nat.Basic

namespace R36Paper.Prove2Me

def singletonCount (p q : ℕ) : ℕ :=
  (if p = 1 then 1 else 0) + (if q = 1 then 1 else 0)

end R36Paper.Prove2Me
