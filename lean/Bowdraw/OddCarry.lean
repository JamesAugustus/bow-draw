import Bowdraw.Basic

namespace BowDraw.OddBase

open BowDraw

theorem aux_succ (b f x y c : ℕ) :
    carriesAux b (f + 1) x y c =
      if x = 0 ∧ y = 0 then 0
      else (if b ≤ x % b + y % b + c then 1 else 0) +
        carriesAux b f (x / b) (y / b) (if b ≤ x % b + y % b + c then 1 else 0) := rfl

theorem aux_zero_args (b f c : ℕ) : carriesAux b f 0 0 c = 0 := by
  cases f with
  | zero => rfl
  | succ f => rw [aux_succ]; simp

theorem div_le_fuel {b x f : ℕ} (hb : 2 ≤ b) (h : x ≤ f + 1) : x / b ≤ f := by
  rcases Nat.eq_zero_or_pos x with h0 | h0
  · subst h0; simp
  · have := Nat.div_lt_self h0 (by omega : 1 < b)
    omega

theorem aux_fuel {b : ℕ} (hb : 2 ≤ b) : ∀ f g x y c, x ≤ f → y ≤ f → x ≤ g → y ≤ g →
    carriesAux b f x y c = carriesAux b g x y c := by
  intro f
  induction f with
  | zero =>
    intro g x y c hx hy _ _
    obtain rfl : x = 0 := by omega
    obtain rfl : y = 0 := by omega
    rw [aux_zero_args, aux_zero_args]
  | succ f ih =>
    intro g x y c hx hy hgx hgy
    cases g with
    | zero =>
      obtain rfl : x = 0 := by omega
      obtain rfl : y = 0 := by omega
      rw [aux_zero_args, aux_zero_args]
    | succ g =>
      rw [aux_succ, aux_succ]
      by_cases h : x = 0 ∧ y = 0
      · rw [ite_eq_left h, ite_eq_left h]
      · rw [ite_eq_right h, ite_eq_right h,
          ih g (x / b) (y / b) _ (div_le_fuel hb hx) (div_le_fuel hb hy)
            (div_le_fuel hb hgx) (div_le_fuel hb hgy)]

def kp (b h c : ℕ) : ℕ := carriesAux b h h h c

def kap (b h : ℕ) : ℕ := kp b h 0

theorem kp_zero (b c : ℕ) : kp b 0 c = 0 := rfl

theorem kap_zero (b : ℕ) : kap b 0 = 0 := rfl

theorem kp_step {b : ℕ} (hb : 2 ≤ b) {h : ℕ} (hh : h ≠ 0) (c : ℕ) :
    kp b h c = (if b ≤ h % b + h % b + c then 1 else 0) +
      kp b (h / b) (if b ≤ h % b + h % b + c then 1 else 0) := by
  obtain ⟨g, rfl⟩ : ∃ g, h = g + 1 := ⟨h - 1, by omega⟩
  unfold kp
  rw [aux_succ, ite_eq_right (by omega),
    aux_fuel hb g ((g + 1) / b) _ _ _ (div_le_fuel hb le_rfl) (div_le_fuel hb le_rfl)
      le_rfl le_rfl]

theorem kp_step_all {b : ℕ} (hb : 2 ≤ b) (h : ℕ) {c : ℕ} (hc : c ≤ 1) :
    kp b h c = (if b ≤ h % b + h % b + c then 1 else 0) +
      kp b (h / b) (if b ≤ h % b + h % b + c then 1 else 0) := by
  by_cases hh : h = 0
  · subst hh
    have : ¬ b ≤ 0 % b + 0 % b + c := by simp; omega
    rw [ite_eq_right this]
    simp [kp_zero]
  · exact kp_step hb hh c

theorem carries_self {b : ℕ} (hb : 2 ≤ b) (h : ℕ) : carries b h h = kap b h :=
  aux_fuel hb (h + h) h h h 0 (by omega) (by omega) le_rfl le_rfl

theorem dm {b : ℕ} (q : ℕ) {d : ℕ} (hd : d < b) :
    (b * q + d) % b = d ∧ (b * q + d) / b = q := by
  constructor
  · rw [Nat.mul_add_mod, Nat.mod_eq_of_lt hd]
  · rw [Nat.mul_add_div (by omega), Nat.div_eq_of_lt hd, Nat.add_zero]

