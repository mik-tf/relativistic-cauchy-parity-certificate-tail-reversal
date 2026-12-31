---
title: "When far tails overturn local rules: parity and spectral reversals for the 1D relativistic Cauchy operator"
description: "A plain-language guide to the paper: why the first excited state of the relativistic |p|+|x| operator is strictly odd, and how distant bumps reverse both convex and concave eigenvalue bounds."
author: "Michaël Perreault"
date: "2026-12-31"
format: "article"
mainfont: "Latin Modern Roman"
mainfontoptions: "SmallCapsFont=Latin Modern Roman Caps"
sansfont: "Latin Modern Sans"
monofont: "Latin Modern Mono"
greekfont: "cmunrm.otf"
greekfontoptions: "BoldFont=cmunbx.otf,ItalicFont=cmunti.otf,BoldItalicFont=cmunbi.otf"
toc: false
header_footer_policy: "all"
footer: "© 2026 Michaël Perreault · CC BY 4.0"
pageof: true
date_footer: "YYYY-MM-DD"
header-includes:
  - \usepackage{float}
  - \floatplacement{figure}{H}
header_title: "When far tails overturn local rules"
---

**Abstract.** In classical one-dimensional Sturm-Liouville intuition, stiffening a symmetric well near the origin tends to widen the gap between the lowest two energy levels, while softening it tends to narrow the gap. For the relativistic Cauchy operator $H_0 = |p| + |x|$ (replacing $-\partial_x^2$ by $|p| = \sqrt{-\partial_x^2}$), gentle changes near the origin behave similarly. Yet both comparison heuristics fail when a small smooth curvature bend is placed sufficiently far out in the tail. This text explains why: first, a short trace certificate proves that the second energy level really is the first odd state; second, lifting that odd state into three dimensions shows that it decays faster at large distances than the even ground state, so any distant upward bend lowers both the eigenvalue ratio and the energy gap, while any distant downward bend raises them both. It accompanies a research paper containing the full proofs.

**Keywords.** relativistic Cauchy operator; eigenvalue ratio; spectral gap; parity ordering; tail asymptotics.

