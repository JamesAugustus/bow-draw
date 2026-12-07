#!/usr/bin/env python3
# SPDX-License-Identifier: MIT
def carries(x, y, b):
    c = 0; carry = 0
    while x or y or carry:
        s = (x % b) + (y % b) + carry
        carry = 1 if s >= b else 0
        c += carry
        x //= b; y //= b
    return c

def run(b, Nmax):
    nstar = b**3 + b**2 + b - 2
    c = b // 2
    E = 0
    zeros = []
    Dmin = None; argmins = []
    signs_ok = True
    for n in range(1, Nmax + 1):
        E += carries(n // 2, (n + 1) // 2, b)   # row n: floor(n/2)+ceil(n/2)
        D = E - n
        if D == 0:
            zeros.append(n)
        if n < nstar and D >= 0: signs_ok = False
        if n > nstar and D <= 0: signs_ok = False
        if Dmin is None or D < Dmin:
            Dmin = D; argmins = [n]
        elif D == Dmin:
            argmins.append(n)
    return nstar, zeros, signs_ok, Dmin, argmins

print(f"{'b':>3} {'n(b)':>9} {'zeros==[n(b)]':>13} {'signOK':>6} {'min':>8} {'-(b^2-2)':>9} {'depth set OK':>12}")
for b in range(2, 65, 2):
    Nmax = 3*b**3 + 300
    nstar, zeros, signs_ok, Dmin, argmins = run(b, Nmax)
    uniq = (zeros == [nstar])
    # expected depth facts
    if b >= 4:
        exp_min = -(b**2 - 2)
        exp_set = list(range(b**3 - b**2 - 1, b**3 - b**2 + b - 1 + 1))
        depth_ok = (Dmin == exp_min) and (sorted(argmins) == exp_set)
        emin_str = str(exp_min)
    else:
        exp_min = -2
        exp_set = [3,4,5,7,8,9]
        depth_ok = (Dmin == exp_min) and (sorted(argmins) == exp_set)
        emin_str = str(exp_min)
    print(f"{b:>3} {nstar:>9} {str(uniq):>13} {str(signs_ok):>6} {Dmin:>8} {emin_str:>9} {str(depth_ok):>12}")
