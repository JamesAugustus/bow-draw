import Bowdraw.Main

namespace BowDraw

def T (c : ℕ) : ℕ := 2 * c * (2 * c * (c - 1) + c)

theorem dA (c d2 d1 d0 : ℕ) (hc : 1 ≤ c) (h2 : d2 < c) (h1 : d1 < c) (h0 : d0 < 2 * c) :
    -4 * (c : ℤ) ^ 2 + 2 ≤ G (2 * c) (2 * c * (2 * c * d2 + d1) + d0) ∧
      -4 * (c : ℤ) ^ 2 + 3 ≤ G (2 * c) (2 * c * (2 * c * d2 + d1) + d0)
        + s (2 * c) (2 * c * (2 * c * d2 + d1) + d0) := by
  have C1 : (1 : ℤ) ≤ c := by exact_mod_cast hc
  have D1 : (d1 : ℤ) ≤ c - 1 := by omega
  have D2 : (d2 : ℤ) ≤ c - 1 := by omega
  have D0n : (0 : ℤ) ≤ d0 := Int.natCast_nonneg _
  have D1n : (0 : ℤ) ≤ d1 := Int.natCast_nonneg _
  have D2n : (0 : ℤ) ≤ d2 := Int.natCast_nonneg _
  have p1 := mul_nonneg (by linarith : (0 : ℤ) ≤ c) (by linarith : (0 : ℤ) ≤ (c : ℤ) - 1 - d1)
  have p2 := mul_nonneg (by linarith : (0 : ℤ) ≤ c) (by linarith : (0 : ℤ) ≤ (c : ℤ) - 1 - d2)
  rw [G_three c d2 d1 d0 hc (by omega) (by omega) h0,
    s_three c d2 d1 d0 hc (by omega) (by omega) h0, sig_neg c d2 h2, sig_neg c d1 h1,
    sub_neg_cast c d2 h2, sub_neg_cast c d1 h1]
  by_cases a0 : c ≤ d0
  · have D0 : (c : ℤ) ≤ d0 := by exact_mod_cast a0
    rw [sub_pos_cast c d0 a0, sig_pos c d0 a0]
    push_cast
    constructor <;> nlinarith [p1, p2]
  · have D0 : (d0 : ℤ) ≤ c - 1 := by omega
    rw [sub_neg_cast c d0 (by omega), sig_neg c d0 (by omega)]
    push_cast
    constructor <;> nlinarith [p1, p2]

