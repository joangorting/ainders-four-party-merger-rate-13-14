import Gap

/-! A necessary block size for the additional outputs in Blocks.lean. -/
noncomputable section
namespace RectangleRate
open OAI.Computability.VPVNP.WireTensor
open ExactRate CJ1Rate
universe u
variable {k : Type u} [Field k] {q n d : ℕ}

def hits (n d : ℕ) (S T : Four k) : Prop :=
  Restricts (tensorPowerFin (14*n) S) (tensorPowerFin (13*n+d) T)

theorem necessary {S T : Four k} {g : ℕ} (hg : 0 < g) (hq : 2 ≤ q) (hn : 0 < n)
    (ht : suppliesTwo T) (hw : window q g (rate S T)) (hr : hits n d S T) :
    q^(4*d) < (2^14*g)^n := by
  let z : ℝ := ((13*n+d : ℕ) : ℝ) / ((14*n : ℕ) : ℝ)
  have he : z ∈ ratios S T := ⟨14*n,13*n+d,by omega,hr,rfl⟩
  have hb : BddAbove (ratios S T) :=
    ⟨_, upper S ht (OAI.Computability.VPVNP.WireTensor.flatteningPoint 0)⟩
  have hle : z ≤ rate S T := le_csSup hb he
  have hq' := Real.log_pos (show (1:ℝ) < q by exact_mod_cast (show 1 < q by omega))
  have gap := (mul_le_mul_of_nonneg_right (sub_le_sub_right hle (13/14))
    hq'.le).trans_lt hw.2.2
  have nr : 0 < (n:ℝ) := by exact_mod_cast hn
  have qr : 0 < (q:ℝ) := by exact_mod_cast (show 0 < q by omega)
  have gr : 0 < (g:ℝ) := by exact_mod_cast hg
  have eq : z - 13/14 = (d:ℝ) / (14*n) := by
    unfold z
    push_cast
    field_simp
    ring
  rw [eq, div_mul_eq_mul_div, div_lt_iff₀ (by positivity), correction] at gap
  have hpow : (q:ℝ)^(4*d) < ((2:ℝ)^14*g)^n := by
    rw [← Real.log_lt_log_iff (by positivity) (by positivity),
      Real.log_pow, Real.log_pow, Real.log_mul (by positivity) gr.ne', Real.log_pow]
    push_cast
    linarith
  exact_mod_cast hpow

theorem block_thresholds (hp : OAI.Hierarchy.HasSpectralFlat k 2)
    (hq : 2 ≤ q) (hn : 0 < n) (d : ℕ) :
    (hits n d (U k q) (V k q) ∨ hits n d (V k q) (U k q) → q^(4*d) < 16384^n) ∧
    (hits n d (U' k q) (V' k q) ∨ hits n d (V' k q) (U' k q) → q^(4*d) < 98304^n) := by
  obtain ⟨a,b,c,e⟩ := finite hp hq
  obtain ⟨hu,hv⟩ := tensor_bounds k hq
  constructor
  · rintro (h|h)
    · exact necessary (by decide : 0 < 1) hq hn hv.two (by simpa using a) h
    · exact necessary (by decide : 0 < 1) hq hn hu.two (by simpa using b) h
  · rintro (h|h)
    · exact necessary (by decide : 0 < 6) hq hn (with_chain _ hv.two) (by simpa [U',V'] using c) h
    · exact necessary (by decide : 0 < 6) hq hn (with_chain _ hu.two) (by simpa [U',V'] using e) h

/-- For one extra output, each fixed field and q ≥ 2 admit a common eventual
threshold for all four directions. No single threshold works for all q. -/
theorem quantifier_order (hp : OAI.Hierarchy.HasSpectralFlat k 2) :
    (∀ q : ℕ, 2 ≤ q → ∃ N : ℕ, ∀ n : ℕ, N ≤ n →
      hits n 1 (U k q) (V k q) ∧ hits n 1 (V k q) (U k q) ∧
      hits n 1 (U' k q) (V' k q) ∧ hits n 1 (V' k q) (U' k q)) ∧
    (∀ n : ℕ, 0 < n → ∀ q : ℕ, 2 ≤ q → 98304^n ≤ q^4 →
      ¬ hits n 1 (U k q) (V k q) ∧ ¬ hits n 1 (V k q) (U k q) ∧
      ¬ hits n 1 (U' k q) (V' k q) ∧ ¬ hits n 1 (V' k q) (U' k q)) := by
  refine ⟨simultaneous k, fun n hn q hq h => ?_⟩
  obtain ⟨f,g⟩ := block_thresholds hp hq hn 1
  have h' := (Nat.pow_le_pow_left (by decide : 16384 ≤ 98304) n).trans h
  exact ⟨fun x => h'.not_gt (f (.inl x)), fun x => h'.not_gt (f (.inr x)),
    fun x => h.not_gt (g (.inl x)), fun x => h.not_gt (g (.inr x))⟩

end RectangleRate
#print axioms RectangleRate.necessary
#print axioms RectangleRate.block_thresholds
#print axioms RectangleRate.quantifier_order
