# Bow Draw in even bases

James Augustus · ORCID [0009-0002-7286-7730](https://orcid.org/0009-0002-7286-7730)

Uniqueness, sign pattern and depth for every even base

Version 1.1, 6 December 2026 · DOI [10.5281/zenodo.24902210](https://doi.org/10.5281/zenodo.24902210)

## Abstract

In Bow Draw 1.0 [1] I proved by hand, for every odd base and for base 2, that the carries of the central binomial coefficients catch up with the number of rows at exactly one point n(b). For even bases b ≥ 4 the same statement was only counted, for every even b below 2000, and I listed its proof as open.

This note gives that proof. In an even base a digit produces a carry in h + h exactly when it is at least b/2, whatever comes from below. Counting carries becomes counting digits, and the whole difference E_b(n) − n has a closed form for n below 2b³, that is, for n = 2N − 1 or n = 2N with N below b³. From it I prove, for every even b ≥ 2, that n(b) = b³ + b² + b − 2 is the only solution of E_b(n) = n and that the difference is negative before it and positive after it. For even b ≥ 4 I also prove the depth of the bow, which was measured in [1]. The minimum is −(b² − 2), and it is attained exactly for b³ − b² − 1 ≤ n ≤ b³ − b² + b − 1.

The proof needs no computer. It also gives E_b(n(b)) = n(b) by hand, where [1] used polynomial certificates for even bases. Every step is checked numerically by `tests/check_even_proof.py` for the even bases up to 40. The text has not yet been read by a second person and is not formalized.

## 1. What changes

| Statement of [1] | Status in [1] | Status with this note |
|---|---|---|
| Theorem 1 (existence), even b ≥ 4 | computer-assisted proof | proof by hand, Section 9 |
| Theorem 2 (uniqueness and sign), even b ≥ 4 | MEASURED, every even b with 4 ≤ b < 2000 | proof, Section 13 |
| Minimum for even b ≥ 4 | MEASURED, every even b with 4 ≤ b < 600 | proof, Section 12 |
| Uniqueness for even b ≥ 4 beyond the counted range | UNTESTED | proof, Section 13 |

Base 2 was already proved in [1], Section 5.5. The proof here covers it again as a special case.

## 2. Notation

The notation is that of [1]. A base is an integer b ≥ 2. carries_b(x, y) is the number of carries when x and y are added in base b. Row k adds the two halves ⌊k/2⌋ and ⌈k/2⌉.

```text
E_b(n) = Σ_{k=1}^{n} carries_b(⌊k/2⌋, ⌈k/2⌉)
D_b(n) = E_b(n) − n
```

In this note b is even and c = b/2. For an integer h ≥ 0 I write

```text
σ(h) = the number of digits of h in base b that are at least c
t(h) = the number of trailing digits of h that are equal to b − 1
```

Example in base 10. σ(3759) = 3 (the digits 7, 5 and 9), t(3799) = 2, t(3759) = 1 and t(3750) = 0.

For N ≥ 0 I write

```text
f(N) = ⌊N/b⌋ + ⌊N/b²⌋ + ⌊N/b³⌋ + …
W(N) = Σ_{h=0}^{N−1} (2·σ(h) − 2)
Q(N) = W(N) − f(N)
```

## 3. Results

**Theorem A (existence, uniqueness and sign).** Let b ≥ 2 be even and n(b) = b³ + b² + b − 2. Then

```text
D_b(n) < 0    for 1 ≤ n < n(b)
D_b(n) = 0    for n = n(b)
D_b(n) > 0    for n > n(b)
```

So n(b) is the only n ≥ 1 with E_b(n) = n.

**Theorem B (depth).** Let b ≥ 4 be even. The minimum of D_b(n) over all n ≥ 1 is −(b² − 2). It is attained exactly for b³ − b² − 1 ≤ n ≤ b³ − b² + b − 1.

I write n(b) = 2m*, where m* = c·b² + c·b + c − 1. The digits of m* are (c, c, c − 1).

| b | 2 | 4 | 6 | 8 | 10 | 12 |
|---|---|---|---|---|---|---|
| digits of m* | (1, 1, 0) | (2, 2, 1) | (3, 3, 2) | (4, 4, 3) | (5, 5, 4) | (6, 6, 5) |
| n(b) | 12 | 82 | 256 | 582 | 1108 | 1882 |
| minimum of D_b | −2 | −14 | −34 | −62 | −98 | −142 |

## 4. Idea

In an odd base there is a middle digit r = (b − 1)/2. It produces a carry in h + h only if a carry comes in from below. The whole difficulty of the odd proof in [1] comes from this digit.

An even base has no middle digit. A digit below c never produces a carry in h + h, and a digit of c or more always does. What comes from below does not matter. So carries do not travel, the carry count is a digit count, and every sum in the proof can be written down exactly.

## 5. The two row lemmas

**Lemma 1 (even rows).** carries_b(h, h) = σ(h).

*Proof.* At one position the sum is d + d + e, where d is the digit and e ∈ {0, 1} is the incoming carry. A carry occurs when 2d + e ≥ b = 2c. If d ≥ c then 2d ≥ 2c and there is a carry. If d ≤ c − 1 then 2d + e ≤ 2c − 1 and there is none. So a position carries exactly when its digit is at least c. ∎

**Lemma 2 (odd rows).** carries_b(h, h + 1) = σ(h) − t(h).

*Proof.* Let t = t(h). The last t digits of h are b − 1, and the next digit d is at most b − 2. In h + 1 the last t digits are 0, the next digit is d + 1, and the higher digits are those of h.

```text
        higher digits   d      b−1  b−1 … b−1        h
      + higher digits   d+1     0    0  …  0         h + 1
```

The last t positions add (b − 1) + 0 and do not carry. The next position adds d + (d + 1) = 2d + 1, which reaches b exactly when d ≥ c. The higher positions are as in Lemma 1, and each carries exactly when its digit is at least c.

So the positions that carry are the digits of h that are at least c, without the t trailing ones. The trailing digits are b − 1 ≥ c and are counted in σ(h). This gives σ(h) − t(h). ∎

In base 2, σ(h) is the number of ones of h, and the two lemmas become the two identities of [1], Section 5.5.

Lemma 1 of [1] says that carries_b(h, h + 1) = carries_b(h + 1, h + 1) in odd bases, and [1], Section 6.3, shows that it fails in even bases. Lemma 2 is what holds there instead.

## 6. The counter

**Lemma 3.** For every N ≥ 1,

```text
D_b(2N − 1) = 1 + Q(N)
D_b(2N)     = Q(N) + σ(N)
```

*Proof.* The rows 1 to 2N − 1 are the even rows k = 2h for h = 1 to N − 1 and the odd rows k = 2h + 1 for h = 0 to N − 1. Since σ(0) = 0, Lemmas 1 and 2 give

```text
E_b(2N − 1) = Σ_{h=0}^{N−1} (2·σ(h) − t(h))
```

t(h) is the number of exponents i ≥ 1 for which bⁱ divides h + 1. As h runs from 0 to N − 1, the number j = h + 1 runs from 1 to N, and ⌊N/bⁱ⌋ of these are divisible by bⁱ. So the sum of t(h) is f(N). Subtracting the number of rows, 2N − 1, gives

```text
D_b(2N − 1) = Σ_{h=0}^{N−1} (2·σ(h) − 2) + 1 − f(N) = 1 + Q(N)
```

Row 2N has σ(N) carries by Lemma 1, so D_b(2N) = D_b(2N − 1) + σ(N) − 1. ∎

From here on the proof only uses Q(N) and σ(N).

## 7. Closed form for three digits

**Lemma 4.** Let N < b³ have the digits (d₂, d₁, d₀), and let u = 2·max(0, d₀ − c). Then Q(N) = W(N) − d₂·(b + 1) − d₁, and

| top digit | middle digit | W(N) |
|---|---|---|
| d₂ < c | d₁ < c | −d₁·b − 2·min(d₀, c) |
| d₂ < c | d₁ ≥ c | −(b − d₁)·b + u |
| d₂ ≥ c | d₁ < c | 2·(d₂ − c)·b² + d₁·b + u |
| d₂ ≥ c | d₁ ≥ c | 2·(d₂ − c)·b² + (3d₁ − b)·b + u + 2d₀ |

*Proof.* σ(h) is the sum of the contributions of the three positions. Count the h < N whose digit at a given position is at least c.

```text
units          (d₂·b + d₁)·c + max(0, d₀ − c)
b's            d₂·c·b + [d₁ ≥ c]·((d₁ − c)·b + d₀)
b²'s           [d₂ ≥ c]·(N − c·b²)
```

In the first line every full run of b numbers has c of them, and the last partial run has d₀ − c of them, or none. The other two lines are the same count one position higher.

W(N) is twice the sum of these three counts, minus 2N = 2d₂b² + 2d₁b + 2d₀. With 2c = b, twice the first line is d₂b² + d₁b + 2·max(0, d₀ − c), and twice the second is d₂b² + 2·[d₁ ≥ c]·((d₁ − c)b + d₀). The terms d₂b² cancel against 2N, and

```text
W(N) = −d₁·b − 2d₀ + 2·max(0, d₀ − c)
       + 2·[d₁ ≥ c]·((d₁ − c)·b + d₀) + 2·[d₂ ≥ c]·(N − c·b²)
```

Since −2d₀ + 2·max(0, d₀ − c) = −2·min(d₀, c), the four cases are those of the table.

For N < b³, f(N) = ⌊N/b⌋ + ⌊N/b²⌋ = (d₂·b + d₁) + d₂. ∎

## 8. Before the arrow

**Step 1.** For 1 ≤ N < m*, Q(N) ≤ −2 and Q(N) + σ(N) ≤ −1.

N < m* means that the digits of N are below (c, c, c − 1) in dictionary order. There are four cases.

**Case A, d₂ < c and d₁ < c.** Q = −(d₁ + d₂)·(b + 1) − 2·min(d₀, c), and σ(N) is 1 if d₀ ≥ c and 0 otherwise.

- If d₀ ≥ c then Q ≤ −b ≤ −2 and Q + σ ≤ −b + 1 ≤ −1.
- If 1 ≤ d₀ < c then Q ≤ −2 and σ = 0.
- If d₀ = 0 then d₁ + d₂ ≥ 1 because N ≥ 1, so Q ≤ −(b + 1) and σ = 0.

**Case B, d₂ < c and d₁ ≥ c.** Since d₁ ≤ b − 1, −(b − d₁)·b ≤ −b. Since d₀ ≤ b − 1, u ≤ b − 2. So W ≤ −2 and Q ≤ −2 − d₁ ≤ −2 − c. With σ ≤ 2 this gives Q + σ ≤ −c ≤ −1.

**Case C, d₂ = c and d₁ < c.** Q = d₁·b + u − c·(b + 1) − d₁ = −(c − d₁)·b − c − d₁ + u. Since c − d₁ ≥ 1 and u ≤ b − 2, Q ≤ −2 − c. With σ ≤ 2 this gives Q + σ ≤ −c ≤ −1.

**Case D, d₂ = c, d₁ = c and d₀ ≤ c − 2.** Here 3d₁ − b = c and u = 0. So W = c·b + 2d₀ and Q = c·b + 2d₀ − c·(b + 1) − c = 2d₀ − b ≤ −4. With σ = 2 this gives Q + σ ≤ −2.

The four cases cover all N with 1 ≤ N < m*. ∎

By Lemma 3, D_b(2N − 1) = 1 + Q(N) ≤ −1 and D_b(2N) = Q(N) + σ(N) ≤ −1. So D_b(n) < 0 for 1 ≤ n ≤ 2m* − 2.

## 9. At the arrow

**Step 2.** Q(m*) = −2 and σ(m*) = 2.

The digits of m* are (c, c, c − 1). The computation of Case D with d₀ = c − 1 gives Q = 2·(c − 1) − b = −2. The digits c, c and c − 1 give σ = 2. ∎

By Lemma 3, D_b(2m* − 1) = 1 − 2 = −1 and D_b(2m*) = −2 + 2 = 0. The arrow lands on n(b) = 2m*, and the row before it is still negative. This is Theorem 1 of [1] for even bases, without certificates.

## 10. After the arrow, three digits

**Step 3.** For m* < N < b³, Q(N) ≥ 0 and σ(N) ≥ 1.

The top digit is at least c, so σ(N) ≥ 1. For Q there are four cases.

**d₂ = c, d₁ = c, d₀ ≥ c.** W = c·b + 2·(d₀ − c) + 2d₀ and Q = 4d₀ − 2c − b = 4·(d₀ − c) ≥ 0.

**d₂ = c, d₁ > c.** Q ≥ (3d₁ − b)·b − c·(b + 1) − d₁ = 3·(d₁ − c)·b − c − d₁. The first term is at least 3b, and c + d₁ is below 2b. So Q > b.

**d₂ > c, d₁ < c.** Q ≥ 2·(d₂ − c)·b² − d₂·(b + 1) ≥ 2b² − (b − 1)·(b + 1) = b² + 1.

**d₂ > c, d₁ ≥ c.** Since 3d₁ − b ≥ c, Q ≥ 2b² + c·b − (b − 1)·(b + 1) − (b − 1) > 0. ∎

By Lemma 3, D_b(2N − 1) = 1 + Q(N) ≥ 1 and D_b(2N) = Q(N) + σ(N) ≥ 1.

The smallest values come right after the arrow. N = m* + 1 has the digits (c, c, c), with Q = 0 and σ = 3. So D_b(n(b) + 1) = 1 and D_b(n(b) + 2) = 3.

## 11. After the arrow, four or more digits

**Lemma 5 (block rule).** Let J ≥ 1, 1 ≤ d ≤ b − 1 and 0 ≤ y < b^J. Then

```text
W(d·b^J + y) = d·(J − 2)·b^J + 2·max(0, d − c)·b^J + W(y) + 2·[d ≥ c]·y
```

*Proof.* Write the numbers h < d·b^J + y as h = e·b^J + x. Either e < d and x < b^J, or e = d and x < y. The top digit e is counted exactly when it is at least c, so σ(h) = σ(x) + [e ≥ c]. Over a full block the sum of σ(x) for x < b^J is J·c·b^(J−1), because at each of the J positions half of the numbers have a digit of c or more. So W(b^J) = 2·J·c·b^(J−1) − 2·b^J = (J − 2)·b^J. The d full blocks give d·(J − 2)·b^J. The max(0, d − c) blocks whose top digit is at least c give 2·b^J more each. The partial block gives W(y) + 2·[d ≥ c]·y. ∎

**Lemma 6.** W(y) ≥ −b²/2 for every y ≥ 0.

*Proof.* For y < b² the first two rows of Lemma 4 apply with d₂ = 0. If d₁ < c then W = −d₁·b − 2·min(d₀, c) ≥ −(c − 1)·b − b = −c·b. If d₁ ≥ c then b − d₁ ≤ c and W ≥ −c·b. In both cases W ≥ −c·b = −b²/2.

For y ≥ b² write y = d·b^J + y′ with J ≥ 2. The other three terms of Lemma 5 are not negative, so W(y) ≥ W(y′). The claim follows by induction on the number of digits. ∎

**Step 4.** Q(N) ≥ 1 for N ≥ b³.

Write N = d·b^J + y with J ≥ 3, d ≥ 1 and y < b^J.

*For b ≥ 4.* By Lemmas 5 and 6, W(N) ≥ d·(J − 2)·b^J − b²/2 ≥ d·b^J − b²/2. On the other side

```text
f(N) < N/(b − 1) < (d + 1)·b^J/(b − 1) ≤ 2d·b^J/3
```

So Q(N) > d·b^J/3 − b²/2 ≥ b³/3 − b²/2 = b²·(2b − 3)/6. This is more than 13 for b = 4 and grows with b.

*For b = 2.* Here c = 1 and d = 1. Lemma 5 gives W(N) = (J − 2)·2^J + W(y) + 2y. In base 2, f(N) = N − σ(N), which is Legendre's formula [2]. So

```text
Q(N) = (J − 3)·2^J + W(y) + y + σ(N)
```

If y = 0 then W(0) = 0 and σ(N) = 1, so Q ≥ 1. If y ≥ 1 then W(y) ≥ −2 by Lemma 6 and σ(N) ≥ 2, so Q ≥ −2 + 1 + 2 = 1. ∎

By Lemma 3, D_b(2N − 1) = 1 + Q(N) ≥ 2 and D_b(2N) = Q(N) + σ(N) ≥ 1.

## 12. Depth

**Step 5.** Let b ≥ 4. For every N ≥ 1, D_b(2N − 1) ≥ −(b² − 2) and D_b(2N) ≥ −(b² − 2). Equality holds exactly when the digits of N are (c − 1, c, d₀) with d₀ ≤ c for the odd row 2N − 1, and with d₀ ≤ c − 1 for the even row 2N.

By Steps 2 to 4, D_b ≥ −1 for N ≥ m*. For N < m* the four cases of Section 8 are used again.

**Case A.** d₁ and d₂ are at most c − 1, so Q ≥ −(b − 2)·(b + 1) − 2·min(d₀, c). If d₀ ≥ c then Q ≥ −b² + 2 and σ = 1, and both rows are at least −b² + 3. If d₀ < c then Q ≥ −(b − 2)·(b + 1) − (b − 2) = −b² + 4.

**Case B.** Q = −b² + d₁·(b − 1) + u − d₂·(b + 1). This is smallest for d₁ = c and d₂ = c − 1, where c·(b − 1) − (c − 1)·(b + 1) = b − 2c + 1 = 1. So

```text
Q ≥ −b² + 1 + u,    with equality exactly for d₁ = c and d₂ = c − 1
```

The odd row gives D_b(2N − 1) = 1 + Q ≥ −b² + 2 + u, with equality exactly when also u = 0, that is d₀ ≤ c. The even row has σ = 1 + [d₀ ≥ c], so D_b(2N) ≥ −b² + 2 + u + [d₀ ≥ c], with equality with −b² + 2 exactly when also d₀ < c.

**Case C.** Q = −(c − d₁)·b − c − d₁ + u grows with d₁, so Q ≥ −c·b − c = −b²/2 − b/2. Both rows are at least 1 − b²/2 − b/2, which is more than −b² + 2 because (b − 2)·(b + 1) > 0.

**Case D.** Q = 2d₀ − b ≥ −b, and both rows are at least 1 − b. ∎

The N with digits (c − 1, c, d₀) are N = (b³ − b²)/2 + d₀. For d₀ = 0 to c the odd rows 2N − 1 run from b³ − b² − 1 to b³ − b² + b − 1 in steps of 2. For d₀ = 0 to c − 1 the even rows 2N are the numbers between them. Together they are all n with b³ − b² − 1 ≤ n ≤ b³ − b² + b − 1.

For b = 2 the value −(b² − 2) = −2 is still the minimum, but it is attained at n = 3, 4, 5 and again at n = 7, 8, 9.

## 13. Proof of the theorems

| N | D_b(2N − 1) | D_b(2N) | step |
|---|---|---|---|
| 1 ≤ N < m* | ≤ −1 | ≤ −1 | 1 |
| N = m* | −1 | 0 | 2 |
| m* < N < b³ | ≥ 1 | ≥ 1 | 3 |
| N ≥ b³ | ≥ 2 | ≥ 1 | 4 |

Every n ≥ 1 is 2N − 1 or 2N for some N ≥ 1, so the table covers every row. D_b(n) is zero only for n = 2m* = b³ + b² + b − 2. It is negative before and positive after. This is Theorem A. Theorem B is Step 5 with the list of rows after it. ∎

The distance from the first minimum to the arrow, which [1] gave as 2b² + b − 1 under the measured position of the minimum, now follows. It is n(b) − (b³ − b² − 1) = 2b² + b − 1.

## 14. Numerical check

`tests/check_even_proof.py` checks the following for every even b up to 40. It prints one line per base, with PASS or with the names of the steps that fail. The range of N is up to b⁴ + 2b³ for b ≤ 16 and up to 3b³ for larger b.

| name | what is checked |
|---|---|
| lemma1 | Lemma 1 for every h |
| lemma2 | Lemma 2 for every h |
| lemma3 | Lemma 3, against D_b(n) counted carry by carry |
| lemma4 | Lemma 4 for every N < b³ |
| before | Steps 1 and 2 |
| after | Steps 3 and 4 |
| lemma6 | Lemma 6 |
| depth | Theorem B, the value and the exact set of rows |
| unique | the only solution is b³ + b² + b − 2 |

All bases pass. The raw output is in `tests/RESULTS.md`, Section 13.

`tests/check_even_independent.py` uses none of the formulas of this note. It only counts carries row by row, for every even b up to 64 and every n ≤ 3b³ + 300, and compares the zero, the signs, the minimum and the rows of the minimum with Theorems A and B. All 32 bases agree (`tests/RESULTS.md`, Section 14).

The count on a graphics card in [1], every n ≤ 3b³ + 300 for every even b below 2000, gave the same result.

## 15. Odd and even bases side by side

| | odd base, [1] Section 5.4 | even base, this note |
|---|---|---|
| carry rule | the middle digit depends on the incoming carry | every digit decides alone |
| odd rows | carries_b(h, h + 1) = carries_b(h + 1, h + 1) | carries_b(h, h + 1) = σ(h) − t(h) |
| counter | G(m) = Σ (κ(h) − 1), followed block by block | Q(N) = W(N) − f(N), closed form |
| crossing of zero | inside a strictly increasing stretch | from −1 to 0 to 1 at m* |
| minimum | −(b − 1)·(b + 2), at the row b³ − 1 | −(b² − 2), on the b + 1 rows from b³ − b² − 1 |

## 16. Limits

1. This is a written proof, checked numerically step by step. It has not been read by a second person, and it is not formalized in a proof assistant.
2. I did not find these statements for even bases in the sources I read for [1]. They may be known.
3. The note does not change the open questions of [1] about composite m.

## Acknowledgment

In version 1.0 I had counted the even bases and seen why the count held, but I had not written a general proof. Thanks to Md. Shorif Hossan, Assistant Professor of Applied Mathematics at the University of Dhaka, who remarked that uniqueness for the remaining even bases would be an interesting direction, I saw that counting was not enough and turned my attention back to the question I needed to look at. In version 1.1 I have tried to give the proof.

## References

1. J. Augustus, "Bow Draw: where the carries of the central binomial coefficients catch up with the number of rows", version 1.0, 2026, doi:10.5281/zenodo.24451375, https://github.com/JamesAugustus/bow-draw.
2. A.-M. Legendre, Essai sur la théorie des nombres, second edition, Courcier, Paris, 1808.
