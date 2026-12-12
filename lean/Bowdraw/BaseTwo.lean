import Bowdraw.Checks

namespace BowDraw

theorem carriesAux_succ (b f x y c : ℕ) :
    carriesAux b (f + 1) x y c =
      if x = 0 ∧ y = 0 then 0
      else (if b ≤ x % b + y % b + c then 1 else 0) +
        carriesAux b f (x / b) (y / b) (if b ≤ x % b + y % b + c then 1 else 0) := rfl

theorem E_succ (b k : ℕ) :
    E b (k + 1) = E b k + carries b ((k + 1) / 2) ((k + 2) / 2) := rfl

theorem aux_self_pos : ∀ f m c, 1 ≤ m → m ≤ f → 1 ≤ carriesAux 2 f m m c := by
  intro f
  induction f with
  | zero => intro m c h1 h2; omega
  | succ f ih =>
    intro m c h1 h2
    rw [carriesAux_succ, if_neg (by omega)]
    by_cases h : 2 ≤ m % 2 + m % 2 + c
    · rw [if_pos h]; omega
    · rw [if_neg h]
      have := ih (m / 2) 0 (by omega) (by omega)
      omega

theorem aux_self_two (f m : ℕ) (hodd : m % 2 = 1) (h3 : 3 ≤ m) (hf : m ≤ f) :
    2 ≤ carriesAux 2 f m m 0 := by
  obtain ⟨g, rfl⟩ : ∃ g, f = g + 1 := ⟨f - 1, by omega⟩
  rw [carriesAux_succ, if_neg (by omega), if_pos (by omega)]
  have := aux_self_pos g (m / 2) 1 (by omega) (by omega)
  omega

theorem aux_next : ∀ f m, m + 1 ≤ f →
    1 ≤ carriesAux 2 f m (m + 1) 0 ∨ ∃ t, m + 1 = 2 ^ t := by
  intro f
  induction f with
  | zero => intro m h; omega
  | succ f ih =>
    intro m h
    rw [carriesAux_succ, if_neg (by omega), if_neg (by omega)]
    by_cases hodd : m % 2 = 1
    · have e : (m + 1) / 2 = m / 2 + 1 := by omega
      rw [e]
      rcases ih (m / 2) (by omega) with h1 | ⟨t, ht⟩
      · left; omega
      · right
        refine ⟨t + 1, ?_⟩
        rw [pow_succ]; omega
    · have e : (m + 1) / 2 = m / 2 := by omega
      rw [e]
      by_cases h0 : m = 0
      · right; exact ⟨0, by simp [h0]⟩
      · left
        have := aux_self_pos f (m / 2) 0 (by omega) (by omega)
        omega

theorem step_mono (j : ℕ) : E 2 j ≤ E 2 (j + 1) := by
  rw [E_succ]; omega

theorem step_even (j : ℕ) (h : j % 2 = 1) : E 2 j + 1 ≤ E 2 (j + 1) := by
  rw [E_succ]
  have e : (j + 2) / 2 = (j + 1) / 2 := by omega
  rw [e]
  unfold carries
  have := aux_self_pos ((j + 1) / 2 + (j + 1) / 2) ((j + 1) / 2) 0 (by omega) (by omega)
  omega

theorem step_even_two (j : ℕ) (h : j % 4 = 1) (h5 : 5 ≤ j) : E 2 j + 2 ≤ E 2 (j + 1) := by
  rw [E_succ]
  have e : (j + 2) / 2 = (j + 1) / 2 := by omega
  rw [e]
  unfold carries
  have := aux_self_two ((j + 1) / 2 + (j + 1) / 2) ((j + 1) / 2) (by omega) (by omega) (by omega)
  omega

theorem step_odd (j : ℕ) (h : j % 2 = 0) :
    E 2 j + 1 ≤ E 2 (j + 1) ∨ ∃ t, (j + 2) / 2 = 2 ^ t := by
  rw [E_succ]
  have e1 : (j + 1) / 2 = j / 2 := by omega
  have e2 : (j + 2) / 2 = j / 2 + 1 := by omega
  rw [e1, e2]
  unfold carries
  rcases aux_next (j / 2 + (j / 2 + 1)) (j / 2) (by omega) with h1 | h1
  · left; omega
  · right; exact h1

theorem not_pow (t x : ℕ) (h1 : 2 ^ t < x) (h2 : x < 2 ^ (t + 1)) : ∀ s, x ≠ 2 ^ s := by
  intro s hs
  subst hs
  have a1 := (Nat.pow_lt_pow_iff_right (by norm_num : 1 < 2)).mp h1
  have a2 := (Nat.pow_lt_pow_iff_right (by norm_num : 1 < 2)).mp h2
  omega

