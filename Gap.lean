import Upper

/-! A sharper finite upper envelope and the limit. The strict comparison
A² < 4 q^(24/7) B replaces 14 log 3 by 14 log 2 in the bound on 14 log A − 13 log B. -/
noncomputable section
namespace RectangleRate
open OAI.Computability.VPVNP.WireTensor
open ExactRate CJ1Rate Filter
open scoped Topology
universe u
variable {k : Type u} [Field k] {q : ℕ}

theorem square_bound (hq : 2 ≤ q) :
    A q ^ 2 < 4 * (q:ℝ)^((24:ℝ)/7) * B q := by
  have h : 1 < (q:ℝ) := by exact_mod_cast (show 1 < q by omega)
  have p := zero_lt_one.trans h
  have hs : (q:ℝ)^((40:ℝ)/7) < (q:ℝ)^((46:ℝ)/7) :=
    Real.rpow_lt_rpow_of_exponent_lt h (by norm_num)
  have hpos := Real.rpow_pos_of_pos p ((46:ℝ)/7)
  unfold A B
  rw [← Real.rpow_natCast (q:ℝ) 4, add_sq, mul_pow, sq, sq ((q:ℝ)^((26:ℝ)/7)),
    mul_assoc 2, mul_left_comm _ (2:ℝ), mul_add, mul_assoc 4 _ (2*_),
    mul_left_comm ((q:ℝ)^((24:ℝ)/7)) 2, mul_assoc 4]
  simp only [← Real.rpow_add p]
  norm_num
  linarith

theorem log_gap (hq : 2 ≤ q) :
    14 * Real.log (A q) < 13 * Real.log (B q) + 14 * Real.log 2 ∧
    4 * Real.log q ≤ Real.log (B q) := by
  have p : 0 < (q:ℝ) := by exact_mod_cast (show 0 < q by omega)
  have a : 0 < A q := by unfold A; positivity
  have b : 0 < B q := by unfold B; positivity
  have h := Real.log_lt_log (pow_pos a _) (square_bound hq)
  have u := Real.log_le_log (pow_pos p 4)
    (show (q:ℝ)^4 ≤ B q by unfold B; exact le_add_of_nonneg_left (by positivity))
  rw [Real.log_pow] at u
  rw [Real.log_pow, Real.log_mul (by positivity) b.ne',
    Real.log_mul (by norm_num) (by positivity), Real.log_rpow p,
    show (4:ℝ) = 2^2 by norm_num, Real.log_pow] at h
  norm_num at h u
  exact ⟨by linarith,u⟩

def correction (g : ℝ) : ℝ := (14 * Real.log 2 + Real.log g) / 56

theorem cap_gap (hq : 2 ≤ q) {g : ℝ} (hg : 1 ≤ g) :
    (cap q g - 13/14) * Real.log q < correction g := by
  have p : 0 < (q:ℝ) := by exact_mod_cast (show 0 < q by omega)
  have a : 0 < A q := by unfold A; positivity
  have b : 0 < B q := by unfold B; positivity
  have g0 : 0 < g := by linarith
  have hq' := Real.log_pos (show 1 < (q:ℝ) by exact_mod_cast (show 1 < q by omega))
  obtain ⟨s,t⟩ := log_gap hq
  have l := Real.log_nonneg hg
  have den : 0 < Real.log g + Real.log (B q) := by linarith
  have c : 0 < correction g := by
    unfold correction
    linarith [Real.log_pos (show (1:ℝ) < 2 by norm_num)]
  rw [cap, Real.log_mul g0.ne' a.ne', Real.log_mul g0.ne' b.ne',
    div_sub' den.ne', div_mul_eq_mul_div, div_lt_iff₀ den]
  have hi := mul_lt_mul_of_pos_right s hq'
  have hj := mul_le_mul_of_nonneg_left (show 4*Real.log q ≤ Real.log g + Real.log (B q)
    by linarith) c.le
  unfold correction at hj ⊢
  linarith

