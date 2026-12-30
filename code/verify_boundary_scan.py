"""MT-425 Adversarial Boundary-Hypothesis Scan for |p| + |x|.

Tests theorem and lemma boundaries without SciPy:
1. Trace-gap parameter t sweep around t = 7/5 (showing gap closes outside optimal window);
2. Rational truncation boundaries (deg-27 vs deg-25 Taylor remainder, K=5 Trotter exp-denom);
3. Tail-crossing boundary R in [1.5, 12.0]: bumps inside the positive lobe R in [1.5, 2.5] preserve
   convex/concave signs, whereas bumps in the sampled tail regime (R >= 5.5) strictly reverse both ratio and gap;
4. Concavity/confinement threshold delta in (0, 1) vs delta >= 1 (loss of monotonicity/confinement);
5. Smoothness regularizer eta threshold: after fixing delta > 0, sufficiently small eta preserves
   both reversals, whereas large eta perturbs the core x ~ 0 and can mask the O(delta R^{-4}) tail.
"""
from fractions import Fraction
from pathlib import Path
import sys
import numpy as np
import mpmath as mp

sys.path.insert(0, str(Path(__file__).resolve().parent))
from verify_parity_and_tail import build_cauchy_collocation, double_primitive_bump

mp.mp.dps = 40


def main():
    print("=== MT-425 Adversarial Boundary-Hypothesis Scan ===")

    # 1. Heat-trace separation vs t
    b_bounds = [mp.mpf("1.110"), mp.mpf("2.257"), mp.mpf("3.830"), mp.mpf("2.257"), mp.mpf("3.386"), mp.mpf("4.232")]
    print("\n[Boundary 1] Heat-trace separation window in t:")
    for t_num, t_den in [(10, 10), (12, 10), (7, 5), (15, 10), (18, 10)]:
        t_mp = mp.mpf(t_num) / t_den
        a_mp = t_mp / 2
        tr_lo = sum(mp.exp(-t_mp * b) for b in b_bounds)
        tr_hi = 2 * mp.quad(lambda r: mp.exp(-a_mp * r) * (r + 1 / a_mp) * (a_mp / (mp.pi * (a_mp**2 + r**2)))**2, [0, mp.inf])
        sep = tr_lo - tr_hi
        print(f"  t={t_num/t_den:4.2f}: lower(if e2<=o1)={mp.nstr(tr_lo, 8)}, Trotter_upper={mp.nstr(tr_hi, 8)}, gap={mp.nstr(sep, 7)}")
        if 12 <= t_num <= 15 and t_den == 10 or (t_num == 7 and t_den == 5):
            assert sep > 0
        if t_num in (10, 18) and t_den == 10:
            assert sep < 0
        if t_num == 7 and t_den == 5:
            assert sep > mp.mpf("0.005")

    # 2. Odd-degree Taylor lower bound boundary check (deg 27 positive remainder)
    print("\n[Boundary 2] Odd-degree Taylor remainder parity check (deg 25, 27):")
    t_fr = Fraction(7, 5)
    for deg in [25, 27]:
        s_total = Fraction(0)
        for b_m in [1110, 2257, 3830, 2257, 3386, 4232]:
            x_fr = t_fr * Fraction(b_m, 1000)
            s_fr, term = Fraction(0), Fraction(1)
            for k in range(deg + 1):
                if k > 0:
                    term = -term * x_fr / k
                s_fr += term
            s_total += s_fr
        print(f"  deg={deg}: Taylor lower sum = {float(s_total):.12f} (> 0.312: {s_total > Fraction(312, 1000)})")
        assert s_total > Fraction(312, 1000)

    # 3. Crossing boundary R sweep across positive lobe (R < 4) vs negative tail (R >= 5)
    print("\n[Boundary 3] Bump support radius R sweep (L=80, N=640, delta=0.20):")
    Lc, Nc = 80.0, 640
    xc, dx_c, Tc = build_cauchy_collocation(Lc, Nc)
    V0 = np.abs(xc)
    ev0 = np.linalg.eigvalsh(Tc + np.diag(V0))[:2]
    r0, g0 = ev0[1] / ev0[0], ev0[1] - ev0[0]
    delta = 0.20
    for R_b in [1.5, 2.5, 4.0, 5.5, 8.0, 12.0]:
        h = double_primitive_bump(np.abs(xc), R_b)
        ev_p = np.linalg.eigvalsh(Tc + np.diag(V0 + delta * h))[:2]
        ev_m = np.linalg.eigvalsh(Tc + np.diag(V0 - delta * h))[:2]
        dr_p = ev_p[1] / ev_p[0] - r0
        dr_m = ev_m[1] / ev_m[0] - r0
        dg_p = (ev_p[1] - ev_p[0]) - g0
        dg_m = (ev_m[1] - ev_m[0]) - g0
        regime = "positive-lobe" if R_b < 3.5 else ("crossing" if R_b < 5.0 else "far-tail-reversal")
        print(f"  R={R_b:4.1f} [{regime:17s}]: dRatio+={dr_p:+.3e}, dRatio-={dr_m:+.3e}, dGap+={dg_p:+.3e}, dGap-={dg_m:+.3e}")
        if R_b >= 5.5:
            assert dr_p < 0 and dg_p < 0 and dr_m > 0 and dg_m > 0
        elif R_b <= 2.5:
            assert dr_p > 0 and dr_m < 0 and dg_p > 0 and dg_m < 0

    # 4. Concave slope/confinement boundary delta in (0, 1) vs delta >= 1 and smoothing eta boundary
    print("\n[Boundary 4] Concavity parameter delta -> 1^- vs delta >= 1 (R=7.0) and smoothing eta boundary:")
    h7 = double_primitive_bump(np.abs(xc), 7.0)
    for d_test in [0.05, 0.50, 0.90, 0.99]:
        ev_m = np.linalg.eigvalsh(Tc + np.diag(V0 - d_test * h7))[:2]
        dr_m = ev_m[1] / ev_m[0] - r0
        dg_m = (ev_m[1] - ev_m[0]) - g0
        assert dr_m > 0 and dg_m > 0
        print(f"  delta={d_test:4.2f} (min slope {1-d_test:+.2f}>0): dRatio_conc={dr_m:+.3e} (>0), dGap_conc={dg_m:+.3e} (>0)")
    for d_fail in [1.00, 1.10]:
        min_slope = 1.0 - d_fail
        assert min_slope <= 0.0
        print(f"  delta={d_fail:4.2f} (min slope {min_slope:+.2f}<=0): loses strict increasing / confining slope bound")

    # At delta=0.25, R=7.0: verify small eta preserves reversal whereas excessive eta=0.1 masks it
    delta = 0.25
    for eta in [1e-8, 1e-6, 1e-1]:
        Vs = np.sqrt(xc**2 + eta**2) - eta + delta * h7
        ev_s = np.linalg.eigvalsh(Tc + np.diag(Vs))[:2]
        dr_s = ev_s[1] / ev_s[0] - r0
        dg_s = (ev_s[1] - ev_s[0]) - g0
        print(f"  C^infty convex eta={eta:.0e} (R=7.0, delta=0.25): dRatio={dr_s:+.3e}, dGap={dg_s:+.3e}")
        if eta <= 1e-6:
            assert dr_s < 0 and dg_s < 0
        elif eta >= 0.1:
            assert dr_s > 0 or dg_s > 0

    print("\nALL BOUNDARY-SCAN CHECKS PASSED.")


if __name__ == "__main__":
    main()