theorem dB (c d2 d1 d0 : ℕ) (hc : 1 ≤ c) (h2 : d2 < c) (h1 : c ≤ d1) (h1u : d1 < 2 * c)
    (h0 : d0 < 2 * c) :
    (-4 * (c : ℤ) ^ 2 + 1 ≤ G (2 * c) (2 * c * (2 * c * d2 + d1) + d0)) ∧
    (-4 * (c : ℤ) ^ 2 + 2 ≤ G (2 * c) (2 * c * (2 * c * d2 + d1) + d0)
        + s (2 * c) (2 * c * (2 * c * d2 + d1) + d0)) ∧
    (G (2 * c) (2 * c * (2 * c * d2 + d1) + d0) = -4 * (c : ℤ) ^ 2 + 1 ↔
      d2 + 1 = c ∧ d1 = c ∧ d0 ≤ c) ∧
    (G (2 * c) (2 * c * (2 * c * d2 + d1) + d0)
        + s (2 * c) (2 * c * (2 * c * d2 + d1) + d0) = -4 * (c : ℤ) ^ 2 + 2 ↔
      d2 + 1 = c ∧ d1 = c ∧ d0 < c) := by
  have C1 : (1 : ℤ) ≤ c := by exact_mod_cast hc
  have D1l : (c : ℤ) ≤ d1 := by exact_mod_cast h1
  have D2 : (d2 : ℤ) ≤ c - 1 := by omega
  have D2n : (0 : ℤ) ≤ d2 := Int.natCast_nonneg _
  have pX := mul_nonneg (by linarith : (0 : ℤ) ≤ 2 * (c : ℤ) - 2)
    (by linarith : (0 : ℤ) ≤ (d1 : ℤ) - c)
  have pY := mul_nonneg (by linarith : (0 : ℤ) ≤ 2 * (c : ℤ))
    (by linarith : (0 : ℤ) ≤ (c : ℤ) - 1 - d2)
  rw [G_three c d2 d1 d0 hc (by omega) h1u h0,
    s_three c d2 d1 d0 hc (by omega) h1u h0, sig_neg c d2 h2, sig_pos c d1 h1,
    sub_neg_cast c d2 h2, sub_pos_cast c d1 h1]
  by_cases a0 : c ≤ d0
  · have D0 : (c : ℤ) ≤ d0 := by exact_mod_cast a0
    rw [sub_pos_cast c d0 a0, sig_pos c d0 a0]
    push_cast
    refine ⟨by nlinarith [pX, pY], by nlinarith [pX, pY], ⟨?_, ?_⟩, ⟨?_, ?_⟩⟩
    · intro h
      have e1 : (d1 : ℤ) = c := by nlinarith [pX, pY]
      have e2 : (d2 : ℤ) + 1 = c := by nlinarith [pX, pY]
      have e0 : (d0 : ℤ) = c := by nlinarith [pX, pY]
      exact ⟨by omega, by omega, by omega⟩
    · rintro ⟨r2, r1, r0⟩
      have e1 : (d1 : ℤ) = c := by omega
      have e2 : (d2 : ℤ) = c - 1 := by omega
      have e0 : (d0 : ℤ) = c := by omega
      rw [e1, e2, e0]
      ring
    · intro h
      exfalso
      nlinarith [pX, pY]
    · rintro ⟨_, _, r0⟩
      omega
  · have D0 : (d0 : ℤ) ≤ c - 1 := by omega
    have D0n : (0 : ℤ) ≤ d0 := Int.natCast_nonneg _
    rw [sub_neg_cast c d0 (by omega), sig_neg c d0 (by omega)]
    push_cast
    refine ⟨by nlinarith [pX, pY], by nlinarith [pX, pY], ⟨?_, ?_⟩, ⟨?_, ?_⟩⟩
    · intro h
      have e1 : (d1 : ℤ) = c := by nlinarith [pX, pY]
      have e2 : (d2 : ℤ) + 1 = c := by nlinarith [pX, pY]
      exact ⟨by omega, by omega, by omega⟩
    · rintro ⟨r2, r1, r0⟩
      have e1 : (d1 : ℤ) = c := by omega
      have e2 : (d2 : ℤ) = c - 1 := by omega
      rw [e1, e2]
      ring
    · intro h
      have e1 : (d1 : ℤ) = c := by nlinarith [pX, pY]
      have e2 : (d2 : ℤ) + 1 = c := by nlinarith [pX, pY]
      exact ⟨by omega, by omega, by omega⟩
    · rintro ⟨r2, r1, r0⟩
      have e1 : (d1 : ℤ) = c := by omega
      have e2 : (d2 : ℤ) = c - 1 := by omega
      rw [e1, e2]
      ring

