import Mathlib

namespace BowDraw

def carriesAux (b : ℕ) : ℕ → ℕ → ℕ → ℕ → ℕ
  | 0, _, _, _ => 0
  | f + 1, x, y, c =>
    if x = 0 ∧ y = 0 then 0
    else
      let c' := if b ≤ x % b + y % b + c then 1 else 0
      c' + carriesAux b f (x / b) (y / b) c'

def carries (b x y : ℕ) : ℕ := carriesAux b (x + y) x y 0

def E (b : ℕ) : ℕ → ℕ
  | 0 => 0
  | k + 1 => E b k + carries b ((k + 1) / 2) ((k + 2) / 2)

def a (n : ℕ) : ℕ :=
  if n % 2 = 0 then n ^ 3 + n ^ 2 + n - 2
  else if n % 6 = 1 then n ^ 3 + (2 * n ^ 2 + 2 * n - 7) / 3
  else if n % 6 = 3 then n ^ 3 + (2 * n ^ 2 + 2 * n - 6) / 3
  else n ^ 3 + (4 * n ^ 2 + 5 * n - 11) / 6

def IsBowDraw (n k : ℕ) : Prop := 1 ≤ k ∧ E n k = k

def MainTheorem : Prop := ∀ n, 2 ≤ n → ∀ k, IsBowDraw n k ↔ k = a n

def SignTheorem : Prop :=
  ∀ n, 2 ≤ n → ∀ k, 1 ≤ k → (k < a n → E n k < k) ∧ (a n < k → k < E n k)

def scan (b : ℕ) : ℕ → ℕ × List ℕ
  | 0 => (0, [])
  | k + 1 =>
    let r := scan b k
    let e := r.1 + carries b ((k + 1) / 2) ((k + 2) / 2)
    (e, if e = k + 1 then (k + 1) :: r.2 else r.2)

theorem scan_fst (b k : ℕ) : (scan b k).1 = E b k := by
  induction k with
  | zero => rfl
  | succ k ih => simp [scan, E, ih]

theorem mem_scan (b k j : ℕ) : j ∈ (scan b k).2 ↔ 1 ≤ j ∧ j ≤ k ∧ E b j = j := by
  induction k with
  | zero =>
    simp only [scan, List.not_mem_nil, false_iff]
    rintro ⟨h1, h2, _⟩
    omega
  | succ k ih =>
    have hE : (scan b k).1 + carries b ((k + 1) / 2) ((k + 2) / 2) = E b (k + 1) := by
      simp [scan_fst, E]
    simp only [scan, hE]
    by_cases h : E b (k + 1) = k + 1
    · simp only [h, ↓reduceIte, List.mem_cons, ih]
      constructor
      · rintro (rfl | ⟨h1, h2, h3⟩)
        · exact ⟨by omega, le_refl _, h⟩
        · exact ⟨h1, by omega, h3⟩
      · rintro ⟨h1, h2, h3⟩
        by_cases hj : j = k + 1
        · exact Or.inl hj
        · exact Or.inr ⟨h1, by omega, h3⟩
    · simp only [h, ↓reduceIte, ih]
      constructor
      · rintro ⟨h1, h2, h3⟩
        exact ⟨h1, by omega, h3⟩
      · rintro ⟨h1, h2, h3⟩
        refine ⟨h1, ?_, h3⟩
        by_contra hc
        have : j = k + 1 := by omega
        exact h (this ▸ h3)

theorem unique_of_scan {n K : ℕ} (h : (scan n K).2 = [a n]) :
    ∀ k, k ≤ K → (IsBowDraw n k ↔ k = a n) := by
  intro k hk
  have hm := mem_scan n K k
  rw [h, List.mem_singleton] at hm
  constructor
  · rintro ⟨h1, h2⟩
    exact hm.mpr ⟨h1, hk, h2⟩
  · intro h1
    obtain ⟨h2, _, h3⟩ := hm.mp h1
    exact ⟨h2, h3⟩

end BowDraw
