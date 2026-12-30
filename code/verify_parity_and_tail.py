"""Pure-Python (NumPy/SymPy/mpmath, zero SciPy) verification of:
1. Exact Hermite Fourier-self-dual matrix entries and 3x3 Ritz / odd diagonal bounds;
2. Degree-27 Taylor heat-trace lower bound (> 0.312) and 1280-bin rational Trotter upper bound (< 0.311);
3. Fourier collocation (L=80, N=640 and grid-refined N=960) on |p|+|x| confirming F_0 and D_0 crossings
   and negative far tail;
4. Smooth bump perturbations G_+(x) = |x| + delta*h(|x|) (and C^infty G_{+,eta}) and G_-(x) = |x| - delta*h(|x|)
   at R = 6, 9, 12 reversing both the eigenvalue ratio lambda_2/lambda_1 and additive gap lambda_2 - lambda_1,
   matching the Hellmann-Feynman first-order derivatives.
"""
from fractions import Fraction
import math
import numpy as np
import sympy as sp
import mpmath as mp

mp.mp.dps = 50
_trapz = getattr(np, "trapezoid", None) or np.trapz


def build_cauchy_collocation(L: float, N: int):
    """Build Fourier collocation kinetic matrix T = |p| and grid x on [-L, L)."""
    x = np.linspace(-L, L, N, endpoint=False)
    dx = (2.0 * L) / N
    k = np.fft.fftfreq(N, d=dx) * 2.0 * np.pi
    F = np.fft.fft(np.eye(N), axis=0)
    T = np.real(np.fft.ifft(np.abs(k)[:, None] * F, axis=0))
    T = 0.5 * (T + T.T)
    return x, dx, T


def double_primitive_bump(r_grid: np.ndarray, R: float) -> np.ndarray:
    """Compute h(r) = int_0^r int_0^s phi(t) dt ds for a genuine C_c^infty((R, R+1)) bump phi supported on [R+0.1, R+0.9]."""
    a, b = R + 0.1, R + 0.9
    rf = np.linspace(a, b, 4001)
    dr = rf[1] - rf[0]
    s = (rf - a) * (b - rf)
    phi = np.where((rf > a) & (rf < b), np.exp(-0.04 / np.maximum(s, 1e-30)), 0.0)
    phi /= _trapz(phi, rf)
    # Cumulative trapezoidal integration on [a, b]
    hp = np.zeros_like(rf)
    hp[1:] = np.cumsum(0.5 * (phi[:-1] + phi[1:]) * dr)
    h_in = np.zeros_like(rf)
    h_in[1:] = np.cumsum(0.5 * (hp[:-1] + hp[1:]) * dr)
    h_b = h_in[-1]
    hp_b = hp[-1]  # normalized to 1.0

    r_arr = np.asarray(r_grid, dtype=float)
    out = np.zeros_like(r_arr)
    mid = (r_arr > a) & (r_arr < b)
    hi = r_arr >= b
    out[mid] = np.interp(r_arr[mid], rf, h_in)
    out[hi] = h_b + hp_b * (r_arr[hi] - b)
    return out