*Version 1.0.1, 2026-12-31. DOI: [10.5281/zenodo.25822978](https://doi.org/10.5281/zenodo.25822978). This text is licensed under CC BY 4.0.*

# From local vibrations to a nonlocal jump operator {#sec.nonlocal}

The standard Schrödinger operator $-\partial_x^2 + V(x)$ measures kinetic energy by curvature: a particle moves smoothly through nearby points, and its bound states decay faster than an exponential in a confining well $V(x)$. Classical theorems of Ashbaugh and Benguria [AB89a; AB89b] and Lavine [Lav94] establish optimal spectral-gap lower bounds and Dirichlet eigenvalue-ratio upper bounds ($\lambda_2/\lambda_1 \le 4$) under symmetry, convexity, or nonnegativity hypotheses on bounded intervals, and Horváth and Kiss [HK05] prove real-line ratio upper bounds for nonnegative single-well potentials.

The relativistic Cauchy operator $H_0 = |p| + |x|$ replaces $-\partial_x^2$ by its square root $\sqrt{-\partial_x^2}$. In position space, $|p|$ is nonlocal: it corresponds to long-range Cauchy jumps rather than local diffusion. Because of those rare long jumps, a bound state cannot decay exponentially. Instead, its tail dies off as an inverse power of distance.

# Proving which state comes second {#sec.second}

Before comparing how $\lambda_1$ and $\lambda_2$ respond to perturbations, one must know which state $\lambda_2$ actually is. Even though the potential $|x|$ is symmetric and the ground state $u_1$ is positive and even, nonlocal operators do not automatically obey classical node-counting rules: in principle, a second even state $e_2$ with two sign changes could sit below the first odd state $o_1$.

The paper settles this unconditionally by a heat-trace sandwich at inverse temperature $t = 7/5$:

1. **If $e_2 \le o_1$, the trace is too large:** Using three even Hermite basis functions (where $|p|$ and $|x|$ share the same matrix entries up to powers of $i$) and three odd Hermite functions via Jensen's inequality forces $\mathrm{Tr}\,e^{-(7/5)H_0} > 0.312368 > 0.312$.
2. **A two-slice Trotter bound is smaller:** Splitting $e^{-t H_0}$ by the Trotter product formula and Schatten-Hölder inequalities bounds $\mathrm{Tr}\,e^{-(7/5)H_0}$ above by a closed-form Cauchy convolution integral (`0.306932`), which a $1280$-bin rational sum bounds strictly below $0.310148 < 0.311$.

The gap between $0.311$ and $0.312$ rules out $e_2 \le o_1$, proving $\lambda_2 = o_1 < e_2$.

# Why the far tail reverses both rules {#sec.tail}

Once $\lambda_2$ is known to be the first odd state, an exact symmetry reveals its tail. Multiplying any odd one-dimensional function $u(r)$ by $1/(\sqrt{2\pi}\,r)$ turns it into a radial function on $\mathbb R^3$, and sends the **lowest odd eigenfunction** $u_2$ of $|p| + |x|$ to a radial scaling of the three-dimensional ground state $g_0(r)$ of $|p| + r$. By a theorem of Kaleta and Kulczycki [KK10], the ground state of $|p| + |x|$ decays like $r^{-(d+2)}$ in dimension $d$. Thus $u_1$ ($d = 1$) decays like $r^{-3}$, while $g_0$ ($d = 3$) decays like $r^{-5}$, making $u_2(r) = \sqrt{2\pi}\,r\,g_0(r)$ decay like $r^{-4}$.

![Left: weighted sensitivity profiles $x^6 F_0(x)$ and $x^6 D_0(x)$ on $0 \le x \le 14$ at $L = 80, N = 640$, with linearly interpolated last zero crossings at $x \approx 4.11$ and $x \approx 5.23$ before remaining strictly negative across $x \ge 5.5$. Right: collocation shifts at $\delta = 0.20$ for smooth $C_c^\infty$ curvature bumps supported on $R+0.1 \le x \le R+0.9$, showing both convex shifts negative and both concave shifts positive in the sampled regime $R \ge 5.5$.](../figures/fig2_tail_reversal.png){width=92%}

<!-- audio-description
Figure 1 has two panels. The left panel shows x^6 F_0(x) (solid blue) and x^6 D_0(x) (dashed orange) against position x from 0 to 14, with zero crossings near x = 4.11 and x = 5.23 and a shaded light-blue negative tail for x >= 5.5. The right panel shows the resulting shifts in ratio and gap at delta = 0.20 for curvature bumps on [R+0.1, R+0.9] with R from 4 to 11, shaded for sampled R >= 5.5: both convex shifts remain below zero and both concave shifts remain above zero in the shaded tail region.
-->

Because $r^{-8}$ decays faster than $r^{-6}$, $|u_2(r)|^2$ drops permanently below $|u_1(r)|^2$ beyond an existential analytical threshold radius $R_0^*$ (whose value depends on the unspecified tail comparability constants in [KK10]; numerically, the plotted collocation sensitivity curves cross near $x \approx 4.11$ and $5.23$). Placing a small smooth bend beyond $R_0^*$ hits the ground state harder than the excited state: bending the potential upward (convex) raises $\lambda_1$ more than $\lambda_2$, lowering both $\lambda_2/\lambda_1$ and $\lambda_2 - \lambda_1$; bending it downward (concave) lowers $\lambda_1$ more than $\lambda_2$, raising both.

# Scope {#sec.scope}

The paper certifies $\lambda_2 = o_1 < e_2$ for $H_0 = |p| + |x|$ and proves reversal for small distant-tail perturbations beyond an existential radius $R_0^*$. Explicit numerical bounds on $R_0^*$ and general fractional exponents $\alpha \ne 1$ lie outside the scope of this work.

# How the work is checked {#sec.check}

All proofs are given in full in the accompanying research paper. In `lean/`, the Lean 4 proof library on Mathlib v4.36.0 certifies the finite $2 \times 2$ Ritz bounds, odd diagonal bounds, exact $1280$-bin sum `39629154722`, numerical separation around the `0.312` and `0.311` thresholds, and finite-interval `[R, R+1]` tail-negativity integral lift with zero `sorry` and standard axioms only (matching six external specification placeholders in `lean/Challenge.lean`), while spectral-theoretic steps remain in prose. In `code/`, a standalone zero-libm C99 certifier verifies the rational bounds and sharper decimal enclosures (`0.310147080028 < 0.311 < 0.312 < 0.312368126533`) with `FMA = 0`, byte-identical `-O0 == -O2 == UBSan` outputs, and five self-tests (`1` control and `4` sabotaged mutants), while pure-Python scripts verify all symbolic Hermite entries, high-precision convolution quadrature, collocation crossings, genuine $C_c^\infty$ bumps, and boundary scans.

# Acknowledgements {#sec.ack .unnumbered}

We are grateful to Kamil Kaleta and Tadeusz Kulczycki, whose pointwise ground-state decay theorem in *Intrinsic ultracontractivity for Schrödinger operators based on fractional Laplacians*, *Potential Analysis* 33 (2010), 313-339 [KK10], led us to the asymptotic tail comparison on which the paper is built.

# Use of AI {#sec.ai .unnumbered}

Claude (Anthropic), Gemini (Google), Grok (xAI), ChatGPT (OpenAI) and Qwen (Alibaba) were used in December 2026, under the author's direction, for drafting, figures and checks.

# Read the research paper {#sec.read .unnumbered}

*Parity Ordering and Distant-Tail Reversal of Ratio and Gap Bounds for the 1D Relativistic Cauchy Operator*, Michaël Perreault. Research paper, version 1.0, 2026-12-30 (in the same archive as this text). It contains the full statements, proofs, Lean 4 formalization, C99 and Python checks, and figures.

# References {#sec.refs .unnumbered}

- **[AB89a]** M. S. Ashbaugh, R. D. Benguria, *Optimal lower bound for the gap between the first two eigenvalues of one-dimensional Schrödinger operators with symmetric single-well potentials*, Proc. Amer. Math. Soc. **105** (1989), no. 2, 419-424, doi:10.1090/S0002-9939-1989-0942630-X.
- **[AB89b]** M. S. Ashbaugh, R. D. Benguria, *Optimal bounds for ratios of eigenvalues of one-dimensional Schrödinger operators with Dirichlet boundary conditions and positive potentials*, Comm. Math. Phys. **124** (1989), no. 3, 403-415, doi:10.1007/BF01219657.
- **[HK05]** M. Horváth, M. Kiss, *A Bound for Ratios of Eigenvalues of Schrödinger Operators on the Real Line*, Discrete Contin. Dyn. Syst. Suppl. (2005), 403-409.
- **[KK10]** K. Kaleta, T. Kulczycki, *Intrinsic ultracontractivity for Schrödinger operators based on fractional Laplacians*, Potential Anal. **33** (2010), no. 4, 313-339, doi:10.1007/s11118-010-9170-4, arXiv:0904.4386.
- **[Lav94]** R. Lavine, *The eigenvalue gap for one-dimensional convex potentials*, Proc. Amer. Math. Soc. **121** (1994), no. 3, 815-821, doi:10.2307/2160281.
