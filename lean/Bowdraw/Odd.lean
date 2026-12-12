import Bowdraw.OddLevels

namespace BowDraw.OddBase

open BowDraw

theorem main_of_A {b : ℕ} (hb : 3 ≤ b) (hodd : b % 2 = 1) (m₀ : ℕ) (hm : 2 ≤ m₀)
    (hlow : ∀ N, 2 ≤ N → N ≤ m₀ → F b N + 2 ≤ N) (hmid : F b (m₀ + 1) = m₀)
    (hhigh : ∀ N, m₀ + 2 ≤ N → N ≤ F b N) (k : ℕ) : IsBowDraw b k ↔ k = 2 * m₀ := by
  unfold IsBowDraw
  have hF1 := F_one b
  obtain ⟨m, rfl | rfl⟩ : ∃ m, k = 2 * m ∨ k = 2 * m + 1 := ⟨k / 2, by omega⟩
  · rw [E_even hb hodd]
    constructor
    · rintro ⟨h1, h2⟩
      rcases Nat.lt_trichotomy m m₀ with h | h | h
      · have := hlow (m + 1) (by omega) (by omega)
        omega
      · omega
      · have := hhigh (m + 1) (by omega)
        omega
    · intro h
      obtain rfl : m = m₀ := by omega
      rw [hmid]; omega
  · rw [E_odd hb hodd]
    constructor
    · rintro ⟨_, h2⟩
      exfalso
      rcases Nat.lt_trichotomy (m + 1) m₀ with h | h | h
      · have a1 := hlow (m + 2) (by omega) (by omega)
        by_cases h0 : m = 0
        · have a2 : F b (m + 1) = 0 := by rw [h0]; exact hF1
          omega
        · have a2 := hlow (m + 1) (by omega) (by omega)
          omega
      · have a1 : F b (m + 2) = m + 1 := by
          have := hmid
          rw [← h] at this
          exact this
        have a2 := hlow (m + 1) (by omega) (by omega)
        omega
      · have a1 := hhigh (m + 2) (by omega)
        by_cases h0 : m = m₀
        · have a2 : F b (m + 1) = m := by rw [h0]; exact hmid
          omega
        · have a2 := hhigh (m + 1) (by omega)
          omega
    · intro h
      omega

theorem main_of_B {b : ℕ} (hb : 3 ≤ b) (hodd : b % 2 = 1) (m₁ : ℕ)
    (hlow : ∀ N, 2 ≤ N → N ≤ m₁ + 1 → F b N + 2 ≤ N) (hv1 : F b (m₁ + 1) + 1 = m₁)
    (hv2 : F b (m₁ + 2) = m₁ + 2)
    (hhigh : ∀ N, m₁ + 2 ≤ N → N ≤ F b N) (k : ℕ) : IsBowDraw b k ↔ k = 2 * m₁ + 1 := by
  unfold IsBowDraw
  have hF1 := F_one b
  obtain ⟨m, rfl | rfl⟩ : ∃ m, k = 2 * m ∨ k = 2 * m + 1 := ⟨k / 2, by omega⟩
  · rw [E_even hb hodd]
    constructor
    · rintro ⟨h1, h2⟩
      exfalso
      by_cases h : m ≤ m₁
      · have := hlow (m + 1) (by omega) (by omega)
        omega
      · have := hhigh (m + 1) (by omega)
        omega
    · intro h
      omega
  · rw [E_odd hb hodd]
    constructor
    · rintro ⟨_, h2⟩
      rcases Nat.lt_trichotomy m m₁ with h | h | h
      · exfalso
        have a1 := hlow (m + 2) (by omega) (by omega)
        by_cases h0 : m = 0
        · have a2 : F b (m + 1) = 0 := by rw [h0]; exact hF1
          omega
        · have a2 := hlow (m + 1) (by omega) (by omega)
          omega
      · omega
      · exfalso
        have a1 := hhigh (m + 2) (by omega)
        have a2 := hhigh (m + 1) (by omega)
        omega
    · intro h
      obtain rfl : m = m₁ := by omega
      exact ⟨by omega, by omega⟩

