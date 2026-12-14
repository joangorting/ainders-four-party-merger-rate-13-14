import Blocks

/-! Restate the target using only upstream tensors, restriction, reals and natural numbers.
The proof has to match this separately spelled-out type by definitional equality. -/

noncomputable section
namespace RateTarget
open OAI.Computability.VPVNP.WireTensor
universe u

def operational {k : Type u} [Field k] (A B : Tensor.{u,0,0} k (Fin 4)) : ℝ :=
  sSup {z : ℝ | ∃ n m : ℕ, 0 < n ∧
    Restricts (tensorPowerFin n A) (tensorPowerFin m B) ∧ z = (m : ℝ) / n}

theorem equations_7_19_and_7_20 (k : Type u) [Field k] (q : ℕ) (hq : 2 ≤ q) :
    let E (i j : Fin 4) (d : ℕ) := wire (k := k) i j (Fin d)
    let X := tensorProduct (E 0 1 q) (E 2 3 q)
    let Y := tensorProduct (E 0 3 q) (E 1 2 q)
    let Z := tensorProduct (E 0 2 q) (E 1 3 q)
    let block A B C := tensorProduct (tensorProduct A B) C
    let U := directSum (directSum (block X X Y) (block Y Y Z)) (block Z Z X)
    let V := directSum (directSum (block X Y Y) (block Y Z Z)) (block Z X X)
    let G := block (E 0 1 2) (E 1 2 3) (E 2 3 5)
    let L := (5 : ℝ) / 4 ^ ((4 : ℝ) / 5)
    let B := 13/14 + Real.log L / (14 * Real.log (3*(q : ℝ)^6))
    let D := 13/14 + Real.log (2*L) / (14 * Real.log (90*(q : ℝ)^6))
    B ≤ operational U V ∧ B ≤ operational V U ∧
    D ≤ operational (tensorProduct U G) (tensorProduct V G) ∧
    D ≤ operational (tensorProduct V G) (tensorProduct U G) :=
  CJ1Rate.corollary_7_5 k q hq

end RateTarget
#print axioms RateTarget.equations_7_19_and_7_20
