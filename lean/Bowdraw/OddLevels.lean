import Bowdraw.OddSum

namespace BowDraw.OddBase

open BowDraw

theorem F_digit {b r : ℕ} (hb : b = 2 * r + 1) (y : ℕ) (hy : y ≤ b) :
    F b y = y - (r + 1) := by
  have hP0 : b ^ 0 = 2 * 0 + 1 := by simp
  have hW0 : F b (b ^ 0) = 0 := by rw [pow_zero, F_one]
  by_cases h : y ≤ r
  · have h1 := F_mul_low hb 0 0 hP0 y h
    rw [hW0] at h1
    simp only [pow_zero, Nat.mul_one, Nat.mul_zero] at h1
    omega
  · obtain ⟨e, rfl⟩ : ∃ e, y = r + 1 + e := ⟨y - r - 1, by omega⟩
    have h1 := F_mul_high hb 0 0 hP0 e hy
    rw [hW0] at h1
    simp only [pow_zero, Nat.mul_one, Nat.mul_zero, Nat.zero_add, Nat.add_zero] at h1
    omega

theorem hP1 {b r : ℕ} (hb : b = 2 * r + 1) : b ^ 1 = 2 * r + 1 := by rw [pow_one, hb]

theorem hP2 {b r : ℕ} (hb : b = 2 * r + 1) : b ^ 2 = 2 * (2 * (r * r) + 2 * r) + 1 := by
  rw [hb]; ring

theorem hW1 {b r : ℕ} (hb : b = 2 * r + 1) : F b (b ^ 1) = r := by
  rw [pow_one, F_digit hb b le_rfl]; omega

theorem hW2 {b r : ℕ} (hb : b = 2 * r + 1) : F b (b ^ 2) + (r + 1) = b ^ 2 := by
  have h := W_succ hb 1 r (hP1 hb)
  rw [hW1 hb] at h
  rw [show (1 + 1) = 2 from rfl] at h
  rw [h, pow_one]
  subst hb
  ring

theorem def1 {b r : ℕ} (hb : b = 2 * r + 1) : ∀ y, y ≤ b ^ 1 → y ≤ F b y + (r + 1) := by
  intro y hy
  rw [pow_one] at hy
  rw [F_digit hb y hy]; omega

theorem neg1 {b r : ℕ} (hb : b = 2 * r + 1) (hr : 1 ≤ r) :
    ∀ y, 2 ≤ y → y ≤ b ^ 1 → F b y + 2 ≤ y := by
  intro y h2 hy
  rw [pow_one] at hy
  rw [F_digit hb y hy]; omega

theorem def2 {b r : ℕ} (hb : b = 2 * r + 1) :
    ∀ N, N ≤ b ^ 2 → N ≤ F b N + (r * (r + 1) + (r + 1)) := by
  have h : F b (b ^ 1) + (r + 1) = b ^ 1 := by rw [hW1 hb, pow_one]; omega
  exact deficit_up hb 1 r (r + 1) (r + 1) (hP1 hb) h (by omega) (def1 hb)

