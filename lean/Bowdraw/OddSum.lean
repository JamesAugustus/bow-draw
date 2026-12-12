import Bowdraw.OddCarry

namespace BowDraw.OddBase

open BowDraw

theorem pow_odd {b r : ℕ} (hb : b = 2 * r + 1) (J : ℕ) : ∃ p, b ^ J = 2 * p + 1 :=
  (show Odd b from ⟨r, hb⟩).pow

theorem F_add_block {b r : ℕ} (hb : b = 2 * r + 1) (J p d : ℕ) (hP : b ^ J = 2 * p + 1)
    (hd : d < b) : ∀ y, y ≤ b ^ J → F b (d * b ^ J + y) = F b (d * b ^ J) + F b y +
      (if r < d then y else if d = r then y - (p + 1) else 0) := by
  intro y
  induction y with
  | zero => intro _; rw [F_zero]; split_ifs <;> simp
  | succ y ih =>
    intro hy
    have h1 := F_succ b (d * b ^ J + y)
    have h2 := F_succ b y
    have h3 := kap_block hb J y d (by omega) hd
    have h4 := ih (by omega)
    rw [show d * b ^ J + (y + 1) = d * b ^ J + y + 1 from rfl]
    split_ifs at h3 h4 ⊢ <;> omega

theorem F_mul_low {b r : ℕ} (hb : b = 2 * r + 1) (J p : ℕ) (hP : b ^ J = 2 * p + 1) :
    ∀ d, d ≤ r → F b (d * b ^ J) = d * F b (b ^ J) := by
  intro d
  induction d with
  | zero => intro _; simp [F_zero]
  | succ d ih =>
    intro hd
    have h := F_add_block hb J p d hP (by omega) (b ^ J) le_rfl
    rw [ite_eq_right (by omega), ite_eq_right (by omega)] at h
    rw [Nat.succ_mul, Nat.succ_mul, h, ih (by omega)]
    omega

theorem F_mul_high {b r : ℕ} (hb : b = 2 * r + 1) (J p : ℕ) (hP : b ^ J = 2 * p + 1) :
    ∀ e, r + 1 + e ≤ b →
      F b ((r + 1 + e) * b ^ J) = (r + 1 + e) * F b (b ^ J) + p + e * b ^ J := by
  intro e
  induction e with
  | zero =>
    intro _
    have h := F_add_block hb J p r hP (by omega) (b ^ J) le_rfl
    rw [ite_eq_right (by omega), ite_eq_left rfl, F_mul_low hb J p hP r le_rfl] at h
    have e1 : (r + 1 + 0) * b ^ J = r * b ^ J + b ^ J := by ring
    have e2 : (r + 1 + 0) * F b (b ^ J) = r * F b (b ^ J) + F b (b ^ J) := by ring
    rw [e1, e2, h]
    omega
  | succ e ih =>
    intro he
    have h := F_add_block hb J p (r + 1 + e) hP (by omega) (b ^ J) le_rfl
    rw [ite_eq_left (by omega), ih (by omega)] at h
    have e1 : (r + 1 + (e + 1)) * b ^ J = (r + 1 + e) * b ^ J + b ^ J := by ring
    have e2 : (r + 1 + (e + 1)) * F b (b ^ J) = (r + 1 + e) * F b (b ^ J) + F b (b ^ J) := by
      ring
    have e3 : (e + 1) * b ^ J = e * b ^ J + b ^ J := by ring
    rw [e1, e2, e3, h]
    omega

theorem F_block_low {b r : ℕ} (hb : b = 2 * r + 1) (J p : ℕ) (hP : b ^ J = 2 * p + 1)
    (d y : ℕ) (hd : d < r) (hy : y ≤ b ^ J) :
    F b (d * b ^ J + y) = d * F b (b ^ J) + F b y := by
  have h := F_add_block hb J p d hP (by omega) y hy
  rw [ite_eq_right (by omega), ite_eq_right (by omega), F_mul_low hb J p hP d (by omega)] at h
  omega

