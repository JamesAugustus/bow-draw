#!/usr/bin/env python3
# SPDX-License-Identifier: MIT
import sys

def carries(x, y, b):
    c = 0; carry = 0
    while x or y or carry:
        s = (x % b) + (y % b) + carry
        carry = 1 if s >= b else 0
        c += carry
        x //= b; y //= b
    return c
def sigma(h, b):
    n = 0
    while h: n += (h % b >= b // 2); h //= b
    return n
def t(h, b):
    n = 0
    while h % b == b - 1: n += 1; h //= b
    return n
def f(N, b):
    n = 0
    while N: N //= b; n += N
    return n
def Q_closed(N, b):
    a = b // 2
    d2, d1, d0 = N // (b * b), N // b % b, N % b
    u = 2 * max(0, d0 - a)
    if d2 < a and d1 < a:   W = -d1 * b - 2 * min(d0, a)
    elif d2 < a:            W = -(b - d1) * b + u
    elif d1 < a:            W = 2 * (d2 - a) * b * b + d1 * b + u
    else:                   W = 2 * (d2 - a) * b * b + (3 * d1 - b) * b + u + 2 * d0
    return W - d2 * (b + 1) - d1

B = int(sys.argv[1]) if len(sys.argv) > 1 else 40
names = ["lemma1", "lemma2", "lemma3", "lemma4", "before", "after", "lemma6", "depth", "unique"]
fails = 0
for b in range(2, B + 1, 2):
    a = b // 2
    ms = a * b * b + a * b + a - 1
    top = b**4 + 2 * b**3 if b <= 16 else 3 * b**3
    sg = [sigma(h, b) for h in range(top + 1)]
    W = [0]
    for h in range(top): W.append(W[-1] + 2 * sg[h] - 2)
    Q = [W[N] - f(N, b) for N in range(top + 1)]
    D, E, sol, ok3 = [0], 0, [], True
    for n in range(1, 2 * top):
        E += carries(n // 2, n - n // 2, b)
        N = (n + 1) // 2
        ok3 &= (E - n == (1 + Q[N] if n % 2 else Q[N] + sg[N]))
        D.append(E - n)
        if E == n: sol.append(n)
    c = {}
    c["lemma1"] = all(carries(h, h, b) == sg[h] for h in range(top))
    c["lemma2"] = all(carries(h, h + 1, b) == sg[h] - t(h, b) for h in range(top))
    c["lemma3"] = ok3
    c["lemma4"] = all(Q[N] == Q_closed(N, b) for N in range(1, b**3))
    c["before"] = all(Q[N] <= -2 and Q[N] + sg[N] <= -1 for N in range(1, ms)) and Q[ms] == -2 and sg[ms] == 2
    c["after"] = all(Q[N] >= 0 and sg[N] >= 1 for N in range(ms + 1, b**3)) and all(Q[N] >= 1 for N in range(b**3, top + 1))
    c["lemma6"] = all(2 * w >= -b * b for w in W)
    lo = min(D[1:])
    where = [n for n in range(1, len(D)) if D[n] == lo]
    c["depth"] = b == 2 or (lo == -(b * b - 2) and where == list(range(b**3 - b * b - 1, b**3 - b * b + b)))
    c["unique"] = sol == [b**3 + b * b + b - 2]
    bad = [k for k in names if not c[k]]
    fails += bool(bad)
    print(f"b = {b:>3}  n(b) = {sol[0] if sol else '-':>6}  " + (" ".join(bad) + " FAIL" if bad else "all steps PASS"))
print(f"{len(range(2, B + 1, 2))} even bases, {fails} failures")
sys.exit(1 if fails else 0)