theorem neg2 {b r : ℕ} (hb : b = 2 * r + 1) (hr : 1 ≤ r) :
    ∀ N, 2 ≤ N → N ≤ b ^ 2 → F b N + 2 ≤ N := by
  intro N hN2 hN
  have hN' : N ≤ b * b ^ 1 := by rw [pow_one, ← pow_two]; exact hN
  obtain ⟨d, y, hd, hy, rfl⟩ := decomp (by omega) (by rw [pow_one]; omega) hN'
  have hy' : y ≤ b := by rw [pow_one] at hy; exact hy
  have hFy := F_digit hb y hy'
  have hrr : r ≤ r * r := Nat.le_mul_of_pos_left r hr
  rcases Nat.lt_trichotomy d r with h | rfl | h
  · rw [F_block_low hb 1 r (hP1 hb) d y h hy, hW1 hb, hFy]
    have e1 : d * b ^ 1 = 2 * (d * r) + d := by rw [pow_one, hb]; ring
    by_cases hd0 : d = 0
    · subst hd0
      simp only [Nat.zero_mul, Nat.zero_add] at hN2 ⊢
      omega
    · have e2 : r ≤ d * r := Nat.le_mul_of_pos_left r (by omega)
      omega
  · rw [F_block_mid hb 1 d (hP1 hb) y hy, hW1 hb, hFy]
    have e1 : d * b ^ 1 = 2 * (d * d) + d := by rw [pow_one, hb]; ring
    omega
  · obtain ⟨e, rfl⟩ : ∃ e, d = r + 1 + e := ⟨d - r - 1, by omega⟩
    rw [F_block_high hb 1 r (hP1 hb) e y hd hy, hW1 hb, hFy]
    have e1 : (r + 1 + e) * b ^ 1 = 2 * (r * r) + 3 * r + 1 + 2 * (e * r) + e := by
      rw [pow_one, hb]; ring
    have e2 : (r + 1 + e) * r = r * r + r + e * r := by ring
    have e3 : e * b ^ 1 = 2 * (e * r) + e := by rw [pow_one, hb]; ring
    have e4 := Nat.mul_le_mul_right r (by omega : e + 1 ≤ r)
    rw [Nat.succ_mul] at e4
    omega

theorem def3 {b r : ℕ} (hb : b = 2 * r + 1) :
    ∀ N, N ≤ b ^ 3 → N ≤ F b N + (r * (r + 1) + (r * (r + 1) + (r + 1))) :=
  deficit_up hb 2 (2 * (r * r) + 2 * r) (r + 1) (r * (r + 1) + (r + 1)) (hP2 hb) (hW2 hb)
    (by omega) (def2 hb)

theorem neg3 {b r : ℕ} (hb : b = 2 * r + 1) (hr : 1 ≤ r) :
    ∀ N, 2 ≤ N → N ≤ r * b ^ 2 + (2 * (r * r) + 2 * r) + 1 → F b N + 2 ≤ N :=
  neg_up hb 2 (2 * (r * r) + 2 * r) (r + 1) (hP2 hb) (hW2 hb) (by omega) (neg2 hb hr)

theorem H3 {b r : ℕ} (hb : b = 2 * r + 1) (hr : 1 ≤ r) :
    b ^ 3 + (r * (r + 1) + (r * (r + 1) + (r + 1))) ≤ F b (b ^ 3) := by
  have h3 := W_succ hb 2 (2 * (r * r) + 2 * r) (hP2 hb)
  have h2 := hW2 hb
  rw [show (2 + 1) = 3 from rfl] at h3
  rw [h3]
  have e1 : b * b ^ 2 = b * F b (b ^ 2) + b * (r + 1) := by rw [← Nat.mul_add, h2]
  have e2 : b ^ 3 = b * b ^ 2 := by ring
  have h4 : r ≤ r * r := Nat.le_mul_of_pos_left r hr
  have h5 : r * r ≤ r * r * r := Nat.le_mul_of_pos_right (r * r) hr
  have e3 : b * (r + 1) = 2 * (r * r) + 3 * r + 1 := by rw [hb]; ring
  have e4 : r * b ^ 2 = 4 * (r * r * r) + 4 * (r * r) + r := by rw [hb]; ring
  have e5 : r * (r + 1) = r * r + r := by ring
  omega

theorem big3 {b r : ℕ} (hb : b = 2 * r + 1) (hr : 1 ≤ r) : ∀ N, b ^ 3 ≤ N → N ≤ F b N :=
  big hb hr _ (H3 hb hr) (def3 hb)

theorem one3 {b r : ℕ} (hb : b = 2 * r + 1) :
    ∀ h, r * b ^ 2 + (2 * (r * r) + 2 * r) + 1 ≤ h → h < b ^ 3 → 1 ≤ kap b h := by
  intro h h1 h2
  have e : b ^ (2 + 1) = 2 * (r * b ^ 2) + b ^ 2 := by rw [hb]; ring
  have e2 := hP2 hb
  exact kap_pos hb 2 h h2 (by omega)

