import Statement
import Rectangle

/-! Eqs. (8.3)–(8.6), (8.12)–(8.15) with operational exact rates. -/
noncomputable section
namespace RectangleRate
open OAI.Computability.VPVNP.WireTensor
open RectangleSite ExactRate CJ1Rate
universe u
variable {k : Type u} [Field k] {q : ℕ}

def A (q : ℕ) : ℝ := (q:ℝ)^((20:ℝ)/7) + 2*(q:ℝ)^((26:ℝ)/7)
def B (q : ℕ) : ℝ := 2*(q:ℝ)^((22:ℝ)/7) + (q:ℝ)^4
def G (a b : ℝ) : ℝ := (10:ℝ)^a * (3:ℝ)^b
def cap (q : ℕ) (g : ℝ) : ℝ := Real.log (g * A q) / Real.log (g * B q)
def forward : ℝ := G (3/7) (4/7)
def reverse : ℝ := G (4/7) (3/7)

theorem expand (hq : 2 ≤ q) :
    let x := (q:ℝ)^((6:ℝ)/7)
    let y := (q:ℝ)^((8:ℝ)/7)
    let z := (q:ℝ)^((10:ℝ)/7)
    x^2*y + y^2*z + z^2*x = A q ∧ x*y^2 + y*z^2 + z*x^2 = B q := by
  have pos : 0 < (q:ℝ) := by exact_mod_cast (show 0 < q by omega)
  dsimp only
  simp only [A, B, sq, ← Real.rpow_add pos]
  rw [show (6:ℝ)/7+6/7+8/7 = 20/7 by norm_num,
    show (8:ℝ)/7+8/7+10/7 = 26/7 by norm_num,
    show (10:ℝ)/7+10/7+6/7 = 26/7 by norm_num,
    show (6:ℝ)/7+(8/7+8/7) = 22/7 by norm_num,
    show (8:ℝ)/7+(10/7+10/7) = (4:ℕ) by norm_num,
    show (10:ℝ)/7+(6/7+6/7) = 22/7 by norm_num, Real.rpow_natCast]
  constructor <;> ring

theorem cap_lt (hq : 2 ≤ q) {g : ℝ} (hg : 1 ≤ g) : cap q g < 1 := by
  obtain ⟨ha,hb⟩ := expand hq
  rw [cap, ← ha, ← hb]
  exact CrownJewel1.finite_q_rectangle_3_4_log_ratio_lt_one
    (by exact_mod_cast (show 1 < q by omega)) hg

theorem products {F : SpectralPoint k Party} {a b : ℝ} (hs : shape F a b) (hq : 2 ≤ q) :
    (F.value (X k q) : ℝ) = (q:ℝ)^(a+a) ∧ (F.value (Y k q) : ℝ) = (q:ℝ)^(b+b) ∧
    (F.value (Z k q) : ℝ) = (q:ℝ)^((10:ℝ)/7) ∧ (F.value (chain k) : ℝ) = G a b := by
  obtain ⟨ha,hb,hc,hd,he,hf⟩ := hs
  have hn : 0 < q := by omega
  have pos : 0 < (q:ℝ) := by exact_mod_cast hn
  simp only [X,Y,Z,chain,F.value_tensorProduct,NNReal.coe_mul,
    F.value_wire_eq_rpow _ _ hn, F.value_wire_eq_rpow _ _ (by decide : 0 < 2),
    F.value_wire_eq_rpow _ _ (by decide : 0 < 3), F.value_wire_eq_rpow _ _ (by decide : 0 < 5),
    ha,hb,hc,hd,he,hf, ← Real.rpow_add pos,
    show (5:ℝ)/7+5/7 = 10/7 by norm_num, true_and, G]
  norm_num only [Nat.cast_ofNat]
  rw [mul_right_comm, ← Real.mul_rpow (by norm_num : (0:ℝ) ≤ 2) (by norm_num : (0:ℝ) ≤ 5),
    show (2:ℝ)*5 = 10 by norm_num]