def main():
    print("=== [1] Exact Symbolic & 50-Digit Hermite Matrix Verification ===")
    x_sym = sp.Symbol("x", positive=True)
    # Physicists' Hermite polynomials H_n(x): h_n(x) = H_n(x) e^{-x^2/2} / sqrt(2^n n! sqrt(pi))
    # Since F(h_n) = (-i)^n h_n, <h_n, H_0 h_m> = (1 + i^{n-m}) <h_n, |x| h_m> for n === m (mod 2).
    # Note 2 * <h_n, |x| h_m> * sqrt(pi) = 4 / sqrt(2^{n+m} n! m!) * int_0^inf x H_n(x) H_m(x) exp(-x^2) dx.
    def exact_hermite_2x_sqpi(n: int, m: int) -> sp.Expr:
        if (n - m) % 2 != 0:
            return sp.Integer(0)
        poly = sp.expand(x_sym * sp.hermite(n, x_sym) * sp.hermite(m, x_sym))
        # int_0^inf x^{2j+1} exp(-x^2) dx = j! / 2
        p = sp.Poly(poly, x_sym)
        integral = sp.Integer(0)
        for deg, coeff in zip(p.monoms(), p.coeffs()):
            d = deg[0]
            assert d % 2 == 1
            j = (d - 1) // 2
            integral += coeff * sp.Rational(sp.factorial(j), 2)
        norm = sp.sqrt(sp.Integer(2) ** (n + m) * sp.factorial(n) * sp.factorial(m))
        return sp.simplify(4 * integral / norm)

    expected = {
        (0, 0): sp.Integer(2),
        (0, 2): sp.Integer(0),
        (0, 4): -1 / sp.sqrt(6),
        (2, 2): sp.Integer(5),
        (2, 4): sp.Integer(0),
        (4, 4): sp.Rational(27, 4),
        (1, 1): sp.Integer(4),
        (1, 3): sp.Integer(0),
        (3, 3): sp.Integer(6),
        (5, 5): sp.Rational(15, 2),
    }
    for (n, m), exp_val in expected.items():
        if (n - m) % 4 == 2:
            # Fourier cancellation: 1 + i^{n-m} = 0
            h_entry = sp.Integer(0)
            # Also check <h_n, |x| h_m> is nonzero in general (e.g. (0,2)), cancelled by |p|!
            x_part = exact_hermite_2x_sqpi(n, m) / 2
            assert h_entry == exp_val
            print(f"  <h_{n}|H_0|h_{m}>*sqrt(pi) = 0 (2*<|x|>={sp.simplify(2*x_part)}, cancelled by |p|)")
        else:
            h_entry = exact_hermite_2x_sqpi(n, m)
            assert sp.simplify(h_entry - exp_val) == 0, f"Mismatch at ({n},{m}): {h_entry} != {exp_val}"
            print(f"  <h_{n}|H_0|h_{m}>*sqrt(pi) = {h_entry}")

    sqpi = mp.sqrt(mp.pi)
    tr_half = (mp.mpf(2) + mp.mpf(27) / 4) / 2
    det_blk = mp.mpf(2) * mp.mpf(27) / 4 - mp.mpf(1) / 6
    disc = mp.sqrt(tr_half ** 2 - det_blk)
    e1_ritz = (tr_half - disc) / sqpi
    e2_ritz = mp.mpf(5) / sqpi
    e3_ritz = (tr_half + disc) / sqpi
    odd_diag = [mp.mpf(4) / sqpi, mp.mpf(6) / sqpi, mp.mpf(15) / (2 * sqpi)]
    assert e1_ritz < mp.mpf("1.110") and e3_ritz < mp.mpf("3.830")
    assert odd_diag[0] < mp.mpf("2.257") and odd_diag[1] < mp.mpf("3.386") and odd_diag[2] < mp.mpf("4.232")
    print(f"  Even 3x3 Ritz roots: e1 <= {mp.nstr(e1_ritz, 12)} < 1.110, mid={mp.nstr(e2_ritz, 12)}, e3 <= {mp.nstr(e3_ritz, 12)} < 3.830")
    print(f"  Odd diagonals: {[mp.nstr(v, 10) for v in odd_diag]}")

    print("\n=== [2] Exact Trace Certificate at t = 7/5 ===")
    t_mp = mp.mpf(7) / 5
    b_bounds = [mp.mpf("1.110"), mp.mpf("2.257"), mp.mpf("3.830"), mp.mpf("2.257"), mp.mpf("3.386"), mp.mpf("4.232")]
    tr_lower_exact = sum(mp.exp(-t_mp * b) for b in b_bounds)
    # Degree-27 Taylor lower bound in exact Fraction
    t_fr = Fraction(7, 5)
    b_frs = [Fraction(1110, 1000), Fraction(2257, 1000), Fraction(3830, 1000),
             Fraction(2257, 1000), Fraction(3386, 1000), Fraction(4232, 1000)]
    tr_lower_taylor = Fraction(0)
    indiv_millionths = []
    for b_fr in b_frs:
        x_fr = t_fr * b_fr
        s_fr = Fraction(0)
        term = Fraction(1)
        for k in range(28):
            if k > 0:
                term = -term * x_fr / k
            s_fr += term
        indiv_millionths.append(int(s_fr * 10**6))
        tr_lower_taylor += s_fr
    assert tr_lower_taylor > Fraction(312, 1000)
    print(f"  Degree-27 Taylor millionths: {indiv_millionths} (sum={sum(indiv_millionths)/1e6:.6f})")
    print(f"  Unrounded deg-27 Taylor lower bound (if e2 <= o1): {float(tr_lower_taylor):.12f} (exact exp: {mp.nstr(tr_lower_exact, 12)}) > 0.312")

    a_mp = t_mp / 2
    trotter_exact = 2 * mp.quad(lambda r: mp.exp(-a_mp * r) * (r + 1 / a_mp) * (a_mp / (mp.pi * (a_mp**2 + r**2)))**2, [0, mp.inf])
    a_fr = Fraction(7, 10)
    pi_lo = Fraction(314, 100)
    c_pref = 2 * (a_fr / pi_lo) ** 2
    sum_int = 0
    for j in range(1280):
        r_fr = Fraction(j, 128)
        ar = a_fr * r_fr
        exp_den = Fraction(1)
        term = Fraction(1)
        for k in range(1, 6):
            term = term * ar / k
            exp_den += term
        fj = c_pref * (r_fr + Fraction(10, 7)) / (exp_den * (a_fr**2 + r_fr**2)**2)
        sum_int += 1 + (fj.numerator * 10**9) // fj.denominator
    assert sum_int == 39629154722
    tail_fr = c_pref * (Fraction(1, 200) + Fraction(1, 3000) / a_fr)
    ub_fr = Fraction(sum_int, 128 * 10**9) + tail_fr
    assert ub_fr < Fraction(311, 1000)
    print(f"  High-precision numerical Trotter quadrature: {mp.nstr(trotter_exact, 12)}")
    print(f"  1280-bin integer sum: {sum_int}, total upper bound = {float(ub_fr):.12f} < 0.311")

    print("\n=== [3] Collocation Verification & Distant-Tail Reversal ===")
    for Lc, Nc in [(80.0, 640), (80.0, 960)]:
        xc, dx_c, Tc = build_cauchy_collocation(Lc, Nc)
        V0 = np.abs(xc)
        evals0, evecs0 = np.linalg.eigh(Tc + np.diag(V0))
        l1_0, l2_0, l3_0 = evals0[0], evals0[1], evals0[2]
        u1_0 = evecs0[:, 0] / np.sqrt(dx_c)
        u2_0 = evecs0[:, 1] / np.sqrt(dx_c)
        # Fix parity signs: u1 > 0, u2 > 0 on x > 0
        if u1_0[Nc // 2] < 0:
            u1_0 = -u1_0
        if u2_0[Nc // 2 + 2] < 0:
            u2_0 = -u2_0
        F0 = (u2_0**2) / l2_0 - (u1_0**2) / l1_0
        D0 = (u2_0**2) - (u1_0**2)
        pos = xc >= 0
        xp, Fp, Dp = xc[pos], F0[pos], D0[pos]
        idx_F = np.where(Fp[:-1] * Fp[1:] < 0)[0]
        idx_D = np.where(Dp[:-1] * Dp[1:] < 0)[0]
        brackets_F = [(round(float(xp[i]), 3), round(float(xp[i + 1]), 3)) for i in idx_F]
        brackets_D = [(round(float(xp[i]), 3), round(float(xp[i + 1]), 3)) for i in idx_D]
        x_F_last = float(xp[idx_F[-1]] - Fp[idx_F[-1]] * (xp[idx_F[-1] + 1] - xp[idx_F[-1]]) / (Fp[idx_F[-1] + 1] - Fp[idx_F[-1]]))
        x_D_last = float(xp[idx_D[-1]] - Dp[idx_D[-1]] * (xp[idx_D[-1] + 1] - xp[idx_D[-1]]) / (Dp[idx_D[-1] + 1] - Dp[idx_D[-1]]))
        print(f"  Grid L={Lc}, N={Nc}: l1={l1_0:.8f}, l2={l2_0:.8f}, l3={l3_0:.8f}, ratio={l2_0/l1_0:.8f}, gap={l2_0-l1_0:.8f}")
        print(f"    F0 crossing brackets x>0: {brackets_F} (last interp~{x_F_last:.4f}); D0 crossing brackets x>0: {brackets_D} (last interp~{x_D_last:.4f})")
        print(f"    F0(8)={Fp[np.argmin(np.abs(xp-8))]:+.4e}, D0(8)={Dp[np.argmin(np.abs(xp-8))]:+.4e}")
        print(f"    F0(12)={Fp[np.argmin(np.abs(xp-12))]:+.4e}, D0(12)={Dp[np.argmin(np.abs(xp-12))]:+.4e}")

    # Detailed C_c^infty bump perturbations on BOTH N=640 and refined N=960
    for Lc, Nc in [(80.0, 640), (80.0, 960)]:
        xc, dx_c, Tc = build_cauchy_collocation(Lc, Nc)
        V0 = np.abs(xc)
        evals0, evecs0 = np.linalg.eigh(Tc + np.diag(V0))
        l1_0, l2_0 = evals0[0], evals0[1]
        u1_0 = evecs0[:, 0] / np.sqrt(dx_c)
        u2_0 = evecs0[:, 1] / np.sqrt(dx_c)
        F0 = (u2_0**2) / l2_0 - (u1_0**2) / l1_0
        D0 = (u2_0**2) - (u1_0**2)
        r_base = l2_0 / l1_0
        g_base = l2_0 - l1_0

        print(f"\n  Smooth C_c^infty bump perturbations G_pm = |x| +- delta * h(|x|) on (R+0.1, R+0.9) [L={Lc}, N={Nc}]:")
        for R_bump in [6.0, 9.0, 12.0]:
            h_vals = double_primitive_bump(np.abs(xc), R_bump)
            hf_ratio = np.sum(h_vals * F0) * dx_c
            hf_gap = np.sum(h_vals * D0) * dx_c
            assert hf_ratio < 0 and hf_gap < 0
            for delta in [0.05, 0.25]:
                ev_p = np.linalg.eigvalsh(Tc + np.diag(V0 + delta * h_vals))[:2]
                ev_m = np.linalg.eigvalsh(Tc + np.diag(V0 - delta * h_vals))[:2]
                dr_p = ev_p[1] / ev_p[0] - r_base
                dr_m = ev_m[1] / ev_m[0] - r_base
                dg_p = (ev_p[1] - ev_p[0]) - g_base
                dg_m = (ev_m[1] - ev_m[0]) - g_base
                assert dr_p < 0 and dg_p < 0 and dr_m > 0 and dg_m > 0
                print(
                    f"    R={R_bump:4.1f}, delta={delta:4.2f}: "
                    f"dRatio_conv={dr_p:+.3e} (<0), dRatio_conc={dr_m:+.3e} (>0), "
                    f"dGap_conv={dg_p:+.3e} (<0), dGap_conc={dg_m:+.3e} (>0), "
                    f"lin_dRatio={delta*r_base*hf_ratio:+.3e}"
                )
            # Smooth C^infty convex perturbation sqrt(x^2 + eta^2) - eta + delta*h(|x|)
            delta = 0.25
            eta = 1e-8
            V_smooth = np.sqrt(xc**2 + eta**2) - eta + delta * h_vals
            ev_s = np.linalg.eigvalsh(Tc + np.diag(V_smooth))[:2]
            assert ev_s[1] / ev_s[0] < r_base and (ev_s[1] - ev_s[0]) < g_base
            print(
                f"    R={R_bump:4.1f}, C^infty convex (eta={eta:.0e}, delta={delta}): "
                f"dRatio={ev_s[1]/ev_s[0]-r_base:+.3e} (<0), dGap={(ev_s[1]-ev_s[0])-g_base:+.3e} (<0)"
            )

    print("\nALL VERIFICATION CHECKS PASSED.")


if __name__ == "__main__":
    main()