theorem F_block_mid {b r : ℕ} (hb : b = 2 * r + 1) (J p : ℕ) (hP : b ^ J = 2 * p + 1)
    (y : ℕ) (hy : y ≤ b ^ J) :
    F b (r * b ^ J + y) = r * F b (b ^ J) + F b y + (y - (p + 1)) := by
  have h := F_add_block hb J p r hP (by omega) y hy
  rw [ite_eq_right (by omega), ite_eq_left rfl, F_mul_low hb J p hP r le_rfl] at h
  omega

theorem F_block_high {b r : ℕ} (hb : b = 2 * r + 1) (J p : ℕ) (hP : b ^ J = 2 * p + 1)
    (e y : ℕ) (he : r + 1 + e < b) (hy : y ≤ b ^ J) :
    F b ((r + 1 + e) * b ^ J + y) =
      (r + 1 + e) * F b (b ^ J) + p + e * b ^ J + F b y + y := by
  have h := F_add_block hb J p (r + 1 + e) hP he y hy
  rw [ite_eq_left (by omega), F_mul_high hb J p hP e (by omega)] at h
  omega

theorem W_succ {b r : ℕ} (hb : b = 2 * r + 1) (J p : ℕ) (hP : b ^ J = 2 * p + 1) :
    F b (b ^ (J + 1)) = b * F b (b ^ J) + p + r * b ^ J := by
  have h := F_mul_high hb J p hP r (by omega)
  have e : r + 1 + r = b := by omega
  rw [e] at h
  rw [pow_succ, Nat.mul_comm, h]

theorem F_ge {b r : ℕ} (hb : b = 2 * r + 1) (J : ℕ) (d y : ℕ) (hd : d < b) (hy : y ≤ b ^ J) :
    d * F b (b ^ J) + F b y ≤ F b (d * b ^ J + y) := by
  obtain ⟨p, hP⟩ := pow_odd hb J
  rcases Nat.lt_trichotomy d r with h | rfl | h
  · rw [F_block_low hb J p hP d y h hy]
  · rw [F_block_mid hb J p hP y hy]; omega
  · obtain ⟨e, rfl⟩ : ∃ e, d = r + 1 + e := ⟨d - r - 1, by omega⟩
    rw [F_block_high hb J p hP e y hd hy]; omega

theorem decomp {b P N : ℕ} (hb : 1 ≤ b) (hP : 0 < P) (hN : N ≤ b * P) :
    ∃ d y, d < b ∧ y ≤ P ∧ N = d * P + y := by
  by_cases h : N = b * P
  · refine ⟨b - 1, P, by omega, le_rfl, ?_⟩
    obtain ⟨c, rfl⟩ : ∃ c, b = c + 1 := ⟨b - 1, by omega⟩
    rw [h, Nat.add_sub_cancel, Nat.succ_mul]
  · refine ⟨N / P, N % P, ?_, (Nat.mod_lt _ hP).le, ?_⟩
    · rw [Nat.div_lt_iff_lt_mul hP]; omega
    · rw [Nat.mul_comm]; exact (Nat.div_add_mod N P).symm

theorem deficit_up {b r : ℕ} (hb : b = 2 * r + 1) (J p δ c : ℕ) (hP : b ^ J = 2 * p + 1)
    (hW : F b (b ^ J) + δ = b ^ J) (hδ : δ ≤ p + c) (hc : ∀ y, y ≤ b ^ J → y ≤ F b y + c) :
    ∀ N, N ≤ b ^ (J + 1) → N ≤ F b N + (r * δ + c) := by
  intro N hN
  have hN' : N ≤ b * b ^ J := by rw [pow_succ, Nat.mul_comm] at hN; exact hN
  obtain ⟨d, y, hd, hy, rfl⟩ := decomp (by omega) (by omega) hN'
  have hcy := hc y hy
  rcases Nat.lt_trichotomy d r with h | rfl | h
  · rw [F_block_low hb J p hP d y h hy]
    have e1 : d * b ^ J = d * F b (b ^ J) + d * δ := by rw [← Nat.mul_add, hW]
    have e2 := Nat.mul_le_mul_right δ h.le
    omega
  · rw [F_block_mid hb J p hP y hy]
    have e1 : d * b ^ J = d * F b (b ^ J) + d * δ := by rw [← Nat.mul_add, hW]
    omega
  · obtain ⟨e, rfl⟩ : ∃ e, d = r + 1 + e := ⟨d - r - 1, by omega⟩
    rw [F_block_high hb J p hP e y hd hy]
    have e1 : (r + 1 + e) * b ^ J = (r + 1 + e) * F b (b ^ J) + (r * δ + δ + e * δ) := by
      have e3 : (r + 1 + e) * (F b (b ^ J) + δ) =
          (r + 1 + e) * F b (b ^ J) + (r * δ + δ + e * δ) := by ring
      rw [← e3, hW]
    have e2 := Nat.mul_le_mul_left e (by omega : δ ≤ b ^ J)
    omega