theorem sign_of_A {b : ℕ} (hb : 3 ≤ b) (hodd : b % 2 = 1) (m₀ : ℕ) (_hm : 2 ≤ m₀)
    (hlow : ∀ N, 2 ≤ N → N ≤ m₀ → F b N + 2 ≤ N) (hmid : F b (m₀ + 1) = m₀)
    (hhigh : ∀ N, m₀ + 2 ≤ N → N ≤ F b N) (k : ℕ) (hk : 1 ≤ k) :
    (k < 2 * m₀ → E b k < k) ∧ (2 * m₀ < k → k < E b k) := by
  have hF1 := F_one b
  obtain ⟨m, rfl | rfl⟩ : ∃ m, k = 2 * m ∨ k = 2 * m + 1 := ⟨k / 2, by omega⟩
  · rw [E_even hb hodd]
    constructor
    · intro h
      have := hlow (m + 1) (by omega) (by omega)
      omega
    · intro h
      have := hhigh (m + 1) (by omega)
      omega
  · rw [E_odd hb hodd]
    constructor
    · intro h
      have a2 : F b (m + 1) ≤ m := by
        by_cases h0 : m = 0
        · rw [h0]; exact hF1.le
        · have := hlow (m + 1) (by omega) (by omega)
          omega
      by_cases h1 : m + 1 = m₀
      · have a1 : F b (m + 2) = m + 1 := by
          have := hmid
          rw [← h1] at this
          exact this
        have a3 := hlow (m + 1) (by omega) (by omega)
        omega
      · have a1 := hlow (m + 2) (by omega) (by omega)
        omega
    · intro h
      have a1 := hhigh (m + 2) (by omega)
      by_cases h0 : m = m₀
      · have a2 : F b (m + 1) = m := by rw [h0]; exact hmid
        omega
      · have a2 := hhigh (m + 1) (by omega)
        omega

theorem sign_of_B {b : ℕ} (hb : 3 ≤ b) (hodd : b % 2 = 1) (m₁ : ℕ)
    (hlow : ∀ N, 2 ≤ N → N ≤ m₁ + 1 → F b N + 2 ≤ N) (_hv1 : F b (m₁ + 1) + 1 = m₁)
    (_hv2 : F b (m₁ + 2) = m₁ + 2)
    (hhigh : ∀ N, m₁ + 2 ≤ N → N ≤ F b N) (k : ℕ) (hk : 1 ≤ k) :
    (k < 2 * m₁ + 1 → E b k < k) ∧ (2 * m₁ + 1 < k → k < E b k) := by
  have hF1 := F_one b
  obtain ⟨m, rfl | rfl⟩ : ∃ m, k = 2 * m ∨ k = 2 * m + 1 := ⟨k / 2, by omega⟩
  · rw [E_even hb hodd]
    constructor
    · intro h
      have := hlow (m + 1) (by omega) (by omega)
      omega
    · intro h
      have := hhigh (m + 1) (by omega)
      omega
  · rw [E_odd hb hodd]
    constructor
    · intro h
      have a1 := hlow (m + 2) (by omega) (by omega)
      have a2 : F b (m + 1) ≤ m := by
        by_cases h0 : m = 0
        · rw [h0]; exact hF1.le
        · have := hlow (m + 1) (by omega) (by omega)
          omega
      omega
    · intro h
      have a1 := hhigh (m + 2) (by omega)
      have a2 := hhigh (m + 1) (by omega)
      omega