theorem dC (c d2 d1 d0 : ℕ) (hc : 2 ≤ c) (h2 : c ≤ d2) (h2u : d2 < 2 * c) (h1 : d1 < c)
    (h0 : d0 < 2 * c) :
    -4 * (c : ℤ) ^ 2 + 2 ≤ G (2 * c) (2 * c * (2 * c * d2 + d1) + d0) ∧
      -4 * (c : ℤ) ^ 2 + 3 ≤ G (2 * c) (2 * c * (2 * c * d2 + d1) + d0)
        + s (2 * c) (2 * c * (2 * c * d2 + d1) + d0) := by
  have C2 : (2 : ℤ) ≤ c := by exact_mod_cast hc
  have D2l : (c : ℤ) ≤ d2 := by exact_mod_cast h2
  have D1n : (0 : ℤ) ≤ d1 := Int.natCast_nonneg _
  have e0n : (0 : ℤ) ≤ ((d0 - c : ℕ) : ℤ) := Int.natCast_nonneg _
  have S0n : (0 : ℤ) ≤ (sig c d0 : ℤ) := Int.natCast_nonneg _
  have k1 : (0 : ℤ) ≤ 8 * (c : ℤ) ^ 2 - 2 * c - 1 := by nlinarith
  have p1 := mul_nonneg k1 (by linarith : (0 : ℤ) ≤ (d2 : ℤ) - c)
  have p2 := mul_nonneg (by linarith : (0 : ℤ) ≤ 2 * (c : ℤ) - 1) D1n
  have p3 := mul_nonneg (by linarith : (0 : ℤ) ≤ (c : ℤ) - 2) (by linarith : (0 : ℤ) ≤ (c : ℤ))
  rw [G_three c d2 d1 d0 (by omega) h2u (by omega) h0,
    s_three c d2 d1 d0 (by omega) h2u (by omega) h0, sig_pos c d2 h2, sig_neg c d1 h1,
    sub_pos_cast c d2 h2, sub_neg_cast c d1 h1]
  push_cast
  constructor <;> nlinarith [p1, p2, p3]

theorem dD (c d2 d1 d0 : ℕ) (hc : 1 ≤ c) (h2 : c ≤ d2) (h2u : d2 < 2 * c) (h1 : c ≤ d1)
    (h1u : d1 < 2 * c) (h0 : d0 < 2 * c) :
    -4 * (c : ℤ) ^ 2 + 2 ≤ G (2 * c) (2 * c * (2 * c * d2 + d1) + d0) ∧
      -4 * (c : ℤ) ^ 2 + 3 ≤ G (2 * c) (2 * c * (2 * c * d2 + d1) + d0)
        + s (2 * c) (2 * c * (2 * c * d2 + d1) + d0) := by
  have C1 : (1 : ℤ) ≤ c := by exact_mod_cast hc
  have D2l : (c : ℤ) ≤ d2 := by exact_mod_cast h2
  have D1l : (c : ℤ) ≤ d1 := by exact_mod_cast h1
  have D0n : (0 : ℤ) ≤ d0 := Int.natCast_nonneg _
  have e0n : (0 : ℤ) ≤ ((d0 - c : ℕ) : ℤ) := Int.natCast_nonneg _
  have S0n : (0 : ℤ) ≤ (sig c d0 : ℤ) := Int.natCast_nonneg _
  have k1 : (0 : ℤ) ≤ 8 * (c : ℤ) ^ 2 - 2 * c - 1 := by nlinarith
  have p1 := mul_nonneg k1 (by linarith : (0 : ℤ) ≤ (d2 : ℤ) - c)
  have p2 := mul_nonneg (by linarith : (0 : ℤ) ≤ 6 * (c : ℤ) - 1)
    (by linarith : (0 : ℤ) ≤ (d1 : ℤ) - c)
  have p3 := mul_nonneg (by linarith : (0 : ℤ) ≤ (c : ℤ) - 1) (by linarith : (0 : ℤ) ≤ (c : ℤ))
  rw [G_three c d2 d1 d0 hc h2u h1u h0,
    s_three c d2 d1 d0 hc h2u h1u h0, sig_pos c d2 h2, sig_pos c d1 h1,
    sub_pos_cast c d2 h2, sub_pos_cast c d1 h1]
  push_cast
  constructor <;> nlinarith [p1, p2, p3]