theorem F_le_self {b : ℕ} {P : ℕ} (hn : ∀ y, 2 ≤ y → y ≤ P → F b y + 2 ≤ y) :
    ∀ y, y ≤ P → F b y ≤ y := by
  intro y hy
  by_cases h : 2 ≤ y
  · have := hn y h hy; omega
  · have h01 : y = 0 ∨ y = 1 := by omega
    rcases h01 with rfl | rfl
    · rw [F_zero]
    · rw [F_one]; omega

theorem neg_up {b r : ℕ} (hb : b = 2 * r + 1) (J p δ : ℕ) (hP : b ^ J = 2 * p + 1)
    (hW : F b (b ^ J) + δ = b ^ J) (hδ : 2 ≤ δ)
    (hn : ∀ y, 2 ≤ y → y ≤ b ^ J → F b y + 2 ≤ y) :
    ∀ N, 2 ≤ N → N ≤ r * b ^ J + p + 1 → F b N + 2 ≤ N := by
  intro N hN2 hN
  have hPpos : 0 < b ^ J := by omega
  have hdm := Nat.div_add_mod N (b ^ J)
  have hlt := Nat.mod_lt N hPpos
  have hd : N / b ^ J < r + 1 := by
    rw [Nat.div_lt_iff_lt_mul hPpos, Nat.succ_mul]; omega
  have e0 : N / b ^ J * b ^ J + N % b ^ J = N := by rw [Nat.mul_comm]; exact hdm
  generalize N / b ^ J = d at *
  generalize N % b ^ J = y at *
  subst e0
  have hFy := F_le_self hn y hlt.le
  have e1 : d * b ^ J = d * F b (b ^ J) + d * δ := by rw [← Nat.mul_add, hW]
  by_cases hd0 : d = 0
  · subst hd0
    simp only [Nat.zero_mul, Nat.zero_add] at hN2 ⊢
    exact hn y hN2 hlt.le
  · have e2 : δ ≤ d * δ := Nat.le_mul_of_pos_left δ (by omega)
    by_cases hdr : d < r
    · rw [F_block_low hb J p hP d y hdr hlt.le]; omega
    · obtain rfl : d = r := by omega
      rw [F_block_mid hb J p hP y hlt.le]; omega

theorem big_step {b r : ℕ} (hb : b = 2 * r + 1) (J c : ℕ)
    (hW : b ^ J + c ≤ F b (b ^ J)) (hc : ∀ y, y ≤ b ^ J → y ≤ F b y + c) :
    (b ^ (J + 1) + c ≤ F b (b ^ (J + 1))) ∧ (∀ y, y ≤ b ^ (J + 1) → y ≤ F b y + c) ∧
      (∀ N, b ^ J ≤ N → N ≤ b ^ (J + 1) → N ≤ F b N) := by
  obtain ⟨p, hP⟩ := pow_odd hb J
  have eb : b ^ (J + 1) = b * b ^ J := by ring
  have key : ∀ d y, d < b → y ≤ b ^ J → 1 ≤ d → d * b ^ J + y ≤ F b (d * b ^ J + y) := by
    intro d y hd hy hd1
    have h1 := F_ge hb J d y hd hy
    have h2 := Nat.mul_le_mul_left d hW
    have h3 : c ≤ d * c := Nat.le_mul_of_pos_left c (by omega)
    have h4 := hc y hy
    rw [Nat.mul_add] at h2
    omega
  refine ⟨?_, ?_, ?_⟩
  · rw [W_succ hb J p hP]
    have h2 := Nat.mul_le_mul_left b hW
    have h3 : c ≤ b * c := Nat.le_mul_of_pos_left c (by omega)
    rw [Nat.mul_add] at h2
    omega
  · intro N hN
    rw [eb] at hN
    obtain ⟨d, y, hd, hy, rfl⟩ := decomp (by omega) (by omega) hN
    by_cases hd0 : d = 0
    · subst hd0
      simp only [Nat.zero_mul, Nat.zero_add]
      exact hc y hy
    · have := key d y hd hy (by omega); omega
  · intro N hN1 hN
    rw [eb] at hN
    obtain ⟨d, y, hd, hy, rfl⟩ := decomp (by omega) (by omega) hN
    by_cases hd0 : d = 0
    · subst hd0
      simp only [Nat.zero_mul, Nat.zero_add] at hN1 ⊢
      obtain rfl : y = b ^ J := by omega
      omega
    · exact key d y hd hy (by omega)

