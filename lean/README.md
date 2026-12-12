# Bow Draw in Lean 4

A machine-checked proof of the Bow Draw theorem, the formula behind OEIS [A401893](https://oeis.org/A401893).

## Statement

For a base n ≥ 2 and a row k, add ⌊k/2⌋ and ⌈k/2⌉ in base n and count the carries. Let E(n, k) be the total number of carries over rows 1 to k.

```lean
theorem bow_draw (n : ℕ) (hn : 2 ≤ n) (k : ℕ) :
    (1 ≤ k ∧ E n k = k) ↔ k = a n

theorem sign_theorem :
    ∀ n, 2 ≤ n → ∀ k, 1 ≤ k → (k < a n → E n k < k) ∧ (a n < k → k < E n k)
```

Here `a n` is the closed form

```text
n even:          a(n) = n³ + n² + n − 2
n ≡ 1 (mod 6):   a(n) = n³ + (2n² + 2n − 7) / 3
n ≡ 3 (mod 6):   a(n) = n³ + (2n² + 2n − 6) / 3
n ≡ 5 (mod 6):   a(n) = n³ + (4n² + 5n − 11) / 6
```

So for every base the equation E(n, k) = k has exactly one solution k ≥ 1, the total is below k before that point and above k after it. Both n and k are unbounded.

### Prime bases

For a prime p, Kummer's theorem turns the carry count into a p-adic valuation. With `central k` the product of the central binomial coefficients C(j, ⌊j/2⌋) for j = 1 to k,

```lean
theorem E_eq_padicValNat (p : ℕ) [Fact p.Prime] (k : ℕ) :
    E p k = padicValNat p (central k)

theorem bow_draw_prime (p : ℕ) (hp : p.Prime) (k : ℕ) :
    (1 ≤ k ∧ padicValNat p (central k) = k) ↔ k = a p
```

### Depth

The lowest value of E(n, k) − k.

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

## Files

| File | Content |
|---|---|
| `Bowdraw/Basic.lean` | Definitions of the carry count, E, a, and the two target statements |
| `Bowdraw/Checks.lean` | The 48 terms of A401893 and the base 2 example, checked by the kernel |
| `Bowdraw/BaseTwo.lean` | Base 2 |
| `Bowdraw/Even.lean` | Every even base |
| `Bowdraw/OddCarry.lean`, `OddSum.lean`, `OddLevels.lean`, `Odd.lean` | Every odd base |
| `Bowdraw/Main.lean` | The sign statement for even bases and the combined theorems |
| `Bowdraw/Kummer.lean` | Carries as p-adic valuations, the prime form |
| `Bowdraw/EvenDepth.lean`, `OddDepth.lean`, `Depth.lean` | The depth for even bases, odd bases and base 2 |

The definitions to read before trusting the result are in `Basic.lean`, 30 lines. The carry count there is the schoolbook one, digit by digit.

## Build

```text
lake exe cache get
lake build
```

Lean `v4.37.0-rc2` with the matching Mathlib, as pinned in `lean-toolchain` and `lake-manifest.json`.

## What the proof depends on

`#print axioms` on `main_theorem`, `sign_theorem`, `bow_draw_prime`, `depth_even`, `depth_odd` and `depth_two` reports only `propext`, `Classical.choice` and `Quot.sound`. There is no `sorry` and no `native_decide`.

## Source of the proof

The written proofs are in the Bow Draw papers in this repository. The Lean files follow them, with one change for even bases, where the case of four or more digits is closed by a recursion on the last digit.

James Augustus, ORCID 0009-0002-7286-7730