theorem lemma1_aux {b : ℕ} (hb : 3 ≤ b) (hodd : b % 2 = 1) :
    ∀ h f, h + 1 ≤ f → carriesAux b f h (h + 1) 0 = kap b (h + 1) := by
  intro h
  induction h using Nat.strong_induction_on with
  | _ h ih =>
    intro f hf
    obtain ⟨g, rfl⟩ : ∃ g, f = g + 1 := ⟨f - 1, by omega⟩
    obtain ⟨q, d, hd, rfl⟩ : ∃ q d, d < b ∧ h = b * q + d :=
      ⟨h / b, h % b, Nat.mod_lt _ (by omega), (Nat.div_add_mod h b).symm⟩
    have hq : q ≤ b * q := Nat.le_mul_of_pos_left q (by omega)
    rw [aux_succ, ite_eq_right (by omega)]
    unfold kap
    rw [kp_step (by omega) (by omega), (dm q hd).1, (dm q hd).2]
    by_cases hd1 : d + 1 = b
    · have e1 : b * q + d + 1 = b * (q + 1) + 0 := by rw [Nat.mul_succ]; omega
      rw [e1, (dm (q + 1) (by omega : 0 < b)).1, (dm (q + 1) (by omega : 0 < b)).2,
        ite_eq_right (by omega), ite_eq_right (by omega), ih q (by omega) g (by omega)]
      rfl
    · have e1 : b * q + d + 1 = b * q + (d + 1) := by omega
      have hd2 : d + 1 < b := by omega
      rw [e1, (dm q hd2).1, (dm q hd2).2]
      have hc : (b ≤ d + (d + 1) + 0) ↔ (b ≤ d + 1 + (d + 1) + 0) := by omega
      simp only [hc]
      unfold kp
      rw [aux_fuel (by omega) g q q q _ (by omega) (by omega) le_rfl le_rfl]

theorem lemma1 {b : ℕ} (hb : 3 ≤ b) (hodd : b % 2 = 1) (h : ℕ) :
    carries b h (h + 1) = kap b (h + 1) :=
  lemma1_aux hb hodd h (h + (h + 1)) (by omega)

def F (b N : ℕ) : ℕ := ∑ h ∈ Finset.range N, kap b h

theorem F_zero (b : ℕ) : F b 0 = 0 := by simp [F]

theorem F_succ (b N : ℕ) : F b (N + 1) = F b N + kap b N := Finset.sum_range_succ _ _

theorem F_one (b : ℕ) : F b 1 = 0 := by rw [F_succ, F_zero, kap_zero]

theorem E_step_odd (b m : ℕ) : E b (2 * m + 1) = E b (2 * m) + carries b m (m + 1) := by
  show E b (2 * m) + carries b ((2 * m + 1) / 2) ((2 * m + 2) / 2) = _
  have h1 : (2 * m + 1) / 2 = m := by omega
  have h2 : (2 * m + 2) / 2 = m + 1 := by omega
  rw [h1, h2]

theorem E_step_even (b m : ℕ) :
    E b (2 * m + 2) = E b (2 * m + 1) + carries b (m + 1) (m + 1) := by
  show E b (2 * m + 1) + carries b ((2 * m + 1 + 1) / 2) ((2 * m + 1 + 2) / 2) = _
  have h1 : (2 * m + 1 + 1) / 2 = m + 1 := by omega
  have h2 : (2 * m + 1 + 2) / 2 = m + 1 := by omega
  rw [h1, h2]

theorem E_even {b : ℕ} (hb : 3 ≤ b) (hodd : b % 2 = 1) :
    ∀ m, E b (2 * m) = 2 * F b (m + 1) := by
  intro m
  induction m with
  | zero => rw [F_one]; rfl
  | succ m ih =>
    show E b (2 * m + 2) = 2 * F b (m + 1 + 1)
    have h1 := E_step_even b m
    have h2 := E_step_odd b m
    have h3 := lemma1 hb hodd m
    have h4 := carries_self (by omega : 2 ≤ b) (m + 1)
    have h5 := F_succ b (m + 1)
    omega

theorem E_odd {b : ℕ} (hb : 3 ≤ b) (hodd : b % 2 = 1) (m : ℕ) :
    E b (2 * m + 1) = F b (m + 1) + F b (m + 2) := by
  show E b (2 * m + 1) = F b (m + 1) + F b (m + 1 + 1)
  have h1 := E_even hb hodd m
  have h2 := E_step_odd b m
  have h3 := lemma1 hb hodd m
  have h5 := F_succ b (m + 1)
  omega

theorem carry_out {b P q e c : ℕ} (he : e < b) (hc : c ≤ 1) :
    (P ≤ q + q + (if b ≤ e + e + c then 1 else 0)) ↔
      (P * b ≤ (b * q + e) + (b * q + e) + c) := by
  by_cases h : b ≤ e + e + c
  · rw [ite_eq_left h]
    constructor
    · intro h1
      have h2 := Nat.mul_le_mul_right b h1
      have e2 : (q + q + 1) * b = b * q + b * q + b := by ring
      omega
    · intro h1
      by_contra hlt
      have h2 := Nat.mul_le_mul_right b (by omega : q + q + 2 ≤ P)
      have e2 : (q + q + 2) * b = b * q + b * q + 2 * b := by ring
      omega
  · rw [ite_eq_right h]
    constructor
    · intro h1
      have h2 := Nat.mul_le_mul_right b h1
      have e2 : (q + q + 0) * b = b * q + b * q := by ring
      omega
    · intro h1
      by_contra hlt
      have h2 := Nat.mul_le_mul_right b (by omega : q + q + 1 ≤ P)
      have e2 : (q + q + 1) * b = b * q + b * q + b := by ring
      omega