theorem class_A {b r : ℕ} (hb : b = 2 * r + 1) (hr : 1 ≤ r) (k y : ℕ) (hk : k + 1 ≤ r)
    (hy : y + 2 ≤ b)
    (hval : 3 * (k * r) + k + (y + 1) + (y + 1 - (r + 1)) = 2 * (r * r) + r) (k' : ℕ) :
    (IsBowDraw b k' ↔ k' = 2 * (r * b ^ 2 + ((r + 1 + k) * b + y))) ∧
      (1 ≤ k' → (k' < 2 * (r * b ^ 2 + ((r + 1 + k) * b + y)) → E b k' < k') ∧
        (2 * (r * b ^ 2 + ((r + 1 + k) * b + y)) < k' → k' < E b k')) := by
  have eQ : b ^ 2 = 4 * (r * r) + 4 * r + 1 := by rw [hb]; ring
  have eX : (r + 1 + k) * b = 2 * (r * r) + 3 * r + 1 + 2 * (k * r) + k := by rw [hb]; ring
  have ekr := Nat.mul_le_mul_right r hk
  rw [Nat.succ_mul] at ekr
  have hp := F_point hb k (y + 1) hk (by omega)
  have e : r * b ^ 2 + ((r + 1 + k) * b + (y + 1)) = r * b ^ 2 + ((r + 1 + k) * b + y) + 1 := rfl
  rw [e] at hp
  have hL : r * b ^ 2 + (2 * (r * r) + 2 * r) + 1 ≤ r * b ^ 2 + ((r + 1 + k) * b + y) := by
    omega
  have hU : r * b ^ 2 + ((r + 1 + k) * b + y) + 2 ≤ r * b ^ 2 + b ^ 2 := by omega
  generalize r * b ^ 2 + ((r + 1 + k) * b + y) = m₀ at *
  have hmid : F b (m₀ + 1) = m₀ := by omega
  have t0 := two3 hb m₀ hL (by omega)
  have t1 := two3 hb (m₀ + 1) (by omega) (by omega)
  have s0 := F_succ b m₀
  have s1 : F b (m₀ + 2) = F b (m₀ + 1) + kap b (m₀ + 1) := F_succ b (m₀ + 1)
  have hlow := low_of hb hr m₀ hL (by omega) (by omega)
  have hhigh := high_of hb hr (m₀ + 2) (by omega) (by omega)
  exact ⟨main_of_A (by omega) (by omega) m₀ (by omega) hlow hmid hhigh k',
    sign_of_A (by omega) (by omega) m₀ (by omega) hlow hmid hhigh k'⟩

theorem class_B {b r : ℕ} (hb : b = 2 * r + 1) (hr : 1 ≤ r) (k y : ℕ) (hk : k + 1 ≤ r)
    (hy : y + 2 ≤ b)
    (hval1 : 3 * (k * r) + k + (y + 1) + (y + 1 - (r + 1)) + 1 = 2 * (r * r) + r)
    (hval2 : 3 * (k * r) + k + (y + 2) + (y + 2 - (r + 1)) = 2 * (r * r) + r + 1) (k' : ℕ) :
    (IsBowDraw b k' ↔ k' = 2 * (r * b ^ 2 + ((r + 1 + k) * b + y)) + 1) ∧
      (1 ≤ k' → (k' < 2 * (r * b ^ 2 + ((r + 1 + k) * b + y)) + 1 → E b k' < k') ∧
        (2 * (r * b ^ 2 + ((r + 1 + k) * b + y)) + 1 < k' → k' < E b k')) := by
  have eQ : b ^ 2 = 4 * (r * r) + 4 * r + 1 := by rw [hb]; ring
  have eX : (r + 1 + k) * b = 2 * (r * r) + 3 * r + 1 + 2 * (k * r) + k := by rw [hb]; ring
  have ekr := Nat.mul_le_mul_right r hk
  rw [Nat.succ_mul] at ekr
  have hp1 := F_point hb k (y + 1) hk (by omega)
  have hp2 := F_point hb k (y + 2) hk (by omega)
  have e1 : r * b ^ 2 + ((r + 1 + k) * b + (y + 1)) = r * b ^ 2 + ((r + 1 + k) * b + y) + 1 := rfl
  have e2 : r * b ^ 2 + ((r + 1 + k) * b + (y + 2)) = r * b ^ 2 + ((r + 1 + k) * b + y) + 2 := rfl
  rw [e1] at hp1
  rw [e2] at hp2
  have hL : r * b ^ 2 + (2 * (r * r) + 2 * r) + 1 ≤ r * b ^ 2 + ((r + 1 + k) * b + y) := by
    omega
  have hU : r * b ^ 2 + ((r + 1 + k) * b + y) + 2 ≤ r * b ^ 2 + b ^ 2 := by omega
  generalize r * b ^ 2 + ((r + 1 + k) * b + y) = m₁ at *
  have hv1 : F b (m₁ + 1) + 1 = m₁ := by omega
  have hv2 : F b (m₁ + 2) = m₁ + 2 := by omega
  have hlow := low_of hb hr (m₁ + 1) (by omega) (by omega) (by omega)
  have hhigh := high_of hb hr (m₁ + 2) (by omega) (by omega)
  exact ⟨main_of_B (by omega) (by omega) m₁ hlow hv1 hv2 hhigh k',
    sign_of_B (by omega) (by omega) m₁ hlow hv1 hv2 hhigh k'⟩

theorem a_class1 (t : ℕ) :
    a (6 * t + 7) =
      2 * ((3 * t + 3) * (6 * t + 7) ^ 2 + ((3 * t + 3 + 1 + (2 * t + 2)) * (6 * t + 7) + t)) := by
  unfold a
  rw [ite_eq_right (by omega), ite_eq_left (by omega)]
  have e : 2 * (6 * t + 7) ^ 2 + 2 * (6 * t + 7) - 7 = 3 * (24 * t ^ 2 + 60 * t + 35) := by
    have : 2 * (6 * t + 7) ^ 2 + 2 * (6 * t + 7) = 3 * (24 * t ^ 2 + 60 * t + 35) + 7 := by ring
    omega
  rw [e, Nat.mul_div_cancel_left _ (by norm_num)]
  ring

theorem a_class3 (s : ℕ) :
    a (6 * s + 3) =
      2 * ((3 * s + 1) * (6 * s + 3) ^ 2 + ((3 * s + 1 + 1 + 2 * s) * (6 * s + 3) + (5 * s + 1)))
        + 1 := by
  unfold a
  rw [ite_eq_right (by omega), ite_eq_right (by omega), ite_eq_left (by omega)]
  have e : 2 * (6 * s + 3) ^ 2 + 2 * (6 * s + 3) - 6 = 3 * (24 * s ^ 2 + 28 * s + 6) := by
    have : 2 * (6 * s + 3) ^ 2 + 2 * (6 * s + 3) = 3 * (24 * s ^ 2 + 28 * s + 6) + 6 := by ring
    omega
  rw [e, Nat.mul_div_cancel_left _ (by norm_num)]
  ring

theorem a_class5 (u : ℕ) :
    a (12 * u + 5) =
      2 * ((6 * u + 2) * (12 * u + 5) ^ 2 +
        ((6 * u + 2 + 1 + (4 * u + 1)) * (12 * u + 5) + (7 * u + 2))) := by
  unfold a
  rw [ite_eq_right (by omega), ite_eq_right (by omega), ite_eq_right (by omega)]
  have e : 4 * (12 * u + 5) ^ 2 + 5 * (12 * u + 5) - 11 = 6 * (96 * u ^ 2 + 90 * u + 19) := by
    have : 4 * (12 * u + 5) ^ 2 + 5 * (12 * u + 5) = 6 * (96 * u ^ 2 + 90 * u + 19) + 11 := by
      ring
    omega
  rw [e, Nat.mul_div_cancel_left _ (by norm_num)]
  ring

theorem a_class11 (u : ℕ) :
    a (12 * u + 11) =
      2 * ((6 * u + 5) * (12 * u + 11) ^ 2 +
        ((6 * u + 5 + 1 + (4 * u + 3)) * (12 * u + 11) + (7 * u + 5))) + 1 := by
  unfold a
  rw [ite_eq_right (by omega), ite_eq_right (by omega), ite_eq_right (by omega)]
  have e : 4 * (12 * u + 11) ^ 2 + 5 * (12 * u + 11) - 11 =
      6 * (96 * u ^ 2 + 186 * u + 88) := by
    have : 4 * (12 * u + 11) ^ 2 + 5 * (12 * u + 11) = 6 * (96 * u ^ 2 + 186 * u + 88) + 11 := by
      ring
    omega
  rw [e, Nat.mul_div_cancel_left _ (by norm_num)]
  ring

theorem both_class1 (t k : ℕ) :
    (IsBowDraw (6 * t + 7) k ↔ k = a (6 * t + 7)) ∧
      (1 ≤ k → (k < a (6 * t + 7) → E (6 * t + 7) k < k) ∧ (a (6 * t + 7) < k → k < E (6 * t + 7) k)) := by
  rw [a_class1]
  refine class_A (b := 6 * t + 7) (r := 3 * t + 3) (by omega) (by omega) (2 * t + 2) t
    (by omega) (by omega) ?_ k
  have e : t + 1 - (3 * t + 3 + 1) = 0 := by omega
  rw [e]; ring

theorem both_class3 (s k : ℕ) :
    (IsBowDraw (6 * s + 3) k ↔ k = a (6 * s + 3)) ∧
      (1 ≤ k → (k < a (6 * s + 3) → E (6 * s + 3) k < k) ∧ (a (6 * s + 3) < k → k < E (6 * s + 3) k)) := by
  rw [a_class3]
  refine class_B (b := 6 * s + 3) (r := 3 * s + 1) (by omega) (by omega) (2 * s) (5 * s + 1)
    (by omega) (by omega) ?_ ?_ k
  · have e : 5 * s + 1 + 1 - (3 * s + 1 + 1) = 2 * s := by omega
    rw [e]; ring
  · have e : 5 * s + 1 + 2 - (3 * s + 1 + 1) = 2 * s + 1 := by omega
    rw [e]; ring

theorem both_class5 (u k : ℕ) :
    (IsBowDraw (12 * u + 5) k ↔ k = a (12 * u + 5)) ∧
      (1 ≤ k → (k < a (12 * u + 5) → E (12 * u + 5) k < k) ∧ (a (12 * u + 5) < k → k < E (12 * u + 5) k)) := by
  rw [a_class5]
  refine class_A (b := 12 * u + 5) (r := 6 * u + 2) (by omega) (by omega) (4 * u + 1)
    (7 * u + 2) (by omega) (by omega) ?_ k
  have e : 7 * u + 2 + 1 - (6 * u + 2 + 1) = u := by omega
  rw [e]; ring

theorem both_class11 (u k : ℕ) :
    (IsBowDraw (12 * u + 11) k ↔ k = a (12 * u + 11)) ∧
      (1 ≤ k → (k < a (12 * u + 11) → E (12 * u + 11) k < k) ∧ (a (12 * u + 11) < k → k < E (12 * u + 11) k)) := by
  rw [a_class11]
  refine class_B (b := 12 * u + 11) (r := 6 * u + 5) (by omega) (by omega) (4 * u + 3)
    (7 * u + 5) (by omega) (by omega) ?_ ?_ k
  · have e : 7 * u + 5 + 1 - (6 * u + 5 + 1) = u := by omega
    rw [e]; ring
  · have e : 7 * u + 5 + 2 - (6 * u + 5 + 1) = u + 1 := by omega
    rw [e]; ring

end BowDraw.OddBase

namespace BowDraw

theorem both_odd (n : ℕ) (h3 : 3 ≤ n) (hodd : n % 2 = 1) (k : ℕ) :
    (IsBowDraw n k ↔ k = a n) ∧ (1 ≤ k → (k < a n → E n k < k) ∧ (a n < k → k < E n k)) := by
  have h12 : n % 12 = 1 ∨ n % 12 = 7 ∨ n % 12 = 3 ∨ n % 12 = 9 ∨ n % 12 = 5 ∨
      n % 12 = 11 := by omega
  rcases h12 with h | h | h | h | h | h
  · obtain ⟨t, rfl⟩ : ∃ t, n = 6 * t + 7 := ⟨(n - 7) / 6, by omega⟩
    exact OddBase.both_class1 t k
  · obtain ⟨t, rfl⟩ : ∃ t, n = 6 * t + 7 := ⟨(n - 7) / 6, by omega⟩
    exact OddBase.both_class1 t k
  · obtain ⟨s, rfl⟩ : ∃ s, n = 6 * s + 3 := ⟨(n - 3) / 6, by omega⟩
    exact OddBase.both_class3 s k
  · obtain ⟨s, rfl⟩ : ∃ s, n = 6 * s + 3 := ⟨(n - 3) / 6, by omega⟩
    exact OddBase.both_class3 s k
  · obtain ⟨u, rfl⟩ : ∃ u, n = 12 * u + 5 := ⟨(n - 5) / 12, by omega⟩
    exact OddBase.both_class5 u k
  · obtain ⟨u, rfl⟩ : ∃ u, n = 12 * u + 11 := ⟨(n - 11) / 12, by omega⟩
    exact OddBase.both_class11 u k

theorem main_odd (n : ℕ) (h3 : 3 ≤ n) (hodd : n % 2 = 1) (k : ℕ) :
    IsBowDraw n k ↔ k = a n :=
  (both_odd n h3 hodd k).1

theorem sign_odd (n : ℕ) (h3 : 3 ≤ n) (hodd : n % 2 = 1) (k : ℕ) (hk : 1 ≤ k) :
    (k < a n → E n k < k) ∧ (a n < k → k < E n k) :=
  (both_odd n h3 hodd k).2 hk

theorem main_three (k : ℕ) : IsBowDraw 3 k ↔ k = 33 :=
  main_odd 3 (by norm_num) (by norm_num) k

theorem main_seven (k : ℕ) : IsBowDraw 7 k ↔ k = 378 :=
  main_odd 7 (by norm_num) (by norm_num) k

theorem main_eleven (k : ℕ) : IsBowDraw 11 k ↔ k = 1419 :=
  main_odd 11 (by norm_num) (by norm_num) k


end BowDraw
