"""Generate publication-quality Annals figures for |p| + |x| (zero SciPy)."""
from pathlib import Path
import sys
import numpy as np
import matplotlib
matplotlib.use("Agg")
import matplotlib.pyplot as plt

sys.path.insert(0, str(Path(__file__).resolve().parent))
from verify_parity_and_tail import build_cauchy_collocation, double_primitive_bump

# Okabe-Ito colorblind-safe palette
BLUE = "#0072B2"
ORANGE = "#D55E00"
GREEN = "#009E73"
PURPLE = "#CC79A7"
SKY = "#56B4E9"
GRAY = "#555555"
_trapz = getattr(np, "trapezoid", None) or np.trapz

plt.rcParams.update({
    "font.family": "serif",
    "font.size": 9.5,
    "axes.titlesize": 10.0,
    "axes.labelsize": 9.5,
    "legend.fontsize": 8.0,
    "xtick.labelsize": 8.5,
    "ytick.labelsize": 8.5,
    "axes.spines.top": False,
    "axes.spines.right": False,
})


def make_fig1(out_dir: Path):
    fig, (ax1, ax2) = plt.subplots(1, 2, figsize=(10.2, 4.0), dpi=300)

    # Panel A: Separation margin Tr_lo(t) - Tr_hi(t) in t
    b_bounds = np.array([1.110, 2.257, 3.830, 2.257, 3.386, 4.232])
    ts = np.linspace(1.00, 1.82, 220)
    tr_lo = np.array([np.sum(np.exp(-t * b_bounds)) for t in ts])

    r_quad = np.linspace(0.0, 50.0, 5001)
    tr_hi = np.zeros_like(ts)
    for idx, t in enumerate(ts):
        a = 0.5 * t
        integrand = 2.0 * np.exp(-a * r_quad) * (r_quad + 1.0 / a) * (a / (np.pi * (a**2 + r_quad**2)))**2
        tr_hi[idx] = _trapz(integrand, r_quad)

    diff_milli = (tr_lo - tr_hi) * 1e3
    ax1.axhline(0.0, color=GRAY, ls=":", lw=1.0)
    ax1.fill_between(ts, 0.0, diff_milli, where=(diff_milli > 0), color=SKY, alpha=0.25,
                     label=r"Contradiction gap $> 0$ ($o_1 < e_2$ forced)")
    ax1.plot(ts, diff_milli, color=BLUE, lw=2.0, label=r"$10^3(\mathrm{Tr}_{\mathrm{lo}}(t) - \mathrm{Tr}_{\mathrm{hi}}(t))$")
    ax1.axvline(1.4, color=GRAY, ls="--", lw=1.0)

    a14 = 0.7
    tr_lo14 = float(np.sum(np.exp(-1.4 * b_bounds)))
    tr_hi14 = float(_trapz(2.0 * np.exp(-a14 * r_quad) * (r_quad + 1.0 / a14) * (a14 / (np.pi * (a14**2 + r_quad**2)))**2, r_quad))
    gap_14 = (tr_lo14 - tr_hi14) * 1e3
    cert_gap = (0.312368126533 - 0.310147080028) * 1e3
    ax1.scatter([1.4, 1.4], [gap_14, cert_gap], color=[BLUE, ORANGE], zorder=5, s=30)
    ax1.annotate(r"Quadrature gap $+5.44\times 10^{-3}$", xy=(1.4, gap_14), xytext=(1.02, 6.1),
                 fontsize=7.8, color=BLUE,
                 arrowprops=dict(arrowstyle="->", color=BLUE, lw=0.9))
    ax1.annotate(r"Rational gap $+2.22\times 10^{-3}$", xy=(1.4, cert_gap), xytext=(1.15, 1.35),
                 fontsize=7.8, color=ORANGE,
                 arrowprops=dict(arrowstyle="->", color=ORANGE, lw=0.9))
    ax1.set_xlabel(r"Inverse temperature $t$")
    ax1.set_ylabel(r"Trace separation $\times 10^3$")
    ax1.set_title(r"(a) Contradiction window ($e_2 \leq o_1$) peaking near $t = 7/5$")
    ax1.set_xlim(1.00, 1.82)
    ax1.set_ylim(-6.5, 7.5)
    ax1.legend(frameon=False, loc="lower right")

    # Panel B: Trotter integrand vs rational majorant at a = 7/10 on log scale
    a0 = 0.7
    r = np.linspace(0.0, 10.0, 800)
    f_exact = 2.0 * np.exp(-a0 * r) * (r + 1.0 / a0) * (a0 / (np.pi * (a0**2 + r**2)))**2
    exp_p5 = 1.0 + a0 * r + (a0 * r)**2 / 2.0 + (a0 * r)**3 / 6.0 + (a0 * r)**4 / 24.0 + (a0 * r)**5 / 120.0
    f_rat = 2.0 * (r + 1.0 / a0) / exp_p5 * (a0 / (3.14 * (a0**2 + r**2)))**2

    ax2.fill_between(r, f_exact, f_rat, color=ORANGE, alpha=0.22, label="Rational outward margin")
    ax2.semilogy(r, f_rat, color=ORANGE, ls="--", lw=1.8, label=r"Deg-5 rational majorant ($\pi \mapsto 3.14$)")
    ax2.semilogy(r, f_exact, color=BLUE, lw=2.0, label=r"Doubled Trotter integrand $2f_{7/10}(r)$")
    ax2.set_xlabel(r"Radial offset $r$ ($1280$ bins on $[0, 10]$)")
    ax2.set_ylabel(r"Integrand density (log scale)")
    ax2.set_title(r"(b) Decreasing Trotter kernel and rational majorant")
    ax2.set_xlim(0.0, 10.0)
    ax2.set_ylim(2e-6, 1.2)
    ax2.legend(frameon=False, loc="lower left")

    fig.tight_layout(pad=1.2)
    for ext in ("png", "pdf"):
        fig.savefig(out_dir / f"fig1_parity_certificate.{ext}", bbox_inches="tight")
    plt.close(fig)