theorem big_all {b r : ℕ} (hb : b = 2 * r + 1) (c : ℕ)
    (hW : b ^ 3 + c ≤ F b (b ^ 3)) (hc : ∀ y, y ≤ b ^ 3 → y ≤ F b y + c) :
    ∀ J, (b ^ (J + 3) + c ≤ F b (b ^ (J + 3)) ∧ (∀ y, y ≤ b ^ (J + 3) → y ≤ F b y + c)) ∧
      ∀ N, b ^ 3 ≤ N → N ≤ b ^ (J + 3) → N ≤ F b N := by
  intro J
  induction J with
  | zero =>
    refine ⟨⟨hW, hc⟩, ?_⟩
    intro N h1 h2
    obtain rfl : N = b ^ 3 := by simp only [Nat.zero_add] at h2; omega
    omega
  | succ J ih =>
    obtain ⟨⟨i1, i2⟩, i3⟩ := ih
    obtain ⟨s1, s2, s3⟩ := big_step hb (J + 3) c i1 i2
    refine ⟨⟨s1, s2⟩, ?_⟩
    intro N h1 h2
    by_cases h : N ≤ b ^ (J + 3)
    · exact i3 N h1 h
    · exact s3 N (by omega) h2

theorem big {b r : ℕ} (hb : b = 2 * r + 1) (hr : 1 ≤ r) (c : ℕ)
    (hW : b ^ 3 + c ≤ F b (b ^ 3)) (hc : ∀ y, y ≤ b ^ 3 → y ≤ F b y + c) :
    ∀ N, b ^ 3 ≤ N → N ≤ F b N := by
  intro N hN
  have h1 : N < b ^ N := Nat.lt_pow_self (by omega)
  have h2 : b ^ N ≤ b ^ (N + 3) := Nat.pow_le_pow_right (by omega) (by omega)
  exact (big_all hb c hW hc N).2 N hN (by omega)

theorem F_mono_one {b A B : ℕ} (hk : ∀ h, A ≤ h → h < B → 1 ≤ kap b h) (N : ℕ) (hA : A ≤ N) :
    ∀ N', N ≤ N' → N' ≤ B → F b N + (N' - N) ≤ F b N' := by
  intro N' hN
  induction N', hN using Nat.le_induction with
  | base => intro _; omega
  | succ N' hN' ih =>
    intro hB
    have h1 := F_succ b N'
    have h2 := hk N' (by omega) (by omega)
    have h3 := ih (by omega)
    omega

theorem F_mono_two {b A B : ℕ} (hk : ∀ h, A ≤ h → h < B → 2 ≤ kap b h) (N : ℕ) (hA : A ≤ N) :
    ∀ N', N ≤ N' → N' ≤ B → F b N + 2 * (N' - N) ≤ F b N' := by
  intro N' hN
  induction N', hN using Nat.le_induction with
  | base => intro _; omega
  | succ N' hN' ih =>
    intro hB
    have h1 := F_succ b N'
    have h2 := hk N' (by omega) (by omega)
    have h3 := ih (by omega)
    omega

end BowDraw.OddBase
