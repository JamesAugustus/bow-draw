import Bowdraw.Main

namespace BowDraw

def dsum (b n : ℕ) : ℕ := (Nat.digits b n).sum

theorem dsum_step (b : ℕ) (hb : 2 ≤ b) (n : ℕ) : dsum b n = n % b + dsum b (n / b) := by
  rcases Nat.eq_zero_or_pos n with rfl | hn
  · simp [dsum]
  · unfold dsum
    rw [Nat.digits_def' (by omega) hn, List.sum_cons]

theorem dsum_small (b : ℕ) (hb : 2 ≤ b) (c : ℕ) (hc : c ≤ 1) : dsum b c = c := by
  rw [dsum_step b hb c, Nat.mod_eq_of_lt (by omega), Nat.div_eq_of_lt (by omega)]
  simp [dsum]

theorem aux_dsum (b : ℕ) (hb : 2 ≤ b) :
    ∀ f x y c, c ≤ 1 → x + y ≤ f →
      (b - 1) * carriesAux b f x y c + dsum b (x + y + c) = dsum b x + dsum b y + c := by
  intro f
  induction f with
  | zero =>
    intro x y c hc hf
    have hx : x = 0 := by omega
    have hy : y = 0 := by omega
    subst hx hy
    have hz : dsum b 0 = 0 := by simp [dsum]
    have e : (0 : ℕ) + 0 + c = c := by omega
    rw [e, dsum_small b hb c hc, hz]
    simp [carriesAux]
  | succ f ih =>
    intro x y c hc hf
    by_cases h0 : x = 0 ∧ y = 0
    · obtain ⟨hx, hy⟩ := h0
      subst hx hy
      have hz : dsum b 0 = 0 := by simp [dsum]
      have e : (0 : ℕ) + 0 + c = c := by omega
      rw [e, dsum_small b hb c hc, hz]
      simp [carriesAux]
    · have hxm : x % b < b := Nat.mod_lt _ (by omega)
      have hym : y % b < b := Nat.mod_lt _ (by omega)
      have hxd : x / b ≤ x / 2 := Nat.div_le_div_left hb (by omega)
      have hyd : y / b ≤ y / 2 := Nat.div_le_div_left hb (by omega)
      have ex : b * (x / b) + x % b = x := Nat.div_add_mod x b
      have ey : b * (y / b) + y % b = y := Nat.div_add_mod y b
      have sx := dsum_step b hb x
      have sy := dsum_step b hb y
      have ss := dsum_step b hb (x + y + c)
      by_cases hcar : b ≤ x % b + y % b + c
      · have ih' := ih (x / b) (y / b) 1 (by omega) (by omega)
        have e1 : x + y + c = (x % b + y % b + c - b) + b * (x / b + y / b + 1) := by
          rw [Nat.mul_add, Nat.mul_add]; omega
        have hm : (x + y + c) % b = x % b + y % b + c - b := by
          rw [e1, Nat.add_mul_mod_self_left, Nat.mod_eq_of_lt (by omega)]
        have hd : (x + y + c) / b = x / b + y / b + 1 := by
          rw [e1, Nat.add_mul_div_left _ _ (by omega), Nat.div_eq_of_lt (by omega)]; omega
        rw [hm, hd] at ss
        have hstep : carriesAux b (f + 1) x y c = 1 + carriesAux b f (x / b) (y / b) 1 := by
          simp [carriesAux, h0, hcar]
        rw [hstep, Nat.mul_add, Nat.mul_one]
        omega
      · have ih' := ih (x / b) (y / b) 0 (by omega) (by omega)
        have e1 : x + y + c = (x % b + y % b + c) + b * (x / b + y / b) := by
          rw [Nat.mul_add]; omega
        have hm : (x + y + c) % b = x % b + y % b + c := by
          rw [e1, Nat.add_mul_mod_self_left, Nat.mod_eq_of_lt (by omega)]
        have hd : (x + y + c) / b = x / b + y / b := by
          rw [e1, Nat.add_mul_div_left _ _ (by omega), Nat.div_eq_of_lt (by omega)]; omega
        rw [hm, hd] at ss
        have hstep : carriesAux b (f + 1) x y c = carriesAux b f (x / b) (y / b) 0 := by
          simp [carriesAux, h0, hcar]
        rw [hstep]
        rw [Nat.add_zero] at ih'
        omega

theorem carries_dsum (b : ℕ) (hb : 2 ≤ b) (x y : ℕ) :
    (b - 1) * carries b x y + dsum b (x + y) = dsum b x + dsum b y := by
  have h := aux_dsum b hb (x + y) x y 0 (by omega) (le_refl _)
  simpa [carries] using h

theorem carries_eq_padicValNat (p : ℕ) [hp : Fact p.Prime] (x y : ℕ) :
    carries p x y = padicValNat p (Nat.choose (x + y) y) := by
  have h2 : 2 ≤ p := hp.out.two_le
  have hk := @sub_one_mul_multiplicity_choose_eq_sub_sum_digits' p y x hp
  have hc := carries_dsum p h2 x y
  unfold dsum at hc
  rw [Nat.padicValNat_def]
  have hpos : 0 < p - 1 := by omega
  apply Nat.eq_of_mul_eq_mul_left hpos
  omega

theorem row_eq_padicValNat (p : ℕ) [Fact p.Prime] (j : ℕ) :
    carries p (j / 2) ((j + 1) / 2) = padicValNat p (Nat.choose j (j / 2)) := by
  have h := carries_eq_padicValNat p (j / 2) ((j + 1) / 2)
  have e : j / 2 + (j + 1) / 2 = j := by omega
  rw [e] at h
  rw [h, ← Nat.choose_symm (by omega : (j + 1) / 2 ≤ j)]
  congr 2
  omega

def central (k : ℕ) : ℕ := ∏ j ∈ Finset.range k, Nat.choose (j + 1) ((j + 1) / 2)

theorem central_ne_zero (k : ℕ) : central k ≠ 0 := by
  unfold central
  rw [Finset.prod_ne_zero_iff]
  intro j _
  exact Nat.choose_ne_zero (by omega)

theorem E_eq_padicValNat (p : ℕ) [hp : Fact p.Prime] (k : ℕ) :
    E p k = padicValNat p (central k) := by
  induction k with
  | zero => simp [E, central, Nat.padicValNat_def]
  | succ k ih =>
    have hr := row_eq_padicValNat p (k + 1)
    have e : (k + 1 + 1) / 2 = (k + 2) / 2 := rfl
    rw [e] at hr
    have hc : central (k + 1) = central k * Nat.choose (k + 1) ((k + 1) / 2) := by
      unfold central
      rw [Finset.prod_range_succ]
    rw [E, ih, hr, hc, Nat.padicValNat_def, Nat.padicValNat_def, Nat.padicValNat_def,
      Nat.multiplicity_mul (central_ne_zero k) (Nat.choose_ne_zero (by omega))]

theorem bow_draw_prime (p : ℕ) (hp : p.Prime) (k : ℕ) :
    (1 ≤ k ∧ padicValNat p (central k) = k) ↔ k = a p := by
  have : Fact p.Prime := ⟨hp⟩
  rw [← E_eq_padicValNat p k]
  exact bow_draw p hp.two_le k

theorem sign_prime (p : ℕ) (hp : p.Prime) (k : ℕ) (hk : 1 ≤ k) :
    (k < a p → padicValNat p (central k) < k) ∧ (a p < k → k < padicValNat p (central k)) := by
  have : Fact p.Prime := ⟨hp⟩
  rw [← E_eq_padicValNat p k]
  exact sign_theorem p hp.two_le k hk

end BowDraw