theorem prices (hp : OAI.Hierarchy.HasSpectralFlat k 2) (hq : 2 ≤ q) :
    (∃ F : SpectralPoint k Party, (F.value (U k q) : ℝ) = A q ∧
      (F.value (V k q) : ℝ) = B q ∧ (F.value (chain k) : ℝ) = forward) ∧
    (∃ F : SpectralPoint k Party, (F.value (V k q) : ℝ) = A q ∧
      (F.value (U k q) : ℝ) = B q ∧ (F.value (chain k) : ℝ) = reverse) := by
  obtain ⟨⟨F,hF⟩,⟨J,hJ⟩⟩ := both_rectangles hp
  obtain ⟨fx,fy,fz,fg⟩ := products hF hq
  obtain ⟨jx,jy,jz,jg⟩ := products hJ hq
  obtain ⟨ha,hb⟩ := expand hq
  refine ⟨⟨F,?_,?_,fg⟩,⟨J,?_,?_,jg⟩⟩
  all_goals
    simp only [U,V, SpectralPoint.value_directSum, SpectralPoint.value_tensorProduct,
      NNReal.coe_add, NNReal.coe_mul, fx,fy,fz,jx,jy,jz,
      show (3:ℝ)/7+3/7 = 6/7 by norm_num, show (4:ℝ)/7+4/7 = 8/7 by norm_num, ← ha, ← hb]
    ring

theorem orientation {S T : Four k} {g : ℝ} (hq : 2 ≤ q) (hs : suppliesTwo S)
    (ht : suppliesTwo T) (h : ∃ F : SpectralPoint k Party, (F.value S : ℝ) = A q ∧
      (F.value T : ℝ) = B q ∧ (F.value (chain k) : ℝ) = g) :
    (rate S T ≤ cap q 1 ∧ cap q 1 < 1) ∧
    (rate (tensorProduct S (chain k)) (tensorProduct T (chain k)) ≤ cap q g ∧
      cap q g < 1) ∧ 1 ≤ g ∧ g ≤ 30 := by
  obtain ⟨F,fS,fT,fc⟩ := h
  have hg : 2 ≤ g ∧ g ≤ 30 := by simpa only [Nat.cast_ofNat, fc] using (chain_bounds k).prices F
  have hg' : 1 ≤ g := by linarith [hg.1]
  refine ⟨⟨?_,cap_lt hq le_rfl⟩,⟨?_,cap_lt hq hg'⟩,hg',hg.2⟩
  · have hh := (prop_5_2 hs ht).2 (Set.mem_range_self F)
    simpa only [priceRatio, fS, fT, cap, one_mul] using hh
  · have hh := (prop_5_2 (with_chain _ hs) (with_chain _ ht)).2 (Set.mem_range_self F)
    simpa only [priceRatio, F.value_tensorProduct, NNReal.coe_mul, fS, fT, fc,
      mul_comm _ g, cap] using hh

theorem upper_bounds (hp : OAI.Hierarchy.HasSpectralFlat k 2) (hq : 2 ≤ q) :
    rate (U k q) (V k q) ≤ cap q 1 ∧ rate (V k q) (U k q) ≤ cap q 1 ∧ cap q 1 < 1 ∧
    rate (U' k q) (V' k q) ≤ cap q forward ∧ cap q forward < 1 ∧
    rate (V' k q) (U' k q) ≤ cap q reverse ∧ cap q reverse < 1 ∧
    (1 ≤ forward ∧ forward ≤ 30) ∧ (1 ≤ reverse ∧ reverse ≤ 30) := by
  obtain ⟨hu,hv⟩ := tensor_bounds k hq
  obtain ⟨f,g⟩ := prices hp hq
  obtain ⟨⟨a,b⟩,⟨c,d⟩,e⟩ := orientation hq hu.two hv.two f
  obtain ⟨⟨a',_⟩,⟨c',d'⟩,e'⟩ := orientation hq hv.two hu.two g
  exact ⟨a,a',b,c,d,c',d',e,e'⟩

end RectangleRate
#print axioms RectangleRate.expand
#print axioms RectangleRate.cap_lt
#print axioms RectangleRate.products
#print axioms RectangleRate.prices
#print axioms RectangleRate.orientation
#print axioms RectangleRate.upper_bounds