theorem depth_back (c d0 : ℕ) (hc : 2 ≤ c) :
    (d0 ≤ c → G (2 * c) (T c + d0) = -4 * (c : ℤ) ^ 2 + 1) ∧
    (d0 < c → G (2 * c) (T c + d0) + s (2 * c) (T c + d0) = -4 * (c : ℤ) ^ 2 + 2) := by
  constructor
  · intro h
    obtain ⟨_, _, i1, _⟩ := dB c (c - 1) c d0 (by omega) (by omega) (le_refl _) (by omega)
      (by omega)
    exact i1.mpr ⟨by omega, rfl, h⟩
  · intro h
    obtain ⟨_, _, _, i2⟩ := dB c (c - 1) c d0 (by omega) (by omega) (le_refl _) (by omega)
      (by omega)
    exact i2.mpr ⟨by omega, rfl, h⟩

theorem depth_strict (c M : ℕ) (hc : 2 ≤ c)
    (g1 : -4 * (c : ℤ) ^ 2 + 2 ≤ G (2 * c) M)
    (g2 : -4 * (c : ℤ) ^ 2 + 3 ≤ G (2 * c) M + s (2 * c) M) :
    (-4 * (c : ℤ) ^ 2 + 1 ≤ G (2 * c) M) ∧
    (-4 * (c : ℤ) ^ 2 + 2 ≤ G (2 * c) M + s (2 * c) M) ∧
    (G (2 * c) M = -4 * (c : ℤ) ^ 2 + 1 ↔ ∃ d0, d0 ≤ c ∧ M = T c + d0) ∧
    (G (2 * c) M + s (2 * c) M = -4 * (c : ℤ) ^ 2 + 2 ↔ ∃ d0, d0 < c ∧ M = T c + d0) := by
  refine ⟨by linarith, by linarith, ⟨?_, ?_⟩, ⟨?_, ?_⟩⟩
  · intro h; exfalso; linarith
  · rintro ⟨d0, h, rfl⟩
    exact (depth_back c d0 hc).1 h
  · intro h; exfalso; linarith
  · rintro ⟨d0, h, rfl⟩
    exact (depth_back c d0 hc).2 h

