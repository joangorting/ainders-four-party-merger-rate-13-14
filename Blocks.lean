import CJ1Rate

/-! A supremum bound implies actual restrictions at all sufficiently large block sizes.
No claim of a computable threshold or a single-block 14-to-13 protocol. -/

noncomputable section
namespace ExactRate
open OAI.Computability.VPVNP WireTensor RestrictionClass
universe u v
variable {k : Type u} [Field k] {J : Type v} [Fintype J] [Nontrivial J]
variable {S T : Tensor.{u,v,0} k J}

theorem discard (hS : suppliesTwo S) {a b : ℕ} (h : a ≤ b) :
    ofTensor S ^ a ≤ ofTensor S ^ b := by
  have hs : 1 ≤ ofTensor S := by simpa using supply_labels hS 1
  induction b, h using Nat.le_induction with
  | base => exact le_rfl
  | succ n _ ih =>
    have step := orderBounds.mul_mono (ofTensor S ^ n) hs
    rw [mul_one, ← pow_succ] at step
    exact ih.trans step

theorem repeat_block {x y : ℕ} (hr : Restricts (tensorPowerFin x S) (tensorPowerFin y T))
    (l : ℕ) : ofTensor T ^ (y*l) ≤ ofTensor S ^ (x*l) := by
  have hab := (ofTensor_le_iff _ _).mpr hr
  rw [ofTensor_tensorPowerFin, ofTensor_tensorPowerFin] at hab
  rw [pow_mul, pow_mul]
  induction l with
  | zero => simp
  | succ l ih =>
    rw [pow_succ, pow_succ]
    apply (orderBounds.mul_mono _ hab).trans
    rw [mul_comm _ (ofTensor S ^ x), mul_comm _ (ofTensor S ^ x)]
    exact orderBounds.mul_mono _ ih

/-- Beyond x*y repetitions, the strict integer gap absorbs the remainder. -/
theorem eventual (hS : suppliesTwo S) (hT : suppliesTwo T) {p r : ℕ} (hr : 0 < r)
    (h : (p : ℝ) / r < rate S T) :
    ∃ N : ℕ, ∀ n : ℕ, N ≤ n →
      Restricts (tensorPowerFin (r*n) S) (tensorPowerFin (p*n+1) T) := by
  obtain ⟨_,⟨x,y,hx,hrxy,rfl⟩,hxy⟩ :=
    exists_lt_of_lt_csSup (show (ratios S T).Nonempty from ⟨_,zero_mem hS T⟩) h
  rw [div_lt_div_iff₀ (by exact_mod_cast hr) (by exact_mod_cast hx)] at hxy
  have hgap : p*x < y*r := by exact_mod_cast hxy
  refine ⟨x*y, fun n hn => (ofTensor_le_iff _ _).mp ?_⟩
  let l := r*n/x
  have hb : r*n < x*(l+1) := Nat.lt_mul_div_succ _ hx
  have hy : 0 < y := Nat.pos_of_mul_pos_right (Nat.zero_lt_of_lt hgap)
  have hc : p*n < y*l := by
    apply Nat.lt_of_mul_lt_mul_left (a := x)
    have h₁ := Nat.mul_le_mul_right n (Nat.succ_le_of_lt hgap)
    have h₂ := Nat.mul_lt_mul_of_pos_left hb hy
    nlinarith only [h₁,h₂,hn]
  rw [ofTensor_tensorPowerFin, ofTensor_tensorPowerFin]
  exact (discard hT (Nat.succ_le_of_lt hc)).trans
    ((repeat_block hrxy l).trans (discard hS (Nat.mul_div_le (r*n) x)))

end ExactRate

namespace CJ1Rate
open OAI.Computability.VPVNP WireTensor RestrictionClass ExactRate
universe u
variable (k : Type u) [Field k]

theorem strict_lower_2_8 (q : ℕ) (hq : 2 ≤ q) :
    13/14 < rate (U k q) (V k q) ∧ 13/14 < rate (V k q) (U k q) ∧
    13/14 < rate (U' k q) (V' k q) ∧ 13/14 < rate (V' k q) (U' k q) := by
  have hq1 : (1 : ℝ) ≤ q := by exact_mod_cast (show 1 ≤ q by omega)
  have hq6 : (1 : ℝ) ≤ (q : ℝ)^6 := one_le_pow₀ hq1
  have hL := CrownJewel1.lambdaConst_eq_and_gt_one.2
  have h₁ : 13/14 < basicBound q := by
    unfold basicBound
    exact lt_add_of_pos_right _ (div_pos (Real.log_pos hL)
      (mul_pos (by norm_num) (Real.log_pos (by linarith))))
  have h₂ : 13/14 < primedBound q := by
    unfold primedBound
    exact lt_add_of_pos_right _ (div_pos (Real.log_pos (by linarith))
      (mul_pos (by norm_num) (Real.log_pos (by linarith))))
  obtain ⟨hu,hv,hu',hv'⟩ := corollary_7_5 k q hq
  exact ⟨h₁.trans_le hu,h₁.trans_le hv,h₂.trans_le hu',h₂.trans_le hv'⟩

/-- A common threshold for all four directions at each fixed field and q. -/
theorem simultaneous (q : ℕ) (hq : 2 ≤ q) :
    ∃ N : ℕ, ∀ n : ℕ, N ≤ n →
      Restricts (tensorPowerFin (14*n) (U k q)) (tensorPowerFin (13*n+1) (V k q)) ∧
      Restricts (tensorPowerFin (14*n) (V k q)) (tensorPowerFin (13*n+1) (U k q)) ∧
      Restricts (tensorPowerFin (14*n) (U' k q)) (tensorPowerFin (13*n+1) (V' k q)) ∧
      Restricts (tensorPowerFin (14*n) (V' k q)) (tensorPowerFin (13*n+1) (U' k q)) := by
  obtain ⟨hu,hv⟩ := tensor_bounds k hq
  obtain ⟨a,b,c,d⟩ := strict_lower_2_8 k q hq
  have step (S T : Four k) (hs : suppliesTwo S) (ht : suppliesTwo T) (h : 13/14 < rate S T) :=
    eventual (p := 13) (r := 14) hs ht (by decide) (by norm_num; exact h)
  obtain ⟨A,hA⟩ := step _ _ hu.two hv.two a
  obtain ⟨B,hB⟩ := step _ _ hv.two hu.two b
  obtain ⟨C,hC⟩ := step _ _ (with_chain _ hu.two) (with_chain _ hv.two) c
  obtain ⟨D,hD⟩ := step _ _ (with_chain _ hv.two) (with_chain _ hu.two) d
  exact ⟨max (max A B) (max C D), fun n hn =>
    ⟨hA n (by omega), hB n (by omega), hC n (by omega), hD n (by omega)⟩⟩
end CJ1Rate

#print axioms ExactRate.discard
#print axioms ExactRate.repeat_block
#print axioms ExactRate.eventual
#print axioms CJ1Rate.strict_lower_2_8
#print axioms CJ1Rate.simultaneous
