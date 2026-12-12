import Bowdraw.Odd

namespace BowDraw.OddBase

open BowDraw

theorem def_all {b r : ℕ} (hb : b = 2 * r + 1) (hr : 1 ≤ r) :
    ∀ N, N ≤ F b N + (2 * (r * r) + 3 * r + 1) := by
  intro N
  have e : r * (r + 1) = r * r + r := by ring
  by_cases h : N ≤ b ^ 3
  · have := def3 hb N h
    omega
  · have := big3 hb hr N (by omega)
    omega

theorem F_half {b r : ℕ} (hb : b = 2 * r + 1) :
    F b (r * b ^ 2 + (2 * (r * r) + 2 * r + 1)) + (2 * (r * r) + 3 * r + 1) =
      r * b ^ 2 + (2 * (r * r) + 2 * r + 1) := by
  have eQ : b ^ 2 = 4 * (r * r) + 4 * r + 1 := by rw [hb]; ring
  have h1 := F_block_mid hb 2 (2 * (r * r) + 2 * r) (hP2 hb) (2 * (r * r) + 2 * r + 1)
    (by omega)
  have e0 : r * b ^ 1 + (r + 1) = 2 * (r * r) + 2 * r + 1 := by rw [pow_one, hb]; ring
  have h2 := F_block_mid hb 1 r (hP1 hb) (r + 1) (by rw [pow_one]; omega)
  have h3 := F_digit hb (r + 1) (by omega)
  have h4 := hW1 hb
  have h5 := hW2 hb
  rw [e0, h4, h3] at h2
  rw [h1, h2]
  have e1 : r * b ^ 2 = r * F b (b ^ 2) + (r * r + r) := by
    have e2 : r * (F b (b ^ 2) + (r + 1)) = r * F b (b ^ 2) + (r * r + r) := by ring
    rw [← e2, h5]
  omega

end BowDraw.OddBase

namespace BowDraw

theorem depth_odd (n : Nat) (h3 : 3 <= n) (hodd : n % 2 = 1) :
    (forall k, 1 <= k -> k <= E n k + (n - 1) * (n + 2)) /\
      E n (n ^ 3 - 1) + (n - 1) * (n + 2) = n ^ 3 - 1 := by
  obtain ⟨r, hb⟩ : ∃ r, n = 2 * r + 1 := ⟨n / 2, by omega⟩
  have hr : 1 ≤ r := by omega
  have eD : (n - 1) * (n + 2) = 4 * (r * r) + 6 * r := by
    rw [hb, Nat.add_sub_cancel]; ring
  have eC : n ^ 3 = 2 * (r * n ^ 2 + (2 * (r * r) + 2 * r)) + 1 := by rw [hb]; ring
  rw [eD]
  constructor
  · intro k _
    obtain ⟨m, rfl | rfl⟩ : ∃ m, k = 2 * m ∨ k = 2 * m + 1 := ⟨k / 2, by omega⟩
    · rw [OddBase.E_even h3 hodd]
      have := OddBase.def_all hb hr (m + 1)
      omega
    · rw [OddBase.E_odd h3 hodd]
      have a1 := OddBase.def_all hb hr (m + 1)
      have a2 := OddBase.def_all hb hr (m + 2)
      omega
  · have e1 : n ^ 3 - 1 = 2 * (r * n ^ 2 + (2 * (r * r) + 2 * r)) := by omega
    rw [e1, OddBase.E_even h3 hodd]
    have h := OddBase.F_half hb
    rw [show r * n ^ 2 + (2 * (r * r) + 2 * r + 1) = r * n ^ 2 + (2 * (r * r) + 2 * r) + 1
      from rfl] at h
    omega

end BowDraw