theorem block (u : ℕ) (hu : 2 ≤ u) (hP : 2 ^ (u + 2) + 1 ≤ E 2 (2 ^ (u + 2) - 1)) :
    (∀ d, d ≤ 2 ^ (u + 2) - 1 → 2 ^ (u + 2) - 1 + d + 2 ≤ E 2 (2 ^ (u + 2) - 1 + d)) ∧
      2 ^ (u + 3) + 1 ≤ E 2 (2 ^ (u + 3) - 1) := by
  have hY : 4 ≤ 2 ^ u := by
    calc 4 = 2 ^ 2 := by norm_num
      _ ≤ 2 ^ u := Nat.pow_le_pow_right (by norm_num) hu
  have hX : 2 ^ (u + 2) = 4 * 2 ^ u := by ring
  have hH : 2 ^ (u + 1) = 2 * 2 ^ u := by ring
  have hZ : 2 ^ (u + 3) = 8 * 2 ^ u := by ring
  have hnp := not_pow (u + 1)
  rw [show u + 1 + 1 = u + 2 from rfl] at hnp
  generalize 2 ^ (u + 2) = X at *
  generalize 2 ^ (u + 1) = H at *
  generalize 2 ^ (u + 3) = Z at *
  generalize 2 ^ u = Y at *
  have key : ∀ d, d ≤ X - 1 →
      X - 1 + d + 2 ≤ E 2 (X - 1 + d) ∧ (3 ≤ d → X - 1 + d + 3 ≤ E 2 (X - 1 + d)) := by
    intro d
    induction d with
    | zero => intro _; exact ⟨by simpa using (by omega : X - 1 + 2 ≤ E 2 (X - 1)), by omega⟩
    | succ d ih =>
      intro hd
      obtain ⟨i1, i2⟩ := ih (by omega)
      rw [show X - 1 + (d + 1) = X - 1 + d + 1 from rfl]
      by_cases hpar : d % 2 = 0
      · have s1 := step_even (X - 1 + d) (by omega)
        by_cases hd2 : d = 2
        · have s2 := step_even_two (X - 1 + d) (by omega) (by omega)
          constructor <;> omega
        · constructor
          · omega
          · intro h3
            have := i2 (by omega)
            omega
      · rcases step_odd (X - 1 + d) (by omega) with s1 | ⟨s, hs⟩
        · constructor
          · omega
          · intro h3
            have := i2 (by omega)
            omega
        · exact absurd hs (hnp _ (by omega) (by omega) s)
  refine ⟨fun d hd => (key d hd).1, ?_⟩
  have k1 := (key (X - 1) (le_refl _)).2 (by omega)
  have k2 := step_mono (X - 1 + (X - 1))
  have e : X - 1 + (X - 1) + 1 = Z - 1 := by omega
  rw [e] at k2
  omega

theorem base_fifteen : 2 ^ (2 + 2) + 1 ≤ E 2 (2 ^ (2 + 2) - 1) := by
  decide +kernel

theorem block_start : ∀ u, 2 ≤ u → 2 ^ (u + 2) + 1 ≤ E 2 (2 ^ (u + 2) - 1) := by
  intro u hu
  induction u, hu using Nat.le_induction with
  | base => exact base_fifteen
  | succ u hu ih => exact (block u hu ih).2

theorem above_fifteen (k : ℕ) (hk : 15 ≤ k) : k + 2 ≤ E 2 k := by
  have h1 : 2 ^ Nat.log 2 (k + 1) ≤ k + 1 := Nat.pow_log_le_self 2 (by omega)
  have h2 : k + 1 < 2 ^ (Nat.log 2 (k + 1) + 1) := Nat.lt_pow_succ_log_self (by norm_num) _
  have h4 : 4 ≤ Nat.log 2 (k + 1) := by
    by_contra hc
    have : 2 ^ (Nat.log 2 (k + 1) + 1) ≤ 2 ^ 4 := Nat.pow_le_pow_right (by norm_num) (by omega)
    omega
  obtain ⟨u, hu⟩ : ∃ u, Nat.log 2 (k + 1) = u + 2 := ⟨Nat.log 2 (k + 1) - 2, by omega⟩
  rw [hu] at h1 h2
  have h3 : 2 ^ (u + 2 + 1) = 2 * 2 ^ (u + 2) := by ring
  have hb := (block u (by omega) (block_start u (by omega))).1 (k - (2 ^ (u + 2) - 1)) (by omega)
  have e : 2 ^ (u + 2) - 1 + (k - (2 ^ (u + 2) - 1)) = k := by omega
  rw [e] at hb
  exact hb

theorem small_sign_two :
    ∀ k ∈ Finset.Icc 1 14, (k < 12 → E 2 k < k) ∧ (12 < k → k < E 2 k) := by
  decide +kernel

theorem sign_two (k : ℕ) (hk : 1 ≤ k) : (k < a 2 → E 2 k < k) ∧ (a 2 < k → k < E 2 k) := by
  have ha : a 2 = 12 := by decide
  rw [ha]
  by_cases h : k ≤ 14
  · exact small_sign_two k (Finset.mem_Icc.mpr ⟨hk, h⟩)
  · have := above_fifteen k (by omega)
    constructor <;> intro _ <;> omega

theorem main_two (k : ℕ) : IsBowDraw 2 k ↔ k = a 2 := by
  have ha : a 2 = 12 := by decide
  rw [ha]
  by_cases h : k ≤ 27
  · exact base_two k h
  · have := above_fifteen k (by omega)
    constructor
    · rintro ⟨_, h2⟩; omega
    · intro h2; omega

end BowDraw
