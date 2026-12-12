# Bow Draw, what is proved in Lean 4

James Augustus · ORCID 0009-0002-7286-7730 · 12 December 2026

Every theorem below has passed the Lean 4 kernel. Each depends only on the three standard axioms of Lean (propext, Classical.choice, Quot.sound). There is no `sorry` and no `native_decide`. The proofs themselves are in the Bow Draw papers, Lean checked them step by step.

Notation. n is the base, k the number of rows. E(n, k) is the total number of carries in base n of the sums ⌊j/2⌋ + ⌈j/2⌉ for j from 1 to k. a(n) is the four-case formula of OEIS A401893.

| | Theorem | Lean name | File |
|---|---|---|---|
| 1 | One point in every base | `main_theorem`, `bow_draw` | `Main.lean` |
| 2 | The sign | `sign_theorem` | `Main.lean` |
| 3 | The divisibility form in a prime base | `bow_draw_prime`, `E_eq_padicValNat` | `Kummer.lean` |
| 4 | The depth | `depth_odd`, `depth_even`, `depth_two` | `OddDepth.lean`, `EvenDepth.lean`, `Depth.lean` |

## 1. One point in every base

![One point in every base](cards/01_one_point.png)

In every base n ≥ 2 the equation E(n, k) = k has exactly one solution with k ≥ 1, and it is a(n). Both the base and the number of rows are unbounded. This is the definition and the formula of OEIS A401893.

```lean
theorem bow_draw (n : ℕ) (hn : 2 ≤ n) (k : ℕ) : (1 ≤ k ∧ E n k = k) ↔ k = a n
```

## 2. The sign

![The sign](cards/02_sign.png)

The total number of carries is below the number of rows before row a(n) and above it after row a(n). The difference crosses zero only once.

```lean
theorem sign_theorem :
    ∀ n, 2 ≤ n → ∀ k, 1 ≤ k → (k < a n → E n k < k) ∧ (a n < k → k < E n k)
```

## 3. In a prime base

![In a prime base](cards/03_prime.png)

For a prime p the total number of carries equals the exponent of p in the product of the central binomial coefficients. This bridge is Kummer's theorem. So a(p) is the only k for which p divides C(1)·C(2)···C(k) exactly k times.

```lean
theorem bow_draw_prime (p : ℕ) (hp : p.Prime) (k : ℕ) :
    (1 ≤ k ∧ padicValNat p (central k) = k) ↔ k = a p
```

## 4. The depth

![The depth](cards/04_depth.png)

The difference E(n, k) − k first falls. Its lowest value is −(n − 1)(n + 2) in odd bases, −(n² − 2) in even bases n ≥ 4, and −2 in base 2. For even bases and for base 2 the exact set of rows of the minimum is proved. For odd bases it is proved that the minimum is attained at row k = n³ − 1, the statement that it is attained nowhere else is not written.

```lean
theorem depth_odd (n : ℕ) (h3 : 3 ≤ n) (hodd : n % 2 = 1) :
    (∀ k, 1 ≤ k → k ≤ E n k + (n - 1) * (n + 2)) ∧
      E n (n ^ 3 - 1) + (n - 1) * (n + 2) = n ^ 3 - 1

theorem depth_even (n : ℕ) (h4 : 4 ≤ n) (heven : n % 2 = 0) (k : ℕ) (hk : 1 ≤ k) :
    k ≤ E n k + (n ^ 2 - 2) ∧
    (E n k + (n ^ 2 - 2) = k ↔ n ^ 3 - n ^ 2 - 1 ≤ k ∧ k ≤ n ^ 3 - n ^ 2 + n - 1)

theorem depth_two (k : ℕ) (hk : 1 ≤ k) :
    k ≤ E 2 k + 2 ∧ (E 2 k + 2 = k ↔ k ∈ ({3, 4, 5, 7, 8, 9} : Finset ℕ))
```

## Also checked

The formula gives the 48 terms in the DATA field of OEIS A401893 (`data_A401893`), and the 14 differences of the base 2 example (`example_base_two`), both by the kernel.
