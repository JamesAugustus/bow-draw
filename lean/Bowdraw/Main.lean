import Bowdraw.Even
import Bowdraw.Odd

namespace BowDraw

theorem ord_lo (c d2 d1 d0 : ℕ) (hc : 1 ≤ c) (h2 : d2 < c) (h1 : d1 < 2 * c) (h0 : d0 < 2 * c) :
    2 * c * (2 * c * d2 + d1) + d0 < mstar c := by
  have a1 := Nat.mul_le_mul_left (c * c) (by omega : d2 + 1 ≤ c)
  have a2 := Nat.mul_le_mul_left c (by omega : d1 + 1 ≤ 2 * c)
  have : 2 * c * (2 * c * d2 + d1) + d0 < 2 * c * (2 * c * c + c) := by nlinarith
  unfold mstar; omega

theorem ord_C (c d1 d0 : ℕ) (hc : 1 ≤ c) (h1 : d1 < c) (h0 : d0 < 2 * c) :
    2 * c * (2 * c * c + d1) + d0 < mstar c := by
  have a2 := Nat.mul_le_mul_left c (by omega : d1 + 1 ≤ c)
  have : 2 * c * (2 * c * c + d1) + d0 < 2 * c * (2 * c * c + c) := by nlinarith
  unfold mstar; omega

theorem ord_ii (c d1 d0 : ℕ) (hc : 1 ≤ c) (h1 : c < d1) :
    mstar c < 2 * c * (2 * c * c + d1) + d0 := by
  have a2 := Nat.mul_le_mul_left c (by omega : c + 1 ≤ d1)
  have : 2 * c * (2 * c * c + c) + c ≤ 2 * c * (2 * c * c + d1) + d0 := by nlinarith
  unfold mstar; omega

theorem ord_hi (c d2 d1 d0 : ℕ) (hc : 1 ≤ c) (h2 : c < d2) :
    mstar c < 2 * c * (2 * c * d2 + d1) + d0 := by
  have a1 := Nat.mul_le_mul_left (c * c) (by omega : c + 1 ≤ d2)
  have a3 := Nat.mul_le_mul_left c hc
  have : 2 * c * (2 * c * c + c) + c ≤ 2 * c * (2 * c * d2 + d1) + d0 := by nlinarith
  unfold mstar; omega

theorem ord_big (c N : ℕ) (hc : 1 ≤ c) (hN : 2 * c * (2 * c * (2 * c)) ≤ N) : mstar c < N := by
  have a3 := Nat.mul_le_mul_left c hc
  have a4 := Nat.mul_le_mul_left (c * c) hc
  have : 2 * c * (2 * c * c + c) + c ≤ N := by nlinarith
  unfold mstar; omega

theorem sign_N_ord (c N : ℕ) (hc : 1 ≤ c) (hN : 1 ≤ N) :
    (N < mstar c ∧ G (2 * c) N ≤ -2 ∧ G (2 * c) N + s (2 * c) N ≤ -1) ∨
    (N = mstar c ∧ G (2 * c) N = -2 ∧ s (2 * c) N = 2) ∨
    (mstar c < N ∧ 0 ≤ G (2 * c) N ∧ 1 ≤ G (2 * c) N + s (2 * c) N) := by
  by_cases hbig : 2 * c * (2 * c * (2 * c)) ≤ N
  · right; right
    have := four_all c hc N hbig
    have sn : (0 : ℤ) ≤ (s (2 * c) N : ℤ) := Int.natCast_nonneg _
    exact ⟨ord_big c N hc hbig, by linarith, by linarith⟩
  · have hbig' : N < 2 * c * (2 * c * (2 * c)) := by omega
    obtain ⟨d2, d1, d0, h2, h1, h0, rfl⟩ := digits3 c N hc hbig'
    rcases Nat.lt_trichotomy d2 c with a2 | a2 | a2
    · left
      refine ⟨ord_lo c d2 d1 d0 hc a2 h1 h0, ?_⟩
      by_cases a1 : d1 < c
      · refine one_A c d2 d1 d0 hc a2 a1 h0 ?_
        by_contra h
        have hz : d2 = 0 ∧ d1 = 0 ∧ d0 = 0 := by omega
        obtain ⟨rfl, rfl, rfl⟩ := hz
        simp at hN
      · exact one_B c d2 d1 d0 hc a2 (by omega) h1 h0
    · have a2' := a2.symm
      subst a2'
      rcases Nat.lt_trichotomy d1 c with a1 | a1 | a1
      · left; exact ⟨ord_C c d1 d0 hc a1 h0, one_C c d1 d0 hc a1 h0⟩
      · have a1' := a1.symm
        subst a1'
        by_cases a0 : d0 + 1 < c
        · left
          refine ⟨?_, one_D c d0 hc a0⟩
          unfold mstar; omega
        · by_cases a0e : d0 + 1 = c
          · right; left
            obtain ⟨g, sv⟩ := step_two c d0 hc a0e
            refine ⟨?_, g, sv⟩
            unfold mstar; omega
          · right; right
            refine ⟨?_, after_of (three_i c d0 hc (by omega) h0)⟩
            unfold mstar; omega
      · right; right
        exact ⟨ord_ii c d1 d0 hc a1, after_of (three_ii c d1 d0 hc a1 h1 h0)⟩
    · right; right
      refine ⟨ord_hi c d2 d1 d0 hc a2, ?_⟩
      by_cases a1 : d1 < c
      · exact after_of (three_iii c d2 d1 d0 hc a2 h2 a1 h0)
      · exact after_of (three_iv c d2 d1 d0 hc a2 h2 (by omega) h1 h0)

theorem sign_even (c : ℕ) (hc : 1 ≤ c) (k : ℕ) (hk : 1 ≤ k) :
    (k < a (2 * c) → E (2 * c) k < k) ∧ (a (2 * c) < k → k < E (2 * c) k) := by
  rw [a_even c hc]
  rcases Nat.even_or_odd' k with ⟨N, rfl | rfl⟩
  · have p := prop_three_even c hc N
    push_cast at p
    rcases sign_N_ord c N hc (by omega) with ⟨o, _, h⟩ | ⟨o, g, sv⟩ | ⟨o, _, h⟩
    · constructor <;> intro _ <;> omega
    · constructor <;> intro _ <;> omega
    · constructor <;> intro _ <;> omega
  · have p := prop_three_odd c hc N
    push_cast at p
    rcases sign_N_ord c (N + 1) hc (by omega) with ⟨o, h, _⟩ | ⟨o, g, sv⟩ | ⟨o, h, _⟩
    · constructor <;> intro _ <;> omega
    · constructor <;> intro _ <;> omega
    · constructor <;> intro _ <;> omega

theorem main_theorem : MainTheorem := by
  intro n hn k
  rcases Nat.even_or_odd' n with ⟨c, rfl | rfl⟩
  · exact main_even c (by omega) k
  · exact main_odd (2 * c + 1) (by omega) (by omega) k

theorem sign_theorem : SignTheorem := by
  intro n hn k hk
  rcases Nat.even_or_odd' n with ⟨c, rfl | rfl⟩
  · exact sign_even c (by omega) k hk
  · exact sign_odd (2 * c + 1) (by omega) (by omega) k hk

theorem bow_draw (n : ℕ) (hn : 2 ≤ n) (k : ℕ) : (1 ≤ k ∧ E n k = k) ↔ k = a n :=
  main_theorem n hn k

end BowDraw