theorem chain_logs : Real.log forward ≤ Real.log 6 ∧ Real.log reverse ≤ Real.log 6 := by
  have h := Real.log_le_log (by norm_num : (0:ℝ) < 10^4*3^3)
    (show (10:ℝ)^4*3^3 ≤ 6^7 by norm_num)
  rw [Real.log_mul (by norm_num) (by norm_num), Real.log_pow, Real.log_pow, Real.log_pow] at h
  norm_num at h
  have lt := Real.log_lt_log (by norm_num : (0:ℝ) < 3) (by norm_num : (3:ℝ) < 10)
  unfold forward reverse G
  rw [Real.log_mul (by positivity) (by positivity),
    Real.log_mul (by positivity) (by positivity), Real.log_rpow (by norm_num),
    Real.log_rpow (by norm_num), Real.log_rpow (by norm_num), Real.log_rpow (by norm_num)]
  constructor <;> linarith

def small : ℝ := Real.log CrownJewel1.lambdaConst / 182

theorem small_pos : 0 < small :=
  div_pos (Real.log_pos CrownJewel1.lambdaConst_eq_and_gt_one.2) (by norm_num)

theorem low (hq : 2 ≤ q) {r c d : ℝ} (hc : 1 < c) (hc' : c ≤ 90)
    (hd : CrownJewel1.lambdaConst ≤ d)
    (hr : 13/14 + Real.log d / (14 * Real.log (c * (q:ℝ)^6)) ≤ r) :
    small ≤ (r - 13/14) * Real.log q := by
  have h1 : 1 < (q:ℝ) := by exact_mod_cast (show 1 < q by omega)
  have p := zero_lt_one.trans h1
  have h7 : (90:ℝ) ≤ (q:ℝ)^7 := by
    exact (by norm_num : (90:ℝ) ≤ 2^7).trans
      (pow_le_pow_left₀ (by norm_num) (by exact_mod_cast hq) _)
  have h6 := one_le_pow₀ (n := 6) h1.le
  have hprod := one_lt_mul_of_lt_of_le hc h6
  have hd' := Real.log_le_log (zero_lt_one.trans CrownJewel1.lambdaConst_eq_and_gt_one.2) hd
  have hh := Real.log_le_log (zero_lt_one.trans hc) (hc'.trans h7)
  rw [Real.log_pow] at hh
  have lr := Real.log_pos h1
  have hlog := Real.log_pos hprod
  have hmul := le_sub_iff_add_le'.mpr hr
  apply le_trans _ (mul_le_mul_of_nonneg_right hmul lr.le)
  rw [div_mul_eq_mul_div, le_div_iff₀ (mul_pos (by norm_num) hlog),
    Real.log_mul (zero_lt_one.trans hc).ne' (pow_pos p 6).ne', Real.log_pow]
  have hleft := mul_le_mul_of_nonneg_left hh small_pos.le
  have hright := mul_le_mul_of_nonneg_right hd' lr.le
  unfold small at hleft ⊢
  norm_num at hleft ⊢
  linarith

def window (q : ℕ) (g r : ℝ) : Prop :=
  r < 1 ∧ small ≤ (r - 13/14) * Real.log q ∧ (r - 13/14) * Real.log q < correction g

theorem finite (hp : OAI.Hierarchy.HasSpectralFlat k 2) (hq : 2 ≤ q) :
    window q 1 (rate (U k q) (V k q)) ∧ window q 1 (rate (V k q) (U k q)) ∧
    window q 6 (rate (U' k q) (V' k q)) ∧ window q 6 (rate (V' k q) (U' k q)) := by
  obtain ⟨hu,hv,hu',hv'⟩ := corollary_7_5 k q hq
  obtain ⟨a,b,c,d,e,f,g,h,i⟩ := upper_bounds hp hq
  have combine {g G r : ℝ} (hr : r ≤ cap q g) (ht : cap q g < 1) (hg : 1 ≤ g)
      (hg' : Real.log g ≤ Real.log G) (hl : small ≤ (r - 13/14) * Real.log q) :
      window q G r := by
    have hc : correction g ≤ correction G := by unfold correction; linarith
    have hpos := Real.log_pos (show 1 < (q:ℝ) by exact_mod_cast (show 1 < q by omega))
    exact ⟨hr.trans_lt ht, hl, (mul_le_mul_of_nonneg_right (sub_le_sub_right hr _) hpos.le).trans_lt
      ((cap_gap hq hg).trans_le hc)⟩
  have ub {r : ℝ} (h : basicBound q ≤ r) :=
    low hq (by norm_num : (1:ℝ) < 3) (by norm_num) le_rfl h
  have pb {r : ℝ} (h : primedBound q ≤ r) :=
    low hq (by norm_num : (1:ℝ) < 90) le_rfl
      (show CrownJewel1.lambdaConst ≤ 2*CrownJewel1.lambdaConst by
        linarith [CrownJewel1.lambdaConst_eq_and_gt_one.2]) h
  exact ⟨combine a c le_rfl le_rfl (ub hu),combine b c le_rfl le_rfl (ub hv),
    combine d e h.1 chain_logs.1 (pb hu'),combine f g i.1 chain_logs.2 (pb hv')⟩

theorem squeeze {g : ℝ} {r : ℕ → ℝ} (h : ∀ q : ℕ, 2 ≤ q → window q g (r q)) :
    Tendsto r atTop (𝓝 (13/14)) := by
  have hl : Tendsto (fun q : ℕ => Real.log (q:ℝ)) atTop atTop :=
    Real.tendsto_log_atTop.comp tendsto_natCast_atTop_atTop
  have hu : Tendsto (fun q : ℕ => 13/14 + correction g / Real.log q) atTop (𝓝 (13/14)) :=
    by simpa using ((tendsto_const_nhds (x := (13:ℝ)/14)).add ((tendsto_const_nhds (x := correction g)).div_atTop hl))
  apply tendsto_of_tendsto_of_tendsto_of_le_of_le' tendsto_const_nhds hu
  · filter_upwards [eventually_ge_atTop 2] with q hq
    have v := small_pos.trans_le (h q hq).2.1
    have l := Real.log_pos (show 1 < (q:ℝ) by exact_mod_cast (show 1 < q by omega))
    exact (sub_pos.mp (pos_of_mul_pos_left v l.le)).le
  · filter_upwards [eventually_ge_atTop 2] with q hq
    have l := Real.log_pos (show 1 < (q:ℝ) by exact_mod_cast (show 1 < q by omega))
    linarith [(lt_div_iff₀ l).mpr (h q hq).2.2]

theorem limits (hp : OAI.Hierarchy.HasSpectralFlat k 2) :
    Tendsto (fun q => rate (U k q) (V k q)) atTop (𝓝 (13/14)) ∧
    Tendsto (fun q => rate (V k q) (U k q)) atTop (𝓝 (13/14)) ∧
    Tendsto (fun q => rate (U' k q) (V' k q)) atTop (𝓝 (13/14)) ∧
    Tendsto (fun q => rate (V' k q) (U' k q)) atTop (𝓝 (13/14)) :=
  ⟨squeeze (g := 1) (fun _ h => (finite hp h).1),
   squeeze (g := 1) (fun _ h => (finite hp h).2.1),
   squeeze (g := 6) (fun _ h => (finite hp h).2.2.1),
   squeeze (g := 6) (fun _ h => (finite hp h).2.2.2)⟩

end RectangleRate
#print axioms RectangleRate.square_bound
#print axioms RectangleRate.log_gap
#print axioms RectangleRate.cap_gap
#print axioms RectangleRate.chain_logs
#print axioms RectangleRate.small_pos
#print axioms RectangleRate.low
#print axioms RectangleRate.finite
#print axioms RectangleRate.squeeze
#print axioms RectangleRate.limits
