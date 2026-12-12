import Bowdraw.BaseTwo

namespace BowDraw

def s (b h : ℕ) : ℕ := (Nat.digits b h).countP (fun d => decide (b ≤ 2 * d))

def t (b h : ℕ) : ℕ := ((Nat.digits b h).takeWhile (fun d => decide (d + 1 = b))).length

theorem s_zero (b : ℕ) : s b 0 = 0 := by simp [s]

theorem t_zero (b : ℕ) : t b 0 = 0 := by simp [t]

theorem s_pos (b h : ℕ) (hb : 1 < b) (hh : 0 < h) :
    s b h = s b (h / b) + if b ≤ 2 * (h % b) then 1 else 0 := by
  simp [s, Nat.digits_def' hb hh, List.countP_cons]

theorem t_pos (b h : ℕ) (hb : 1 < b) (hh : 0 < h) :
    t b h = if h % b + 1 = b then t b (h / b) + 1 else 0 := by
  unfold t
  rw [Nat.digits_def' hb hh, List.takeWhile_cons]
  by_cases hd : h % b + 1 = b
  · simp [hd]
  · simp [hd]

theorem succ_low (b h : ℕ) (hd : h % b + 1 < b) :
    (h + 1) % b = h % b + 1 ∧ (h + 1) / b = h / b := by
  have hb : 0 < b := by omega
  have e : h + 1 = b * (h / b) + (h % b + 1) := by
    have := Nat.div_add_mod h b; omega
  constructor
  · rw [e, Nat.mul_add_mod, Nat.mod_eq_of_lt hd]
  · rw [e, Nat.mul_add_div hb, Nat.div_eq_of_lt hd]
    simp

theorem succ_high (b h : ℕ) (hb : 0 < b) (hd : h % b + 1 = b) :
    (h + 1) % b = 0 ∧ (h + 1) / b = h / b + 1 := by
  have e : h + 1 = b * (h / b + 1) := by
    have := Nat.div_add_mod h b; rw [Nat.mul_add]; omega
  constructor
  · rw [e, Nat.mul_mod_right]
  · rw [e, Nat.mul_div_cancel_left _ hb]

theorem prop_one (c : ℕ) (hc : 1 ≤ c) :
    ∀ f h e, e ≤ 1 → h ≤ f → carriesAux (2 * c) f h h e = s (2 * c) h := by
  intro f
  induction f with
  | zero =>
    intro h e _ hf
    have : h = 0 := by omega
    subst this
    simp [carriesAux, s_zero]
  | succ f ih =>
    intro h e he hf
    rw [carriesAux_succ]
    by_cases h0 : h = 0
    · subst h0; simp [s_zero]
    · rw [if_neg (by omega)]
      have hlt : h % (2 * c) < 2 * c := Nat.mod_lt _ (by omega)
      have hdiv : h / (2 * c) ≤ f := by
        have := Nat.div_lt_self (by omega : 0 < h) (by omega : 1 < 2 * c)
        omega
      rw [s_pos (2 * c) h (by omega) (by omega)]
      by_cases hd : 2 * c ≤ 2 * (h % (2 * c))
      · rw [if_pos (by omega), if_pos hd, ih _ 1 (le_refl _) hdiv]; omega
      · rw [if_neg (by omega), if_neg hd, ih _ 0 (by omega) hdiv]; omega

theorem carries_self (c h : ℕ) (hc : 1 ≤ c) : carries (2 * c) h h = s (2 * c) h :=
  prop_one c hc (h + h) h 0 (by omega) (by omega)

theorem t_le_s (c : ℕ) (hc : 1 ≤ c) : ∀ f h, h ≤ f → t (2 * c) h ≤ s (2 * c) h := by
  intro f
  induction f with
  | zero => intro h hf; have : h = 0 := by omega
            subst this; simp [s_zero, t_zero]
  | succ f ih =>
    intro h hf
    by_cases h0 : h = 0
    · subst h0; simp [s_zero, t_zero]
    · have hdiv : h / (2 * c) ≤ f := by
        have := Nat.div_lt_self (by omega : 0 < h) (by omega : 1 < 2 * c)
        omega
      have := ih _ hdiv
      rw [s_pos (2 * c) h (by omega) (by omega), t_pos (2 * c) h (by omega) (by omega)]
      by_cases hd : h % (2 * c) + 1 = 2 * c
      · rw [if_pos hd, if_pos (by omega)]; omega
      · rw [if_neg hd]; omega

theorem prop_two (c : ℕ) (hc : 1 ≤ c) :
    ∀ f h, h + 1 ≤ f →
      carriesAux (2 * c) f h (h + 1) 0 + t (2 * c) h = s (2 * c) h := by
  intro f
  induction f with
  | zero => intro h hf; omega
  | succ f ih =>
    intro h hf
    rw [carriesAux_succ, if_neg (by omega)]
    have hlt : h % (2 * c) < 2 * c := Nat.mod_lt _ (by omega)
    by_cases hd : h % (2 * c) + 1 = 2 * c
    · have h0 : 0 < h := by
        by_contra hz
        have : h = 0 := by omega
        subst this; simp at hd; omega
      obtain ⟨m1, m2⟩ := succ_high (2 * c) h (by omega) hd
      have hdiv : h / (2 * c) + 1 ≤ f := by
        have := Nat.div_lt_self h0 (by omega : 1 < 2 * c)
        omega
      rw [m1, m2, if_neg (by omega), s_pos (2 * c) h (by omega) h0,
        t_pos (2 * c) h (by omega) h0, if_pos hd, if_pos (by omega)]
      have := ih _ hdiv
      omega
    · obtain ⟨m1, m2⟩ := succ_low (2 * c) h (by omega)
      rw [m1, m2]
      by_cases h0 : h = 0
      · subst h0
        have e0 : (0 : ℕ) % (2 * c) = 0 := Nat.zero_mod _
        have e1 : (0 : ℕ) / (2 * c) = 0 := Nat.zero_div _
        rw [e0, e1, if_neg (by omega), prop_one c hc f 0 0 (by omega) (by omega)]
        simp [s_zero, t_zero]
      · have hdiv : h / (2 * c) ≤ f := by
          have := Nat.div_lt_self (by omega : 0 < h) (by omega : 1 < 2 * c)
          omega
        rw [s_pos (2 * c) h (by omega) (by omega), t_pos (2 * c) h (by omega) (by omega),
          if_neg hd]
        by_cases hd2 : 2 * c ≤ 2 * (h % (2 * c))
        · rw [if_pos (by omega), if_pos hd2, prop_one c hc f _ 1 (le_refl _) hdiv]; omega
        · rw [if_neg (by omega), if_neg hd2, prop_one c hc f _ 0 (by omega) hdiv]; omega

theorem carries_succ (c h : ℕ) (hc : 1 ≤ c) :
    carries (2 * c) h (h + 1) + t (2 * c) h = s (2 * c) h :=
  prop_two c hc (h + (h + 1)) h (by omega)

def G (b : ℕ) : ℕ → ℤ
  | 0 => 0
  | N + 1 => G b N + 2 * (s b N : ℤ) - 2 - (t b N : ℤ)

theorem G_succ (b N : ℕ) : G b (N + 1) = G b N + 2 * (s b N : ℤ) - 2 - (t b N : ℤ) := rfl

theorem E_odd_row (b N : ℕ) : E b (2 * N + 1) = E b (2 * N) + carries b N (N + 1) := by
  rw [E_succ]
  have e1 : (2 * N + 1) / 2 = N := by omega
  have e2 : (2 * N + 2) / 2 = N + 1 := by omega
  rw [e1, e2]

theorem E_even_row (b N : ℕ) :
    E b (2 * (N + 1)) = E b (2 * N + 1) + carries b (N + 1) (N + 1) := by
  rw [show 2 * (N + 1) = 2 * N + 1 + 1 by ring, E_succ]
  have e1 : (2 * N + 1 + 1) / 2 = N + 1 := by omega
  have e2 : (2 * N + 1 + 2) / 2 = N + 1 := by omega
  rw [e1, e2]

theorem prop_three_even (c : ℕ) (hc : 1 ≤ c) :
    ∀ N, (E (2 * c) (2 * N) : ℤ) - 2 * N = G (2 * c) N + s (2 * c) N := by
  intro N
  induction N with
  | zero => simp [E, G, s_zero]
  | succ N ih =>
    have r1 := E_odd_row (2 * c) N
    have r2 := E_even_row (2 * c) N
    have c1 := carries_succ c N hc
    have c2 := carries_self c (N + 1) hc
    rw [G_succ]
    push_cast
    omega

theorem prop_three_odd (c : ℕ) (hc : 1 ≤ c) (N : ℕ) :
    (E (2 * c) (2 * N + 1) : ℤ) - (2 * N + 1) = G (2 * c) (N + 1) + 1 := by
  have r1 := E_odd_row (2 * c) N
  have c1 := carries_succ c N hc
  have p := prop_three_even c hc N
  rw [G_succ]
  omega

def W (b : ℕ) : ℕ → ℤ
  | 0 => 0
  | N + 1 => W b N + 2 * (s b N : ℤ) - 2

def L (b : ℕ) : ℕ → ℤ
  | 0 => 0
  | N + 1 => L b N + (t b N : ℤ)

theorem W_succ (b N : ℕ) : W b (N + 1) = W b N + 2 * (s b N : ℤ) - 2 := rfl

theorem L_succ (b N : ℕ) : L b (N + 1) = L b N + (t b N : ℤ) := rfl

theorem G_eq (b : ℕ) : ∀ N, G b N = W b N - L b N := by
  intro N
  induction N with
  | zero => simp [G, W, L]
  | succ N ih => rw [G_succ, W_succ, L_succ, ih]; ring

theorem s_digit (b M r : ℕ) (hb : 1 < b) (hr : r < b) :
    s b (b * M + r) = s b M + if b ≤ 2 * r then 1 else 0 := by
  by_cases h0 : b * M + r = 0
  · have hr0 : r = 0 := by omega
    have hM : M = 0 := by
      rcases Nat.eq_zero_or_pos M with h | h
      · exact h
      · have := Nat.mul_pos (by omega : 0 < b) h; omega
    subst hr0; subst hM
    simp [s_zero]; omega
  · rw [s_pos b _ hb (by omega), Nat.mul_add_mod, Nat.mod_eq_of_lt hr,
      Nat.mul_add_div (by omega), Nat.div_eq_of_lt hr, Nat.add_zero]

theorem t_digit (b M r : ℕ) (hb : 1 < b) (hr : r < b) :
    t b (b * M + r) = if r + 1 = b then t b M + 1 else 0 := by
  by_cases h0 : b * M + r = 0
  · have hr0 : r = 0 := by omega
    rw [h0, t_zero, if_neg (by omega)]
  · rw [t_pos b _ hb (by omega), Nat.mul_add_mod, Nat.mod_eq_of_lt hr,
      Nat.mul_add_div (by omega), Nat.div_eq_of_lt hr]
    simp

theorem W_partial (c M : ℕ) (hc : 1 ≤ c) : ∀ r, r ≤ 2 * c →
    W (2 * c) (2 * c * M + r) =
      W (2 * c) (2 * c * M) + (r : ℤ) * (2 * (s (2 * c) M : ℤ) - 2) + 2 * ((r - c : ℕ) : ℤ) := by
  intro r
  induction r with
  | zero => intro _; simp
  | succ r ih =>
    intro hr
    have e : W (2 * c) (2 * c * M + (r + 1)) =
        W (2 * c) (2 * c * M + r) + 2 * (s (2 * c) (2 * c * M + r) : ℤ) - 2 := rfl
    rw [e, ih (by omega), s_digit (2 * c) M r (by omega) (by omega)]
    have h1 : ((r + 1 - c : ℕ) : ℤ) = ((r - c : ℕ) : ℤ) + (if 2 * c ≤ 2 * r then 1 else 0) := by
      split_ifs <;> omega
    rw [h1]
    push_cast
    split_ifs <;> ring

theorem W_mul (c : ℕ) (hc : 1 ≤ c) :
    ∀ M, W (2 * c) (2 * c * M) = 2 * c * W (2 * c) M + 2 * c * M := by
  intro M
  induction M with
  | zero => simp [W]
  | succ M ih =>
    have p := W_partial c M hc (2 * c) (le_refl _)
    rw [show 2 * c * M + 2 * c = 2 * c * (M + 1) by ring] at p
    have h1 : ((2 * c - c : ℕ) : ℤ) = c := by omega
    rw [p, ih, W_succ, h1]
    push_cast
    ring

theorem W_digit (c M r : ℕ) (hc : 1 ≤ c) (hr : r ≤ 2 * c) :
    W (2 * c) (2 * c * M + r) =
      2 * c * W (2 * c) M + 2 * c * M + (r : ℤ) * (2 * (s (2 * c) M : ℤ) - 2)
        + 2 * ((r - c : ℕ) : ℤ) := by
  rw [W_partial c M hc r hr, W_mul c hc]

theorem L_partial (c M : ℕ) (hc : 1 ≤ c) : ∀ r, r < 2 * c →
    L (2 * c) (2 * c * M + r) = L (2 * c) (2 * c * M) := by
  intro r
  induction r with
  | zero => intro _; simp
  | succ r ih =>
    intro hr
    have e : L (2 * c) (2 * c * M + (r + 1)) =
        L (2 * c) (2 * c * M + r) + (t (2 * c) (2 * c * M + r) : ℤ) := rfl
    rw [e, ih (by omega), t_digit (2 * c) M r (by omega) (by omega), if_neg (by omega)]
    simp

theorem L_mul (c : ℕ) (hc : 1 ≤ c) : ∀ M, L (2 * c) (2 * c * M) = M + L (2 * c) M := by
  intro M
  induction M with
  | zero => simp [L]
  | succ M ih =>
    have e : L (2 * c) (2 * c * M + (2 * c - 1) + 1) =
        L (2 * c) (2 * c * M + (2 * c - 1)) + (t (2 * c) (2 * c * M + (2 * c - 1)) : ℤ) := rfl
    rw [show 2 * c * M + (2 * c - 1) + 1 = 2 * c * (M + 1) by
      rw [Nat.mul_add]; omega] at e
    rw [e, L_partial c M hc _ (by omega), t_digit (2 * c) M _ (by omega) (by omega),
      if_pos (by omega), ih, L_succ]
    push_cast
    ring

theorem L_digit (c M r : ℕ) (hc : 1 ≤ c) (hr : r < 2 * c) :
    L (2 * c) (2 * c * M + r) = M + L (2 * c) M := by
  rw [L_partial c M hc r hr, L_mul c hc]

theorem W_one (c d : ℕ) (hc : 1 ≤ c) (hd : d ≤ 2 * c) :
    W (2 * c) d = -2 * (d : ℤ) + 2 * ((d - c : ℕ) : ℤ) := by
  have h := W_digit c 0 d hc hd
  rw [show 2 * c * 0 + d = d by simp] at h
  rw [h, show W (2 * c) 0 = 0 from rfl, s_zero]
  push_cast
  ring

theorem s_one (c d : ℕ) (hc : 1 ≤ c) (hd : d < 2 * c) :
    s (2 * c) d = if 2 * c ≤ 2 * d then 1 else 0 := by
  have h := s_digit (2 * c) 0 d (by omega) hd
  rw [show 2 * c * 0 + d = d by simp, s_zero] at h
  simpa using h

theorem L_one (c d : ℕ) (hc : 1 ≤ c) (hd : d < 2 * c) : L (2 * c) d = 0 := by
  have h := L_digit c 0 d hc hd
  rw [show 2 * c * 0 + d = d by simp, show L (2 * c) 0 = 0 from rfl] at h
  simpa using h

def sig (c d : ℕ) : ℕ := if 2 * c ≤ 2 * d then 1 else 0

theorem s_three (c d2 d1 d0 : ℕ) (hc : 1 ≤ c) (h2 : d2 < 2 * c) (h1 : d1 < 2 * c)
    (h0 : d0 < 2 * c) :
    s (2 * c) (2 * c * (2 * c * d2 + d1) + d0) = sig c d2 + sig c d1 + sig c d0 := by
  rw [s_digit (2 * c) _ d0 (by omega) h0, s_digit (2 * c) d2 d1 (by omega) h1, s_one c d2 hc h2]
  rfl

theorem G_three (c d2 d1 d0 : ℕ) (hc : 1 ≤ c) (h2 : d2 < 2 * c) (h1 : d1 < 2 * c)
    (h0 : d0 < 2 * c) :
    G (2 * c) (2 * c * (2 * c * d2 + d1) + d0) =
      8 * (c : ℤ) ^ 2 * ((d2 - c : ℕ) : ℤ) + 4 * c * (sig c d2 : ℤ) * d1 - 2 * c * d1
        + 4 * c * ((d1 - c : ℕ) : ℤ) + 2 * ((sig c d2 : ℤ) + sig c d1 - 1) * d0
        + 2 * ((d0 - c : ℕ) : ℤ) - 2 * c * d2 - d1 - d2 := by
  rw [G_eq, W_digit c _ d0 hc (by omega), L_digit c _ d0 hc h0,
    W_digit c d2 d1 hc (by omega), L_digit c d2 d1 hc h1,
    s_digit (2 * c) d2 d1 (by omega) h1, W_one c d2 hc (by omega), L_one c d2 hc h2,
    s_one c d2 hc h2]
  unfold sig
  push_cast
  ring

theorem sig_pos (c d : ℕ) (h : c ≤ d) : sig c d = 1 := by
  unfold sig; rw [if_pos (by omega)]

theorem sig_neg (c d : ℕ) (h : d < c) : sig c d = 0 := by
  unfold sig; rw [if_neg (by omega)]

theorem sub_pos_cast (c d : ℕ) (h : c ≤ d) : ((d - c : ℕ) : ℤ) = (d : ℤ) - c := by omega

theorem sub_neg_cast (c d : ℕ) (h : d < c) : ((d - c : ℕ) : ℤ) = 0 := by omega

theorem step_two (c d0 : ℕ) (hc : 1 ≤ c) (hd : d0 + 1 = c) :
    G (2 * c) (2 * c * (2 * c * c + c) + d0) = -2 ∧
      s (2 * c) (2 * c * (2 * c * c + c) + d0) = 2 := by
  constructor
  · rw [G_three c c c d0 hc (by omega) (by omega) (by omega), sig_pos c c (le_refl _),
      sub_pos_cast c c (le_refl _), sub_neg_cast c d0 (by omega)]
    have : (c : ℤ) = d0 + 1 := by omega
    rw [this]; push_cast; ring
  · rw [s_three c c c d0 hc (by omega) (by omega) (by omega), sig_pos c c (le_refl _),
      sig_neg c d0 (by omega)]

theorem sig_le (c d : ℕ) : sig c d ≤ 1 := by
  unfold sig; split_ifs <;> omega

theorem one_A (c d2 d1 d0 : ℕ) (hc : 1 ≤ c) (h2 : d2 < c) (h1 : d1 < c) (h0 : d0 < 2 * c)
    (hpos : 1 ≤ d2 + d1 + d0) :
    G (2 * c) (2 * c * (2 * c * d2 + d1) + d0) ≤ -2 ∧
      G (2 * c) (2 * c * (2 * c * d2 + d1) + d0)
        + s (2 * c) (2 * c * (2 * c * d2 + d1) + d0) ≤ -1 := by
  have C1 : (1 : ℤ) ≤ c := by exact_mod_cast hc
  have e0n : (0 : ℤ) ≤ ((d0 - c : ℕ) : ℤ) := Int.natCast_nonneg _
  have e0u : ((d0 - c : ℕ) : ℤ) ≤ (c : ℤ) - 1 := by omega
  have D0n : (0 : ℤ) ≤ d0 := Int.natCast_nonneg _
  have S0 : sig c d0 ≤ 1 := sig_le c d0
  have D1n : (0 : ℤ) ≤ d1 := Int.natCast_nonneg _
  have D2n : (0 : ℤ) ≤ d2 := Int.natCast_nonneg _
  have hp : (1 : ℤ) ≤ (d2 : ℤ) + d1 + d0 := by exact_mod_cast hpos
  rw [G_three c d2 d1 d0 hc (by omega) (by omega) h0,
    s_three c d2 d1 d0 hc (by omega) (by omega) h0, sig_neg c d2 h2, sig_neg c d1 h1,
    sub_neg_cast c d2 h2, sub_neg_cast c d1 h1]
  by_cases hd : c ≤ d0
  · rw [sig_pos c d0 hd, sub_pos_cast c d0 hd]
    push_cast
    constructor <;> nlinarith [mul_nonneg (by linarith : (0 : ℤ) ≤ c) D1n,
      mul_nonneg (by linarith : (0 : ℤ) ≤ c) D2n]
  · rw [sig_neg c d0 (by omega), sub_neg_cast c d0 (by omega)]
    push_cast
    constructor <;> nlinarith [mul_nonneg (by linarith : (0 : ℤ) ≤ (c : ℤ) - 1) D1n,
      mul_nonneg (by linarith : (0 : ℤ) ≤ (c : ℤ) - 1) D2n]

theorem one_B (c d2 d1 d0 : ℕ) (hc : 1 ≤ c) (h2 : d2 < c) (h1 : c ≤ d1) (h1u : d1 < 2 * c)
    (h0 : d0 < 2 * c) :
    G (2 * c) (2 * c * (2 * c * d2 + d1) + d0) ≤ -2 ∧
      G (2 * c) (2 * c * (2 * c * d2 + d1) + d0)
        + s (2 * c) (2 * c * (2 * c * d2 + d1) + d0) ≤ -1 := by
  have C1 : (1 : ℤ) ≤ c := by exact_mod_cast hc
  have e0n : (0 : ℤ) ≤ ((d0 - c : ℕ) : ℤ) := Int.natCast_nonneg _
  have e0u : ((d0 - c : ℕ) : ℤ) ≤ (c : ℤ) - 1 := by omega
  have D0n : (0 : ℤ) ≤ d0 := Int.natCast_nonneg _
  have S0 : sig c d0 ≤ 1 := sig_le c d0
  have D1u : (d1 : ℤ) ≤ 2 * c - 1 := by omega
  have D1l : (c : ℤ) ≤ d1 := by exact_mod_cast h1
  have D2n : (0 : ℤ) ≤ d2 := Int.natCast_nonneg _
  have S0' : (sig c d0 : ℤ) ≤ 1 := by exact_mod_cast S0
  rw [G_three c d2 d1 d0 hc (by omega) h1u h0,
    s_three c d2 d1 d0 hc (by omega) h1u h0, sig_neg c d2 h2, sig_pos c d1 h1,
    sub_neg_cast c d2 h2, sub_pos_cast c d1 h1]
  push_cast
  constructor <;> nlinarith [mul_nonneg (by linarith : (0 : ℤ) ≤ c)
      (by linarith : (0 : ℤ) ≤ 2 * (c : ℤ) - 1 - d1),
    mul_nonneg (by linarith : (0 : ℤ) ≤ c) D2n]

theorem one_C (c d1 d0 : ℕ) (hc : 1 ≤ c) (h1 : d1 < c) (h0 : d0 < 2 * c) :
    G (2 * c) (2 * c * (2 * c * c + d1) + d0) ≤ -2 ∧
      G (2 * c) (2 * c * (2 * c * c + d1) + d0)
        + s (2 * c) (2 * c * (2 * c * c + d1) + d0) ≤ -1 := by
  have C1 : (1 : ℤ) ≤ c := by exact_mod_cast hc
  have e0n : (0 : ℤ) ≤ ((d0 - c : ℕ) : ℤ) := Int.natCast_nonneg _
  have e0u : ((d0 - c : ℕ) : ℤ) ≤ (c : ℤ) - 1 := by omega
  have D0n : (0 : ℤ) ≤ d0 := Int.natCast_nonneg _
  have S0 : sig c d0 ≤ 1 := sig_le c d0
  have D1u : (d1 : ℤ) ≤ c - 1 := by omega
  have D1n : (0 : ℤ) ≤ d1 := Int.natCast_nonneg _
  have S0' : (sig c d0 : ℤ) ≤ 1 := by exact_mod_cast S0
  rw [G_three c c d1 d0 hc (by omega) (by omega) h0,
    s_three c c d1 d0 hc (by omega) (by omega) h0, sig_pos c c (le_refl _), sig_neg c d1 h1,
    sub_pos_cast c c (le_refl _), sub_neg_cast c d1 h1]
  push_cast
  constructor <;> nlinarith [mul_nonneg (by linarith : (0 : ℤ) ≤ c)
      (by linarith : (0 : ℤ) ≤ (c : ℤ) - 1 - d1)]

theorem one_D (c d0 : ℕ) (hc : 1 ≤ c) (h0 : d0 + 1 < c) :
    G (2 * c) (2 * c * (2 * c * c + c) + d0) ≤ -2 ∧
      G (2 * c) (2 * c * (2 * c * c + c) + d0)
        + s (2 * c) (2 * c * (2 * c * c + c) + d0) ≤ -1 := by
  have C1 : (1 : ℤ) ≤ c := by exact_mod_cast hc
  have e0n : (0 : ℤ) ≤ ((d0 - c : ℕ) : ℤ) := Int.natCast_nonneg _
  have e0u : ((d0 - c : ℕ) : ℤ) ≤ (c : ℤ) - 1 := by omega
  have D0n : (0 : ℤ) ≤ d0 := Int.natCast_nonneg _
  have S0 : sig c d0 ≤ 1 := sig_le c d0
  have D0u : (d0 : ℤ) ≤ c - 2 := by omega
  rw [G_three c c c d0 hc (by omega) (by omega) (by omega),
    s_three c c c d0 hc (by omega) (by omega) (by omega), sig_pos c c (le_refl _),
    sig_neg c d0 (by omega), sub_pos_cast c c (le_refl _), sub_neg_cast c d0 (by omega)]
  push_cast
  constructor <;> nlinarith

theorem three_i (c d0 : ℕ) (hc : 1 ≤ c) (h0 : c ≤ d0) (h0u : d0 < 2 * c) :
    0 ≤ G (2 * c) (2 * c * (2 * c * c + c) + d0) ∧
      1 ≤ s (2 * c) (2 * c * (2 * c * c + c) + d0) := by
  have C1 : (1 : ℤ) ≤ c := by exact_mod_cast hc
  have e0n : (0 : ℤ) ≤ ((d0 - c : ℕ) : ℤ) := Int.natCast_nonneg _
  have e0u : ((d0 - c : ℕ) : ℤ) ≤ (c : ℤ) - 1 := by omega
  have D0n : (0 : ℤ) ≤ d0 := Int.natCast_nonneg _
  have S0 : sig c d0 ≤ 1 := sig_le c d0
  have D0l : (c : ℤ) ≤ d0 := by exact_mod_cast h0
  rw [G_three c c c d0 hc (by omega) (by omega) h0u,
    s_three c c c d0 hc (by omega) (by omega) h0u, sig_pos c c (le_refl _),
    sub_pos_cast c c (le_refl _), sub_pos_cast c d0 h0]
  constructor
  · push_cast; nlinarith
  · omega

theorem three_ii (c d1 d0 : ℕ) (hc : 1 ≤ c) (h1 : c < d1) (h1u : d1 < 2 * c)
    (h0 : d0 < 2 * c) :
    0 ≤ G (2 * c) (2 * c * (2 * c * c + d1) + d0) ∧
      1 ≤ s (2 * c) (2 * c * (2 * c * c + d1) + d0) := by
  have C1 : (1 : ℤ) ≤ c := by exact_mod_cast hc
  have e0n : (0 : ℤ) ≤ ((d0 - c : ℕ) : ℤ) := Int.natCast_nonneg _
  have e0u : ((d0 - c : ℕ) : ℤ) ≤ (c : ℤ) - 1 := by omega
  have D0n : (0 : ℤ) ≤ d0 := Int.natCast_nonneg _
  have S0 : sig c d0 ≤ 1 := sig_le c d0
  have D1l : (c : ℤ) + 1 ≤ d1 := by exact_mod_cast h1
  have D1u : (d1 : ℤ) ≤ 2 * c - 1 := by omega
  rw [G_three c c d1 d0 hc (by omega) h1u h0,
    s_three c c d1 d0 hc (by omega) h1u h0, sig_pos c c (le_refl _), sig_pos c d1 (by omega),
    sub_pos_cast c c (le_refl _), sub_pos_cast c d1 (by omega)]
  constructor
  · push_cast
    nlinarith [mul_nonneg (by linarith : (0 : ℤ) ≤ c)
      (by linarith : (0 : ℤ) ≤ (d1 : ℤ) - c - 1)]
  · omega

theorem three_iii (c d2 d1 d0 : ℕ) (hc : 1 ≤ c) (h2 : c < d2) (h2u : d2 < 2 * c)
    (h1 : d1 < c) (h0 : d0 < 2 * c) :
    0 ≤ G (2 * c) (2 * c * (2 * c * d2 + d1) + d0) ∧
      1 ≤ s (2 * c) (2 * c * (2 * c * d2 + d1) + d0) := by
  have C1 : (1 : ℤ) ≤ c := by exact_mod_cast hc
  have e0n : (0 : ℤ) ≤ ((d0 - c : ℕ) : ℤ) := Int.natCast_nonneg _
  have e0u : ((d0 - c : ℕ) : ℤ) ≤ (c : ℤ) - 1 := by omega
  have D0n : (0 : ℤ) ≤ d0 := Int.natCast_nonneg _
  have S0 : sig c d0 ≤ 1 := sig_le c d0
  have D2l : (c : ℤ) + 1 ≤ d2 := by exact_mod_cast h2
  have D2u : (d2 : ℤ) ≤ 2 * c - 1 := by omega
  have D1n : (0 : ℤ) ≤ d1 := Int.natCast_nonneg _
  have D1u : (d1 : ℤ) ≤ c - 1 := by omega
  rw [G_three c d2 d1 d0 hc h2u (by omega) h0,
    s_three c d2 d1 d0 hc h2u (by omega) h0, sig_pos c d2 (by omega), sig_neg c d1 h1,
    sub_pos_cast c d2 (by omega), sub_neg_cast c d1 h1]
  constructor
  · push_cast
    nlinarith [mul_nonneg (sq_nonneg (c : ℤ)) (by linarith : (0 : ℤ) ≤ (d2 : ℤ) - c - 1),
      mul_nonneg (by linarith : (0 : ℤ) ≤ c) (by linarith : (0 : ℤ) ≤ 2 * (c : ℤ) - 1 - d2),
      mul_nonneg (by linarith : (0 : ℤ) ≤ c) D1n, mul_nonneg (by linarith : (0 : ℤ) ≤ (c : ℤ) - 1) (by linarith : (0 : ℤ) ≤ (c : ℤ) - 1)]
  · omega

theorem three_iv (c d2 d1 d0 : ℕ) (hc : 1 ≤ c) (h2 : c < d2) (h2u : d2 < 2 * c)
    (h1 : c ≤ d1) (h1u : d1 < 2 * c) (h0 : d0 < 2 * c) :
    0 ≤ G (2 * c) (2 * c * (2 * c * d2 + d1) + d0) ∧
      1 ≤ s (2 * c) (2 * c * (2 * c * d2 + d1) + d0) := by
  have C1 : (1 : ℤ) ≤ c := by exact_mod_cast hc
  have e0n : (0 : ℤ) ≤ ((d0 - c : ℕ) : ℤ) := Int.natCast_nonneg _
  have e0u : ((d0 - c : ℕ) : ℤ) ≤ (c : ℤ) - 1 := by omega
  have D0n : (0 : ℤ) ≤ d0 := Int.natCast_nonneg _
  have S0 : sig c d0 ≤ 1 := sig_le c d0
  have D2l : (c : ℤ) + 1 ≤ d2 := by exact_mod_cast h2
  have D2u : (d2 : ℤ) ≤ 2 * c - 1 := by omega
  have D1l : (c : ℤ) ≤ d1 := by exact_mod_cast h1
  have D1u : (d1 : ℤ) ≤ 2 * c - 1 := by omega
  rw [G_three c d2 d1 d0 hc h2u h1u h0,
    s_three c d2 d1 d0 hc h2u h1u h0, sig_pos c d2 (by omega), sig_pos c d1 h1,
    sub_pos_cast c d2 (by omega), sub_pos_cast c d1 h1]
  constructor
  · push_cast
    nlinarith [mul_nonneg (sq_nonneg (c : ℤ)) (by linarith : (0 : ℤ) ≤ (d2 : ℤ) - c - 1),
      mul_nonneg (by linarith : (0 : ℤ) ≤ c) (by linarith : (0 : ℤ) ≤ 2 * (c : ℤ) - 1 - d2),
      mul_nonneg (by linarith : (0 : ℤ) ≤ c) (by linarith : (0 : ℤ) ≤ (d1 : ℤ) - c),
      mul_nonneg (by linarith : (0 : ℤ) ≤ (c : ℤ) - 1) (by linarith : (0 : ℤ) ≤ (c : ℤ) - 1)]
  · omega

theorem G_digit (c M r : ℕ) (hc : 1 ≤ c) (hr : r < 2 * c) :
    G (2 * c) (2 * c * M + r) =
      2 * c * G (2 * c) M + (2 * (c : ℤ) - 1) * (L (2 * c) M + M)
        + (r : ℤ) * (2 * (s (2 * c) M : ℤ) - 2) + 2 * ((r - c : ℕ) : ℤ) := by
  rw [G_eq, W_digit c M r hc (by omega), L_digit c M r hc hr, G_eq]
  ring

theorem L_three (c d2 d1 d0 : ℕ) (hc : 1 ≤ c) (h2 : d2 < 2 * c) (h1 : d1 < 2 * c)
    (h0 : d0 < 2 * c) :
    L (2 * c) (2 * c * (2 * c * d2 + d1) + d0) = 2 * (c : ℤ) * d2 + d1 + d2 := by
  rw [L_digit c _ d0 hc h0, L_digit c d2 d1 hc h1, L_one c d2 hc h2]
  push_cast
  ring

theorem four_loa0 (c d2 d1 d0 r : ℕ) (h2l : 1 ≤ d2) (h2 : d2 < c) (h1 : d1 < c) (h0 : d0 < c) (hr : r < 2 * c) :
    1 ≤ G (2 * c) (2 * c * (2 * c * (2 * c * d2 + d1) + d0) + r) := by
  have hc : 1 ≤ c := by omega
  have fk : (0 : ℤ) ≤ (c : ℤ) - 2 := by omega
  have f2 : (0 : ℤ) ≤ (d2 : ℤ) - 1 := by omega
  have f1 : (0 : ℤ) ≤ (c : ℤ) - 1 - (d1 : ℤ) := by omega
  have f0 : (0 : ℤ) ≤ (c : ℤ) - 1 - (d0 : ℤ) := by omega
  have sn : (0 : ℤ) ≤ (s (2 * c) (2 * c * (2 * c * d2 + d1) + d0) : ℤ) := Int.natCast_nonneg _
  have rn : (0 : ℤ) ≤ r := Int.natCast_nonneg _
  have ern : (0 : ℤ) ≤ ((r - c : ℕ) : ℤ) := Int.natCast_nonneg _
  have ru : (r : ℤ) ≤ 2 * c - 1 := by omega
  have fr : (0 : ℤ) ≤ (r : ℤ) * (2 * (s (2 * c) (2 * c * (2 * c * d2 + d1) + d0) : ℤ) - 2) + 2 * ((r - c : ℕ) : ℤ) + 2 * (2 * (c : ℤ) - 1) := by nlinarith [mul_nonneg rn sn]
  rw [G_digit c _ r hc hr,
    G_three c d2 d1 d0 hc (by omega) (by omega) (by omega),
    L_three c d2 d1 d0 hc (by omega) (by omega) (by omega),
    sig_neg c d2 h2,
    sub_neg_cast c d2 h2,
    sig_neg c d1 h1,
    sub_neg_cast c d1 h1,
    sub_neg_cast c d0 h0]
  push_cast
  nlinarith [mul_nonneg (mul_nonneg (mul_nonneg fk fk) fk) f2,
    mul_nonneg (mul_nonneg fk fk) fk,
    mul_nonneg (mul_nonneg fk fk) f2,
    mul_nonneg fk fk,
    mul_nonneg fk f2,
    mul_nonneg fk f1,
    mul_nonneg fk f0]

theorem four_loa1 (c d2 d1 d0 r : ℕ) (h2l : 1 ≤ d2) (h2 : d2 < c) (h1 : d1 < c) (h0l : c ≤ d0) (h0 : d0 < 2 * c) (hr : r < 2 * c) :
    1 ≤ G (2 * c) (2 * c * (2 * c * (2 * c * d2 + d1) + d0) + r) := by
  have hc : 1 ≤ c := by omega
  have fk : (0 : ℤ) ≤ (c : ℤ) - 2 := by omega
  have f2 : (0 : ℤ) ≤ (d2 : ℤ) - 1 := by omega
  have f1 : (0 : ℤ) ≤ (c : ℤ) - 1 - (d1 : ℤ) := by omega
  have f0 : (0 : ℤ) ≤ (d0 : ℤ) - (c : ℤ) := by omega
  have sn : (0 : ℤ) ≤ (s (2 * c) (2 * c * (2 * c * d2 + d1) + d0) : ℤ) := Int.natCast_nonneg _
  have rn : (0 : ℤ) ≤ r := Int.natCast_nonneg _
  have ern : (0 : ℤ) ≤ ((r - c : ℕ) : ℤ) := Int.natCast_nonneg _
  have ru : (r : ℤ) ≤ 2 * c - 1 := by omega
  have fr : (0 : ℤ) ≤ (r : ℤ) * (2 * (s (2 * c) (2 * c * (2 * c * d2 + d1) + d0) : ℤ) - 2) + 2 * ((r - c : ℕ) : ℤ) + 2 * (2 * (c : ℤ) - 1) := by nlinarith [mul_nonneg rn sn]
  rw [G_digit c _ r hc hr,
    G_three c d2 d1 d0 hc (by omega) (by omega) (by omega),
    L_three c d2 d1 d0 hc (by omega) (by omega) (by omega),
    sig_neg c d2 h2,
    sub_neg_cast c d2 h2,
    sig_neg c d1 h1,
    sub_neg_cast c d1 h1,
    sub_pos_cast c d0 h0l]
  push_cast
  nlinarith [mul_nonneg (mul_nonneg (mul_nonneg fk fk) fk) f2,
    mul_nonneg (mul_nonneg fk fk) fk,
    mul_nonneg (mul_nonneg fk fk) f2,
    mul_nonneg fk fk,
    mul_nonneg fk f2,
    mul_nonneg fk f1,
    mul_nonneg fk f0]

theorem four_lob0 (c d2 d1 d0 r : ℕ) (h2l : 1 ≤ d2) (h2 : d2 < c) (h1l : c ≤ d1) (h1 : d1 < 2 * c) (h0 : d0 < c) (hr : r < 2 * c) :
    1 ≤ G (2 * c) (2 * c * (2 * c * (2 * c * d2 + d1) + d0) + r) := by
  have hc : 1 ≤ c := by omega
  have fk : (0 : ℤ) ≤ (c : ℤ) - 2 := by omega
  have f2 : (0 : ℤ) ≤ (d2 : ℤ) - 1 := by omega
  have f1 : (0 : ℤ) ≤ (d1 : ℤ) - (c : ℤ) := by omega
  have f0 : (0 : ℤ) ≤ (d0 : ℤ) - 0 := by omega
  have sn : (0 : ℤ) ≤ (s (2 * c) (2 * c * (2 * c * d2 + d1) + d0) : ℤ) := Int.natCast_nonneg _
  have rn : (0 : ℤ) ≤ r := Int.natCast_nonneg _
  have ern : (0 : ℤ) ≤ ((r - c : ℕ) : ℤ) := Int.natCast_nonneg _
  have ru : (r : ℤ) ≤ 2 * c - 1 := by omega
  have fr : (0 : ℤ) ≤ (r : ℤ) * (2 * (s (2 * c) (2 * c * (2 * c * d2 + d1) + d0) : ℤ) - 2) + 2 * ((r - c : ℕ) : ℤ) + 2 * (2 * (c : ℤ) - 1) := by nlinarith [mul_nonneg rn sn]
  rw [G_digit c _ r hc hr,
    G_three c d2 d1 d0 hc (by omega) (by omega) (by omega),
    L_three c d2 d1 d0 hc (by omega) (by omega) (by omega),
    sig_neg c d2 h2,
    sub_neg_cast c d2 h2,
    sig_pos c d1 h1l,
    sub_pos_cast c d1 h1l,
    sub_neg_cast c d0 h0]
  push_cast
  nlinarith [mul_nonneg (mul_nonneg (mul_nonneg fk fk) fk) f2,
    mul_nonneg (mul_nonneg fk fk) fk,
    mul_nonneg (mul_nonneg fk fk) f2,
    mul_nonneg (mul_nonneg fk fk) f1,
    mul_nonneg fk fk,
    mul_nonneg fk f2,
    mul_nonneg fk f1,
    mul_nonneg fk f0]

theorem four_lob1 (c d2 d1 d0 r : ℕ) (h2l : 1 ≤ d2) (h2 : d2 < c) (h1l : c ≤ d1) (h1 : d1 < 2 * c) (h0l : c ≤ d0) (h0 : d0 < 2 * c) (hr : r < 2 * c) :
    1 ≤ G (2 * c) (2 * c * (2 * c * (2 * c * d2 + d1) + d0) + r) := by
  have hc : 1 ≤ c := by omega
  have fk : (0 : ℤ) ≤ (c : ℤ) - 2 := by omega
  have f2 : (0 : ℤ) ≤ (d2 : ℤ) - 1 := by omega
  have f1 : (0 : ℤ) ≤ (d1 : ℤ) - (c : ℤ) := by omega
  have f0 : (0 : ℤ) ≤ (d0 : ℤ) - (c : ℤ) := by omega
  have sn : (0 : ℤ) ≤ (s (2 * c) (2 * c * (2 * c * d2 + d1) + d0) : ℤ) := Int.natCast_nonneg _
  have rn : (0 : ℤ) ≤ r := Int.natCast_nonneg _
  have ern : (0 : ℤ) ≤ ((r - c : ℕ) : ℤ) := Int.natCast_nonneg _
  have ru : (r : ℤ) ≤ 2 * c - 1 := by omega
  have fr : (0 : ℤ) ≤ (r : ℤ) * (2 * (s (2 * c) (2 * c * (2 * c * d2 + d1) + d0) : ℤ) - 2) + 2 * ((r - c : ℕ) : ℤ) + 2 * (2 * (c : ℤ) - 1) := by nlinarith [mul_nonneg rn sn]
  rw [G_digit c _ r hc hr,
    G_three c d2 d1 d0 hc (by omega) (by omega) (by omega),
    L_three c d2 d1 d0 hc (by omega) (by omega) (by omega),
    sig_neg c d2 h2,
    sub_neg_cast c d2 h2,
    sig_pos c d1 h1l,
    sub_pos_cast c d1 h1l,
    sub_pos_cast c d0 h0l]
  push_cast
  nlinarith [mul_nonneg (mul_nonneg (mul_nonneg fk fk) fk) f2,
    mul_nonneg (mul_nonneg fk fk) fk,
    mul_nonneg (mul_nonneg fk fk) f2,
    mul_nonneg (mul_nonneg fk fk) f1,
    mul_nonneg fk fk,
    mul_nonneg fk f2,
    mul_nonneg fk f1,
    mul_nonneg fk f0]

theorem four_hia0 (c d2 d1 d0 r : ℕ) (hc : 1 ≤ c) (h2l : c ≤ d2) (h2 : d2 < 2 * c) (h1 : d1 < c) (h0 : d0 < c) (hr : r < 2 * c) :
    1 ≤ G (2 * c) (2 * c * (2 * c * (2 * c * d2 + d1) + d0) + r) := by
  have fk : (0 : ℤ) ≤ (c : ℤ) - 1 := by omega
  have f2 : (0 : ℤ) ≤ (d2 : ℤ) - c := by omega
  have f1 : (0 : ℤ) ≤ (d1 : ℤ) - 0 := by omega
  have f0 : (0 : ℤ) ≤ (d0 : ℤ) - 0 := by omega
  have sn : (0 : ℤ) ≤ (s (2 * c) (2 * c * (2 * c * d2 + d1) + d0) : ℤ) := Int.natCast_nonneg _
  have rn : (0 : ℤ) ≤ r := Int.natCast_nonneg _
  have ern : (0 : ℤ) ≤ ((r - c : ℕ) : ℤ) := Int.natCast_nonneg _
  have s1 : 1 ≤ s (2 * c) (2 * c * (2 * c * d2 + d1) + d0) := by
    rw [s_three c d2 d1 d0 hc (by omega) (by omega) (by omega), sig_pos c d2 h2l]; omega
  have s1' : (1 : ℤ) ≤ (s (2 * c) (2 * c * (2 * c * d2 + d1) + d0) : ℤ) := by exact_mod_cast s1
  have fr : (0 : ℤ) ≤ (r : ℤ) * (2 * (s (2 * c) (2 * c * (2 * c * d2 + d1) + d0) : ℤ) - 2) + 2 * ((r - c : ℕ) : ℤ) := by nlinarith [mul_nonneg rn (by linarith : (0 : ℤ) ≤ (s (2 * c) (2 * c * (2 * c * d2 + d1) + d0) : ℤ) - 1)]
  rw [G_digit c _ r hc hr,
    G_three c d2 d1 d0 hc (by omega) (by omega) (by omega),
    L_three c d2 d1 d0 hc (by omega) (by omega) (by omega),
    sig_pos c d2 h2l,
    sub_pos_cast c d2 h2l,
    sig_neg c d1 h1,
    sub_neg_cast c d1 h1,
    sub_neg_cast c d0 h0]
  push_cast
  nlinarith [mul_nonneg (mul_nonneg (mul_nonneg fk fk) fk) fk,
    mul_nonneg (mul_nonneg (mul_nonneg fk fk) fk) f2,
    mul_nonneg (mul_nonneg fk fk) fk,
    mul_nonneg (mul_nonneg fk fk) f2,
    mul_nonneg (mul_nonneg fk fk) f1,
    mul_nonneg fk fk,
    mul_nonneg fk f2,
    mul_nonneg fk f1,
    mul_nonneg fk f0]

theorem four_hia1 (c d2 d1 d0 r : ℕ) (hc : 1 ≤ c) (h2l : c ≤ d2) (h2 : d2 < 2 * c) (h1 : d1 < c) (h0l : c ≤ d0) (h0 : d0 < 2 * c) (hr : r < 2 * c) :
    1 ≤ G (2 * c) (2 * c * (2 * c * (2 * c * d2 + d1) + d0) + r) := by
  have fk : (0 : ℤ) ≤ (c : ℤ) - 1 := by omega
  have f2 : (0 : ℤ) ≤ (d2 : ℤ) - c := by omega
  have f1 : (0 : ℤ) ≤ (d1 : ℤ) - 0 := by omega
  have f0 : (0 : ℤ) ≤ (d0 : ℤ) - (c : ℤ) := by omega
  have sn : (0 : ℤ) ≤ (s (2 * c) (2 * c * (2 * c * d2 + d1) + d0) : ℤ) := Int.natCast_nonneg _
  have rn : (0 : ℤ) ≤ r := Int.natCast_nonneg _
  have ern : (0 : ℤ) ≤ ((r - c : ℕ) : ℤ) := Int.natCast_nonneg _
  have s1 : 1 ≤ s (2 * c) (2 * c * (2 * c * d2 + d1) + d0) := by
    rw [s_three c d2 d1 d0 hc (by omega) (by omega) (by omega), sig_pos c d2 h2l]; omega
  have s1' : (1 : ℤ) ≤ (s (2 * c) (2 * c * (2 * c * d2 + d1) + d0) : ℤ) := by exact_mod_cast s1
  have fr : (0 : ℤ) ≤ (r : ℤ) * (2 * (s (2 * c) (2 * c * (2 * c * d2 + d1) + d0) : ℤ) - 2) + 2 * ((r - c : ℕ) : ℤ) := by nlinarith [mul_nonneg rn (by linarith : (0 : ℤ) ≤ (s (2 * c) (2 * c * (2 * c * d2 + d1) + d0) : ℤ) - 1)]
  rw [G_digit c _ r hc hr,
    G_three c d2 d1 d0 hc (by omega) (by omega) (by omega),
    L_three c d2 d1 d0 hc (by omega) (by omega) (by omega),
    sig_pos c d2 h2l,
    sub_pos_cast c d2 h2l,
    sig_neg c d1 h1,
    sub_neg_cast c d1 h1,
    sub_pos_cast c d0 h0l]
  push_cast
  nlinarith [mul_nonneg (mul_nonneg (mul_nonneg fk fk) fk) fk,
    mul_nonneg (mul_nonneg (mul_nonneg fk fk) fk) f2,
    mul_nonneg (mul_nonneg fk fk) fk,
    mul_nonneg (mul_nonneg fk fk) f2,
    mul_nonneg (mul_nonneg fk fk) f1,
    mul_nonneg fk fk,
    mul_nonneg fk f2,
    mul_nonneg fk f1,
    mul_nonneg fk f0]

theorem four_hib0 (c d2 d1 d0 r : ℕ) (hc : 1 ≤ c) (h2l : c ≤ d2) (h2 : d2 < 2 * c) (h1l : c ≤ d1) (h1 : d1 < 2 * c) (h0 : d0 < c) (hr : r < 2 * c) :
    1 ≤ G (2 * c) (2 * c * (2 * c * (2 * c * d2 + d1) + d0) + r) := by
  have fk : (0 : ℤ) ≤ (c : ℤ) - 1 := by omega
  have f2 : (0 : ℤ) ≤ (d2 : ℤ) - c := by omega
  have f1 : (0 : ℤ) ≤ (d1 : ℤ) - (c : ℤ) := by omega
  have f0 : (0 : ℤ) ≤ (d0 : ℤ) - 0 := by omega
  have sn : (0 : ℤ) ≤ (s (2 * c) (2 * c * (2 * c * d2 + d1) + d0) : ℤ) := Int.natCast_nonneg _
  have rn : (0 : ℤ) ≤ r := Int.natCast_nonneg _
  have ern : (0 : ℤ) ≤ ((r - c : ℕ) : ℤ) := Int.natCast_nonneg _
  have s1 : 1 ≤ s (2 * c) (2 * c * (2 * c * d2 + d1) + d0) := by
    rw [s_three c d2 d1 d0 hc (by omega) (by omega) (by omega), sig_pos c d2 h2l]; omega
  have s1' : (1 : ℤ) ≤ (s (2 * c) (2 * c * (2 * c * d2 + d1) + d0) : ℤ) := by exact_mod_cast s1
  have fr : (0 : ℤ) ≤ (r : ℤ) * (2 * (s (2 * c) (2 * c * (2 * c * d2 + d1) + d0) : ℤ) - 2) + 2 * ((r - c : ℕ) : ℤ) := by nlinarith [mul_nonneg rn (by linarith : (0 : ℤ) ≤ (s (2 * c) (2 * c * (2 * c * d2 + d1) + d0) : ℤ) - 1)]
  rw [G_digit c _ r hc hr,
    G_three c d2 d1 d0 hc (by omega) (by omega) (by omega),
    L_three c d2 d1 d0 hc (by omega) (by omega) (by omega),
    sig_pos c d2 h2l,
    sub_pos_cast c d2 h2l,
    sig_pos c d1 h1l,
    sub_pos_cast c d1 h1l,
    sub_neg_cast c d0 h0]
  push_cast
  nlinarith [mul_nonneg (mul_nonneg (mul_nonneg fk fk) fk) fk,
    mul_nonneg (mul_nonneg (mul_nonneg fk fk) fk) f2,
    mul_nonneg (mul_nonneg fk fk) fk,
    mul_nonneg (mul_nonneg fk fk) f2,
    mul_nonneg (mul_nonneg fk fk) f1,
    mul_nonneg fk fk,
    mul_nonneg fk f2,
    mul_nonneg fk f1,
    mul_nonneg fk f0]

theorem four_hib1 (c d2 d1 d0 r : ℕ) (hc : 1 ≤ c) (h2l : c ≤ d2) (h2 : d2 < 2 * c) (h1l : c ≤ d1) (h1 : d1 < 2 * c) (h0l : c ≤ d0) (h0 : d0 < 2 * c) (hr : r < 2 * c) :
    1 ≤ G (2 * c) (2 * c * (2 * c * (2 * c * d2 + d1) + d0) + r) := by
  have fk : (0 : ℤ) ≤ (c : ℤ) - 1 := by omega
  have f2 : (0 : ℤ) ≤ (d2 : ℤ) - c := by omega
  have f1 : (0 : ℤ) ≤ (d1 : ℤ) - (c : ℤ) := by omega
  have f0 : (0 : ℤ) ≤ (d0 : ℤ) - (c : ℤ) := by omega
  have sn : (0 : ℤ) ≤ (s (2 * c) (2 * c * (2 * c * d2 + d1) + d0) : ℤ) := Int.natCast_nonneg _
  have rn : (0 : ℤ) ≤ r := Int.natCast_nonneg _
  have ern : (0 : ℤ) ≤ ((r - c : ℕ) : ℤ) := Int.natCast_nonneg _
  have s1 : 1 ≤ s (2 * c) (2 * c * (2 * c * d2 + d1) + d0) := by
    rw [s_three c d2 d1 d0 hc (by omega) (by omega) (by omega), sig_pos c d2 h2l]; omega
  have s1' : (1 : ℤ) ≤ (s (2 * c) (2 * c * (2 * c * d2 + d1) + d0) : ℤ) := by exact_mod_cast s1
  have fr : (0 : ℤ) ≤ (r : ℤ) * (2 * (s (2 * c) (2 * c * (2 * c * d2 + d1) + d0) : ℤ) - 2) + 2 * ((r - c : ℕ) : ℤ) := by nlinarith [mul_nonneg rn (by linarith : (0 : ℤ) ≤ (s (2 * c) (2 * c * (2 * c * d2 + d1) + d0) : ℤ) - 1)]
  rw [G_digit c _ r hc hr,
    G_three c d2 d1 d0 hc (by omega) (by omega) (by omega),
    L_three c d2 d1 d0 hc (by omega) (by omega) (by omega),
    sig_pos c d2 h2l,
    sub_pos_cast c d2 h2l,
    sig_pos c d1 h1l,
    sub_pos_cast c d1 h1l,
    sub_pos_cast c d0 h0l]
  push_cast
  nlinarith [mul_nonneg (mul_nonneg (mul_nonneg fk fk) fk) fk,
    mul_nonneg (mul_nonneg (mul_nonneg fk fk) fk) f2,
    mul_nonneg (mul_nonneg fk fk) fk,
    mul_nonneg (mul_nonneg fk fk) f2,
    mul_nonneg (mul_nonneg fk fk) f1,
    mul_nonneg fk fk,
    mul_nonneg fk f2,
    mul_nonneg fk f1,
    mul_nonneg fk f0]

theorem L_nonneg (b : ℕ) : ∀ N, 0 ≤ L b N := by
  intro N
  induction N with
  | zero => simp [L]
  | succ N ih =>
    rw [L_succ]
    have := Int.natCast_nonneg (t b N)
    linarith

theorem digits3 (c M : ℕ) (hc : 1 ≤ c) (hM : M < 2 * c * (2 * c * (2 * c))) :
    ∃ d2 d1 d0, d2 < 2 * c ∧ d1 < 2 * c ∧ d0 < 2 * c ∧ M = 2 * c * (2 * c * d2 + d1) + d0 := by
  refine ⟨M / (2 * c) / (2 * c), M / (2 * c) % (2 * c), M % (2 * c), ?_,
    Nat.mod_lt _ (by omega), Nat.mod_lt _ (by omega), ?_⟩
  · exact Nat.div_lt_of_lt_mul (Nat.div_lt_of_lt_mul hM)
  · have h1 := Nat.div_add_mod M (2 * c)
    have h2 := Nat.div_add_mod (M / (2 * c)) (2 * c)
    rw [h2, h1]

theorem four_digits (c d2 d1 d0 r : ℕ) (hc : 1 ≤ c) (h2l : 1 ≤ d2) (h2 : d2 < 2 * c)
    (h1 : d1 < 2 * c) (h0 : d0 < 2 * c) (hr : r < 2 * c) :
    1 ≤ G (2 * c) (2 * c * (2 * c * (2 * c * d2 + d1) + d0) + r) := by
  by_cases a2 : d2 < c
  · by_cases a1 : d1 < c
    · by_cases a0 : d0 < c
      · exact four_loa0 c d2 d1 d0 r h2l a2 a1 a0 hr
      · exact four_loa1 c d2 d1 d0 r h2l a2 a1 (by omega) h0 hr
    · by_cases a0 : d0 < c
      · exact four_lob0 c d2 d1 d0 r h2l a2 (by omega) h1 a0 hr
      · exact four_lob1 c d2 d1 d0 r h2l a2 (by omega) h1 (by omega) h0 hr
  · by_cases a1 : d1 < c
    · by_cases a0 : d0 < c
      · exact four_hia0 c d2 d1 d0 r hc (by omega) h2 a1 a0 hr
      · exact four_hia1 c d2 d1 d0 r hc (by omega) h2 a1 (by omega) h0 hr
    · by_cases a0 : d0 < c
      · exact four_hib0 c d2 d1 d0 r hc (by omega) h2 (by omega) h1 a0 hr
      · exact four_hib1 c d2 d1 d0 r hc (by omega) h2 (by omega) h1 (by omega) h0 hr

theorem four_all (c : ℕ) (hc : 1 ≤ c) :
    ∀ N, 2 * c * (2 * c * (2 * c)) ≤ N → 1 ≤ G (2 * c) N := by
  intro N
  induction N using Nat.strong_induction_on with
  | _ N ih =>
    intro hN
    have hb : 0 < 2 * c := by omega
    obtain ⟨M, r, hr, rfl⟩ : ∃ M r, r < 2 * c ∧ N = 2 * c * M + r :=
      ⟨N / (2 * c), N % (2 * c), Nat.mod_lt _ hb, (Nat.div_add_mod N (2 * c)).symm⟩
    have hM2 : 2 * c * (2 * c) ≤ M := by
      by_contra h
      have h' : M + 1 ≤ 2 * c * (2 * c) := by omega
      have := Nat.mul_le_mul_left (2 * c) h'
      rw [Nat.mul_add] at this
      omega
    have h4 : 2 * 2 ≤ 2 * c * (2 * c) := Nat.mul_le_mul (by omega) (by omega)
    by_cases hbig : 2 * c * (2 * c * (2 * c)) ≤ M
    · have hlt : M < 2 * c * M + r := by
        have := Nat.mul_le_mul_right M (by omega : 2 ≤ 2 * c)
        omega
      have g := ih M hlt hbig
      rw [G_digit c M r hc hr]
      have Ln := L_nonneg (2 * c) M
      have sn : (0 : ℤ) ≤ (s (2 * c) M : ℤ) := Int.natCast_nonneg _
      have rn : (0 : ℤ) ≤ r := Int.natCast_nonneg _
      have ern : (0 : ℤ) ≤ ((r - c : ℕ) : ℤ) := Int.natCast_nonneg _
      have ru : (r : ℤ) ≤ 2 * c - 1 := by omega
      have C1 : (1 : ℤ) ≤ c := by exact_mod_cast hc
      have M2 : (2 : ℤ) ≤ M := by omega
      nlinarith [mul_nonneg rn sn,
        mul_nonneg (by linarith : (0 : ℤ) ≤ c) (by linarith : (0 : ℤ) ≤ G (2 * c) M - 1),
        mul_nonneg (by linarith : (0 : ℤ) ≤ 2 * (c : ℤ) - 1)
          (by linarith : (0 : ℤ) ≤ L (2 * c) M + M - 2)]
    · have hbig' : M < 2 * c * (2 * c * (2 * c)) := by omega
      obtain ⟨d2, d1, d0, h2, h1, h0, rfl⟩ := digits3 c M hc hbig'
      have h2l : 1 ≤ d2 := by
        by_contra h
        have hz : d2 = 0 := by omega
        subst hz
        simp only [Nat.mul_zero, Nat.zero_add] at hM2
        have := Nat.mul_le_mul_left (2 * c) (by omega : d1 + 1 ≤ 2 * c)
        rw [Nat.mul_add] at this
        omega
      exact four_digits c d2 d1 d0 r hc h2l h2 h1 h0 hr

def mstar (c : ℕ) : ℕ := 2 * c * (2 * c * c + c) + (c - 1)

theorem after_of {g : ℤ} {n : ℕ} (h : 0 ≤ g ∧ 1 ≤ n) : 0 ≤ g ∧ 1 ≤ g + (n : ℤ) := by
  have : (1 : ℤ) ≤ n := by exact_mod_cast h.2
  exact ⟨h.1, by linarith⟩

theorem sign_N (c N : ℕ) (hc : 1 ≤ c) (hN : 1 ≤ N) :
    (G (2 * c) N ≤ -2 ∧ G (2 * c) N + s (2 * c) N ≤ -1) ∨
    (N = mstar c ∧ G (2 * c) N = -2 ∧ s (2 * c) N = 2) ∨
    (0 ≤ G (2 * c) N ∧ 1 ≤ G (2 * c) N + s (2 * c) N) := by
  by_cases hbig : 2 * c * (2 * c * (2 * c)) ≤ N
  · right; right
    have := four_all c hc N hbig
    have sn : (0 : ℤ) ≤ (s (2 * c) N : ℤ) := Int.natCast_nonneg _
    constructor <;> linarith
  · have hbig' : N < 2 * c * (2 * c * (2 * c)) := by omega
    obtain ⟨d2, d1, d0, h2, h1, h0, rfl⟩ := digits3 c N hc hbig'
    rcases Nat.lt_trichotomy d2 c with a2 | a2 | a2
    · left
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
      · left; exact one_C c d1 d0 hc a1 h0
      · have a1' := a1.symm
        subst a1'
        by_cases a0 : d0 + 1 < c
        · left; exact one_D c d0 hc a0
        · by_cases a0e : d0 + 1 = c
          · right; left
            obtain ⟨g, sv⟩ := step_two c d0 hc a0e
            refine ⟨?_, g, sv⟩
            unfold mstar; omega
          · right; right
            exact after_of (three_i c d0 hc (by omega) h0)
      · right; right
        exact after_of (three_ii c d1 d0 hc a1 h1 h0)
    · right; right
      by_cases a1 : d1 < c
      · exact after_of (three_iii c d2 d1 d0 hc a2 h2 a1 h0)
      · exact after_of (three_iv c d2 d1 d0 hc a2 h2 (by omega) h1 h0)

theorem a_even (c : ℕ) (hc : 1 ≤ c) : a (2 * c) = 2 * mstar c := by
  unfold a mstar
  rw [if_pos (by omega)]
  obtain ⟨j, rfl⟩ : ∃ j, c = j + 1 := ⟨c - 1, by omega⟩
  have e : (2 * (j + 1)) ^ 3 + (2 * (j + 1)) ^ 2 + 2 * (j + 1) =
      2 * (2 * (j + 1) * (2 * (j + 1) * (j + 1) + (j + 1)) + j) + 2 := by ring
  rw [e, Nat.add_sub_cancel, Nat.add_sub_cancel]

theorem main_even (c : ℕ) (hc : 1 ≤ c) (k : ℕ) : IsBowDraw (2 * c) k ↔ k = a (2 * c) := by
  rw [a_even c hc]
  constructor
  · rintro ⟨hk, hE⟩
    rcases Nat.even_or_odd' k with ⟨N, rfl | rfl⟩
    · have p := prop_three_even c hc N
      rw [hE] at p
      push_cast at p
      rcases sign_N c N hc (by omega) with ⟨_, h⟩ | ⟨h, _, _⟩ | ⟨_, h⟩
      · omega
      · rw [h]
      · omega
    · have p := prop_three_odd c hc N
      rw [hE] at p
      push_cast at p
      rcases sign_N c (N + 1) hc (by omega) with ⟨h, _⟩ | ⟨_, h, _⟩ | ⟨h, _⟩ <;> omega
  · intro hk
    subst hk
    have p := prop_three_even c hc (mstar c)
    obtain ⟨g, sv⟩ := step_two c (c - 1) hc (by omega)
    have g' : G (2 * c) (mstar c) = -2 := g
    have sv' : s (2 * c) (mstar c) = 2 := sv
    rw [g', sv'] at p
    have m1 : 1 ≤ mstar c := by
      have := Nat.mul_pos (by omega : 0 < 2 * c) (by omega : 0 < 2 * c * c + c)
      unfold mstar; omega
    refine ⟨by omega, ?_⟩
    push_cast at p
    omega

end BowDraw