theorem two3 {b r : ℕ} (hb : b = 2 * r + 1) :
    ∀ h, r * b ^ 2 + (2 * (r * r) + 2 * r) + 1 ≤ h → h < r * b ^ 2 + b ^ 2 → 2 ≤ kap b h := by
  intro h h1 h2
  have e2 : b ^ (1 + 1) = 2 * (2 * (r * r) + 2 * r) + 1 := hP2 hb
  have e3 : b ^ 2 = b ^ (1 + 1) := rfl
  obtain ⟨x, rfl⟩ : ∃ x, h = r * b ^ 2 + x := ⟨h - r * b ^ 2, by omega⟩
  exact kap_ge_two hb 1 x (by omega) (by omega)

theorem low_of {b r : ℕ} (hb : b = 2 * r + 1) (hr : 1 ≤ r) (M : ℕ)
    (_h1 : r * b ^ 2 + (2 * (r * r) + 2 * r) + 1 ≤ M) (h2 : M ≤ r * b ^ 2 + b ^ 2)
    (h3 : F b M + 2 ≤ M) : ∀ N, 2 ≤ N → N ≤ M → F b N + 2 ≤ N := by
  intro N hN2 hN
  by_cases h : N ≤ r * b ^ 2 + (2 * (r * r) + 2 * r) + 1
  · exact neg3 hb hr N hN2 h
  · have := F_mono_two (two3 hb) N (by omega) M hN h2
    omega

theorem high_of {b r : ℕ} (hb : b = 2 * r + 1) (hr : 1 ≤ r) (M : ℕ)
    (h1 : r * b ^ 2 + (2 * (r * r) + 2 * r) + 1 ≤ M) (h3 : M ≤ F b M) :
    ∀ N, M ≤ N → N ≤ F b N := by
  intro N hN
  by_cases h : N ≤ b ^ 3
  · have := F_mono_one (one3 hb) M h1 N hN h
    omega
  · exact big3 hb hr N (by omega)

theorem F_point {b r : ℕ} (hb : b = 2 * r + 1) (k Y : ℕ) (hk : k + 1 ≤ r) (hY : Y ≤ b) :
    F b (r * b ^ 2 + ((r + 1 + k) * b + Y)) + (2 * (r * r) + r + 1) =
      r * b ^ 2 + ((r + 1 + k) * b + Y) + 3 * (k * r) + k + Y + (Y - (r + 1)) := by
  have eQ : b ^ 2 = 4 * (r * r) + 4 * r + 1 := by rw [hb]; ring
  have eX : (r + 1 + k) * b = 2 * (r * r) + 3 * r + 1 + 2 * (k * r) + k := by rw [hb]; ring
  have ekr := Nat.mul_le_mul_right r hk
  rw [Nat.succ_mul] at ekr
  have hX : (r + 1 + k) * b ^ 1 + Y ≤ b ^ 2 := by rw [pow_one]; omega
  have h1 := F_block_mid hb 2 (2 * (r * r) + 2 * r) (hP2 hb) ((r + 1 + k) * b ^ 1 + Y) hX
  have h2 := F_block_high hb 1 r (hP1 hb) k Y (by omega) (by rw [pow_one]; exact hY)
  have h3 := F_digit hb Y hY
  have h4 := hW1 hb
  have h5 := hW2 hb
  rw [h4, h3] at h2
  rw [h2] at h1
  rw [pow_one] at h1
  rw [h1]
  have e1 : r * b ^ 2 = r * F b (b ^ 2) + (r * r + r) := by
    have e0 : r * (F b (b ^ 2) + (r + 1)) = r * F b (b ^ 2) + (r * r + r) := by ring
    rw [← e0, h5]
  have e2 : (r + 1 + k) * r = r * r + r + k * r := by ring
  have e3 : k * b = 2 * (k * r) + k := by rw [hb]; ring
  omega

end BowDraw.OddBase