def make_fig2(out_dir: Path):
    fig, (ax1, ax2) = plt.subplots(1, 2, figsize=(10.2, 4.0), dpi=300)

    Lc, Nc = 80.0, 640
    xc, dx_c, Tc = build_cauchy_collocation(Lc, Nc)
    V0 = np.abs(xc)
    evals0, evecs0 = np.linalg.eigh(Tc + np.diag(V0))
    l1_0, l2_0 = evals0[0], evals0[1]
    u1_0 = evecs0[:, 0] / np.sqrt(dx_c)
    u2_0 = evecs0[:, 1] / np.sqrt(dx_c)
    F0 = (u2_0**2) / l2_0 - (u1_0**2) / l1_0
    D0 = (u2_0**2) - (u1_0**2)

    # Panel A: x^6 F0(x) and x^6 D0(x) on [0, 14]
    mask = (xc >= 0.0) & (xc <= 14.0)
    xp = xc[mask]
    yF = (xp**6) * F0[mask]
    yD = (xp**6) * D0[mask]
    ymax = max(float(np.max(yF)), float(np.max(yD)))
    iF = int(np.where(yF[:-1] * yF[1:] < 0)[0][-1])
    iD = int(np.where(yD[:-1] * yD[1:] < 0)[0][-1])
    xF_cross = float(xp[iF] - yF[iF] * (xp[iF + 1] - xp[iF]) / (yF[iF + 1] - yF[iF]))
    xD_cross = float(xp[iD] - yD[iD] * (xp[iD + 1] - xp[iD]) / (yD[iD + 1] - yD[iD]))

    ax1.axhline(0.0, color=GRAY, ls=":", lw=1.0)
    ax1.axvspan(5.5, 14.0, color=SKY, alpha=0.18, label=r"Both $F_0(x) < 0$ and $D_0(x) < 0$ ($x \geq 5.5$)")
    ax1.plot(xp, yF, color=BLUE, lw=2.0, label=r"$x^6 F_0(x)$ (ratio sensitivity)")
    ax1.plot(xp, yD, color=ORANGE, ls="--", lw=1.9, label=r"$x^6 D_0(x)$ (gap sensitivity)")
    ax1.scatter([xF_cross, xD_cross], [0.0, 0.0], color=[BLUE, ORANGE], zorder=5, s=22)
    ax1.annotate(rf"$F_0 = 0$ ($x \approx {xF_cross:.2f}$)", xy=(xF_cross, 0.0), xytext=(0.4, -0.82),
                 fontsize=7.8, color=BLUE,
                 arrowprops=dict(arrowstyle="->", color=BLUE, lw=0.9))
    ax1.annotate(rf"$D_0 = 0$ ($x \approx {xD_cross:.2f}$)", xy=(xD_cross, 0.0), xytext=(6.4, 1.55),
                 fontsize=7.8, color=ORANGE,
                 arrowprops=dict(arrowstyle="->", color=ORANGE, lw=0.9))
    ax1.set_xlabel(r"Position $x \geq 0$")
    ax1.set_ylabel(r"Weighted sensitivity $x^6 F_0(x),\, x^6 D_0(x)$")
    ax1.set_title(r"(a) Asymptotic $r^{-6}$ vs $r^{-8}$ tail dominance")
    ax1.set_xlim(0.0, 14.0)
    ax1.set_ylim(-1.1, max(2.2, ymax * 1.1))
    ax1.legend(frameon=False, loc="upper right")

    # Panel B: Ratio and Gap shifts vs bump support radius R (delta = 0.20)
    Rs = np.array([4.0, 5.5, 7.0, 9.0, 11.0])
    delta = 0.20
    r0, g0 = l2_0 / l1_0, l2_0 - l1_0
    dr_p, dr_m, dg_p, dg_m = [], [], [], []
    for Rb in Rs:
        h = double_primitive_bump(np.abs(xc), float(Rb))
        ev_p = np.linalg.eigvalsh(Tc + np.diag(V0 + delta * h))[:2]
        ev_m = np.linalg.eigvalsh(Tc + np.diag(V0 - delta * h))[:2]
        dr_p.append((ev_p[1] / ev_p[0] - r0) * 1e5)
        dr_m.append((ev_m[1] / ev_m[0] - r0) * 1e5)
        dg_p.append(((ev_p[1] - ev_p[0]) - g0) * 1e5)
        dg_m.append(((ev_m[1] - ev_m[0]) - g0) * 1e5)

    ax2.axhline(0.0, color=GRAY, ls=":", lw=1.0)
    ax2.axvspan(5.5, 11.5, color=SKY, alpha=0.18, label=r"Sampled tail regime ($R \geq 5.5$)")
    ax2.plot(Rs, dr_p, "o-", color=BLUE, lw=1.8, ms=4.5, label=r"Convex $\Delta(\lambda_2/\lambda_1) \times 10^5$")
    ax2.plot(Rs, dr_m, "s--", color=ORANGE, lw=1.8, ms=4.5, label=r"Concave $\Delta(\lambda_2/\lambda_1) \times 10^5$")
    ax2.plot(Rs, dg_p, "^-", color=GREEN, lw=1.6, ms=4.5, label=r"Convex $\Delta(\lambda_2-\lambda_1) \times 10^5$")
    ax2.plot(Rs, dg_m, "v--", color=PURPLE, lw=1.6, ms=4.5, label=r"Concave $\Delta(\lambda_2-\lambda_1) \times 10^5$")
    ax2.set_xlabel(r"Bump parameter $R$ (curvature support $[R+0.1, R+0.9]$)")
    ax2.set_ylabel(r"Spectral shift $\times 10^5$ ($\delta = 0.20$)")
    ax2.set_title(r"(b) Both ratio and gap reverse for $R \geq 5.5$")
    ax2.set_xlim(3.8, 11.5)
    ax2.set_ylim(-6.0, 6.5)
    ax2.legend(frameon=False, loc="upper right", ncol=1)

    fig.tight_layout(pad=1.2)
    for ext in ("png", "pdf"):
        fig.savefig(out_dir / f"fig2_tail_reversal.{ext}", bbox_inches="tight")
    plt.close(fig)


def main():
    out_dir = Path(__file__).resolve().parent.parent / "figures"
    out_dir.mkdir(parents=True, exist_ok=True)
    make_fig1(out_dir)
    make_fig2(out_dir)
    print("Generated figures in", out_dir)


if __name__ == "__main__":
    main()
