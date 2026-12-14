import Threshold

/-! The target expands the tensors, rates, powers and bounds using upstream operations.
`check` takes `OAI.Hierarchy.HasSpectralFlat k 2`. UnconditionalUpperClose.lean
supplies this premise with `OAI.Hierarchy.HasSpectralFlat.plane k`. -/
noncomputable section
namespace SharpTarget
open OAI.Computability.VPVNP.WireTensor Filter
open scoped Topology
universe u

def Result (k : Type u) [Field k] : Prop :=
  let E (i j : Fin 4) (m : ℕ) := wire (k := k) i j (Fin m)
  let X q := tensorProduct (E 0 1 q) (E 2 3 q)
  let Y q := tensorProduct (E 0 3 q) (E 1 2 q)
  let Z q := tensorProduct (E 0 2 q) (E 1 3 q)
  let triple a b c := tensorProduct (tensorProduct a b) c
  let sum a b c := directSum (directSum a b) c
  let U q := sum (triple (X q) (X q) (Y q)) (triple (Y q) (Y q) (Z q)) (triple (Z q) (Z q) (X q))
  let V q := sum (triple (X q) (Y q) (Y q)) (triple (Y q) (Z q) (Z q)) (triple (Z q) (X q) (X q))
  let G := triple (E 0 1 2) (E 1 2 3) (E 2 3 5)
  let R (S T : Tensor.{u,0,0} k (Fin 4)) := sSup {z : ℝ | ∃ n m : ℕ, 0 < n ∧
    Restricts (tensorPowerFin n S) (tensorPowerFin m T) ∧ z = (m:ℝ) / n}
  let Uc q := tensorProduct (U q) G
  let Vc q := tensorProduct (V q) G
  let cap (q g : ℝ) := Real.log (g*(q^((20:ℝ)/7) + 2*q^((26:ℝ)/7))) /
      Real.log (g*(2*q^((22:ℝ)/7) + q^4))
  let f := (10:ℝ)^((3:ℝ)/7) * (3:ℝ)^((4:ℝ)/7)
  let r := (10:ℝ)^((4:ℝ)/7) * (3:ℝ)^((3:ℝ)/7)
  let step (q n d : ℕ) (S T : ℕ → Tensor.{u,0,0} k (Fin 4)) :=
    Restricts (tensorPowerFin (14*n) (S q)) (tensorPowerFin (13*n+d) (T q))
  (∀ q : ℕ, 2 ≤ q →
    R (U q) (V q) ≤ cap q 1 ∧ R (V q) (U q) ≤ cap q 1 ∧ cap q 1 < 1 ∧
    R (Uc q) (Vc q) ≤ cap q f ∧ cap q f < 1 ∧
    R (Vc q) (Uc q) ≤ cap q r ∧ cap q r < 1 ∧
    (1 ≤ f ∧ f ≤ 30) ∧ (1 ≤ r ∧ r ≤ 30)) ∧
  (Tendsto (fun q => R (U q) (V q)) atTop (𝓝 (13/14)) ∧
   Tendsto (fun q => R (V q) (U q)) atTop (𝓝 (13/14)) ∧
   Tendsto (fun q => R (Uc q) (Vc q)) atTop (𝓝 (13/14)) ∧
   Tendsto (fun q => R (Vc q) (Uc q)) atTop (𝓝 (13/14))) ∧
  (∀ q n : ℕ, 2 ≤ q → 0 < n → ∀ d : ℕ,
    (step q n d U V ∨ step q n d V U → q^(4*d) < 16384^n) ∧
    (step q n d Uc Vc ∨ step q n d Vc Uc → q^(4*d) < 98304^n))

theorem check (k : Type u) [Field k] (h : OAI.Hierarchy.HasSpectralFlat k 2) : Result k :=
  ⟨fun _ hq => RectangleRate.upper_bounds h hq, RectangleRate.limits h,
    fun _ _ hq hn d => RectangleRate.block_thresholds h hq hn d⟩

end SharpTarget
#print axioms SharpTarget.check