theorem depth_N (c N : ℕ) (hc : 2 ≤ c) (hN : 1 ≤ N) :
    (-4 * (c : ℤ) ^ 2 + 1 ≤ G (2 * c) N) ∧
    (-4 * (c : ℤ) ^ 2 + 2 ≤ G (2 * c) N + s (2 * c) N) ∧
    (G (2 * c) N = -4 * (c : ℤ) ^ 2 + 1 ↔ ∃ d0, d0 ≤ c ∧ N = T c + d0) ∧
    (G (2 * c) N + s (2 * c) N = -4 * (c : ℤ) ^ 2 + 2 ↔ ∃ d0, d0 < c ∧ N = T c + d0) := by
  have C2 : (2 : ℤ) ≤ c := by exact_mod_cast hc
  have Csq : (4 : ℤ) ≤ (c : ℤ) ^ 2 := by nlinarith
  by_cases hbig : 2 * c * (2 * c * (2 * c)) ≤ N
  · have g := four_all c (by omega) N hbig
    have sn : (0 : ℤ) ≤ (s (2 * c) N : ℤ) := Int.natCast_nonneg _
    exact depth_strict c N hc (by linarith) (by linarith)
  · have hbig' : N < 2 * c * (2 * c * (2 * c)) := by omega
    obtain ⟨d2, d1, d0, h2, h1, h0, rfl⟩ := digits3 c N (by omega) hbig'
    by_cases a2 : d2 < c
    · by_cases a1 : d1 < c
      · obtain ⟨g1, g2⟩ := dA c d2 d1 d0 (by omega) a2 a1 h0
        exact depth_strict c _ hc g1 g2
      · obtain ⟨g1, g2, i1, i2⟩ := dB c d2 d1 d0 (by omega) a2 (by omega) h1 h0
        refine ⟨g1, g2, ⟨?_, ?_⟩, ⟨?_, ?_⟩⟩
        · intro h
          obtain ⟨r2, r1, r0⟩ := i1.mp h
          refine ⟨d0, r0, ?_⟩
          obtain rfl : d2 = c - 1 := by omega
          obtain rfl : d1 = c := r1
          rfl
        · rintro ⟨d0', h, e⟩
          rw [e]
          exact (depth_back c d0' hc).1 h
        · intro h
          obtain ⟨r2, r1, r0⟩ := i2.mp h
          refine ⟨d0, r0, ?_⟩
          obtain rfl : d2 = c - 1 := by omega
          obtain rfl : d1 = c := r1
          rfl
        · rintro ⟨d0', h, e⟩
          rw [e]
          exact (depth_back c d0' hc).2 h
    · by_cases a1 : d1 < c
      · obtain ⟨g1, g2⟩ := dC c d2 d1 d0 hc (by omega) h2 a1 h0
        exact depth_strict c _ hc g1 g2
      · obtain ⟨g1, g2⟩ := dD c d2 d1 d0 (by omega) (by omega) h2 (by omega) h1 h0
        exact depth_strict c _ hc g1 g2

theorem depth_even_c (c : ℕ) (hc : 2 ≤ c) (k : ℕ) (hk : 1 ≤ k) :
    k ≤ E (2 * c) k + ((2 * c) ^ 2 - 2) ∧
    (E (2 * c) k + ((2 * c) ^ 2 - 2) = k ↔
      (2 * c) ^ 3 - (2 * c) ^ 2 - 1 ≤ k ∧ k ≤ (2 * c) ^ 3 - (2 * c) ^ 2 + 2 * c - 1) := by
  have hQ : (2 * c) ^ 2 = 4 * (c * c) := by ring
  have hR : (2 * c) ^ 3 = 8 * (c * c * c) := by ring
  have hT : T c + 2 * (c * c) = 4 * (c * c * c) := by
    unfold T
    obtain ⟨j, rfl⟩ : ∃ j, c = j + 1 := ⟨c - 1, by omega⟩
    simp only [Nat.add_sub_cancel]
    ring
  have hQ4 : 4 ≤ c * c := by nlinarith
  have hRQ : 2 * (c * c) ≤ c * c * c := by nlinarith [Nat.mul_le_mul_right (c * c) hc]
  have hZ : (c : ℤ) ^ 2 = (c : ℤ) * (c : ℤ) := by ring
  rw [hQ, hR]
  rcases Nat.even_or_odd' k with ⟨N, rfl | rfl⟩
  · have p := prop_three_even c (by omega) N
    push_cast at p
    obtain ⟨_, g2, _, i2⟩ := depth_N c N hc (by omega)
    rw [hZ] at g2 i2
    refine ⟨by omega, ⟨?_, ?_⟩⟩
    · intro h
      obtain ⟨d0, hd, hN⟩ := i2.mp (by omega)
      omega
    · rintro ⟨h1, h2⟩
      have := i2.mpr ⟨N - T c, by omega, by omega⟩
      omega
  · have p := prop_three_odd c (by omega) N
    push_cast at p
    obtain ⟨g1, _, i1, _⟩ := depth_N c (N + 1) hc (by omega)
    rw [hZ] at g1 i1
    refine ⟨by omega, ⟨?_, ?_⟩⟩
    · intro h
      obtain ⟨d0, hd, hN⟩ := i1.mp (by omega)
      omega
    · rintro ⟨h1, h2⟩
      have := i1.mpr ⟨N + 1 - T c, by omega, by omega⟩
      omega

theorem depth_even (n : ℕ) (h4 : 4 ≤ n) (heven : n % 2 = 0) (k : ℕ) (hk : 1 ≤ k) :
    k ≤ E n k + (n ^ 2 - 2) ∧
    (E n k + (n ^ 2 - 2) = k ↔ n ^ 3 - n ^ 2 - 1 ≤ k ∧ k ≤ n ^ 3 - n ^ 2 + n - 1) := by
  obtain ⟨c, rfl⟩ : ∃ c, n = 2 * c := ⟨n / 2, by omega⟩
  exact depth_even_c c (by omega) k hk

end BowDraw