theorem kp_block {b : ℕ} (hb : 2 ≤ b) : ∀ J x d c, x < b ^ J → d < b → c ≤ 1 →
    kp b (d * b ^ J + x) c = kp b x c +
      (if b ≤ d + d + (if b ^ J ≤ x + x + c then 1 else 0) then 1 else 0) := by
  intro J
  induction J with
  | zero =>
    intro x d c hx hd hc
    obtain rfl : x = 0 := by simpa using hx
    have e0 : d * b ^ 0 + 0 = d := by simp
    have e1 : (if b ^ 0 ≤ 0 + 0 + c then 1 else 0) = c := by
      rw [pow_zero]; split_ifs <;> omega
    rw [e0, e1, kp_zero, Nat.zero_add]
    by_cases hd0 : d = 0
    · subst hd0
      rw [kp_zero, ite_eq_right (by omega)]
    · rw [kp_step hb hd0, Nat.mod_eq_of_lt hd, Nat.div_eq_of_lt hd, kp_zero, Nat.add_zero]
  | succ J ih =>
    intro x d c hx hd hc
    obtain ⟨q, e, he, rfl⟩ : ∃ q e, e < b ∧ x = b * q + e :=
      ⟨x / b, x % b, Nat.mod_lt _ (by omega), (Nat.div_add_mod x b).symm⟩
    have hq : q < b ^ J := by
      by_contra hc'
      have h2 := Nat.mul_le_mul_left b (by omega : b ^ J ≤ q)
      have e2 : b ^ (J + 1) = b * b ^ J := by ring
      omega
    have eh : d * b ^ (J + 1) + (b * q + e) = b * (d * b ^ J + q) + e := by ring
    have hc1 : (if b ≤ e + e + c then 1 else 0) ≤ 1 := by split_ifs <;> omega
    rw [eh, kp_step_all hb _ hc, (dm _ he).1, (dm _ he).2, ih q d _ hq hd hc1,
      kp_step_all hb (b * q + e) hc, (dm q he).1, (dm q he).2]
    have hco := carry_out (P := b ^ J) (q := q) he hc
    have e3 : b ^ (J + 1) = b ^ J * b := by ring
    rw [← e3] at hco
    simp only [hco]
    omega

theorem kap_block {b r : ℕ} (hb : b = 2 * r + 1) (J x d : ℕ) (hx : x < b ^ J) (hd : d < b) :
    kap b (d * b ^ J + x) = kap b x +
      (if r < d then 1 else if d = r ∧ b ^ J ≤ x + x then 1 else 0) := by
  by_cases hr : r = 0
  · subst hr
    obtain rfl : b = 1 := by omega
    obtain rfl : d = 0 := by omega
    obtain rfl : x = 0 := by simpa using hx
    simp
  · have h := kp_block (by omega : 2 ≤ b) J x d 0 hx hd (by omega)
    unfold kap
    rw [h]
    split_ifs <;> omega

theorem kap_pos {b r : ℕ} (hb : b = 2 * r + 1) (J h : ℕ) (hh : h < b ^ (J + 1))
    (h2 : b ^ (J + 1) ≤ h + h) : 1 ≤ kap b h := by
  have hP : 0 < b ^ J := pow_pos (by omega) J
  have e : b ^ (J + 1) = 2 * (r * b ^ J) + b ^ J := by rw [hb]; ring
  have hdm := Nat.div_add_mod h (b ^ J)
  have hlt := Nat.mod_lt h hP
  have hd : h / b ^ J < b := by
    rw [Nat.div_lt_iff_lt_mul hP]
    have : b ^ (J + 1) = b * b ^ J := by ring
    omega
  have hk := kap_block hb J (h % b ^ J) (h / b ^ J) hlt hd
  have e2 : h / b ^ J * b ^ J + h % b ^ J = h := by rw [Nat.mul_comm]; exact hdm
  rw [e2] at hk
  rw [hk]
  by_cases h1 : r < h / b ^ J
  · rw [ite_eq_left h1]; omega
  · rw [ite_eq_right h1]
    by_cases h3 : h / b ^ J = r
    · rw [h3] at e2
      rw [ite_eq_left ⟨h3, by omega⟩]; omega
    · exfalso
      have h4 := Nat.mul_le_mul_right (b ^ J) (by omega : h / b ^ J + 1 ≤ r)
      rw [Nat.succ_mul] at h4
      omega

theorem kap_ge_two {b r : ℕ} (hb : b = 2 * r + 1) (J x : ℕ) (hx : x < b ^ (J + 1))
    (h2 : b ^ (J + 1) ≤ x + x) : 2 ≤ kap b (r * b ^ (J + 1) + x) := by
  have h1 := kap_pos hb J x hx h2
  have h3 := kap_block hb (J + 1) x r hx (by omega)
  rw [ite_eq_right (by omega), ite_eq_left ⟨rfl, h2⟩] at h3
  omega

end BowDraw.OddBase
