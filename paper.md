---
title: "Parity Ordering and Distant-Tail Reversal of Ratio and Gap Bounds for the 1D Relativistic Cauchy Operator"
description: "We certify unconditionally that the first excited state of the 1D relativistic Cauchy operator |p|+|x| is odd (o_1 less than e_2), and prove that smooth distant-tail perturbations simultaneously reverse both convex and concave ratio and gap comparisons via 3D radial tail decay."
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
header_title: "Parity ordering and tail reversal for |p| + |x|"
---

Michaël Perreault, ORCID 0009-0003-0017-7658, Independent researcher.

**Abstract.** Consider the one-dimensional relativistic Cauchy operator $H_0 = |p| + |x| = \sqrt{-\partial_x^2} + |x|$ on $L^2(\mathbb R)$ with ordered even eigenvalues $e_1 < e_2 \le \dots$ and odd eigenvalues $o_1 \le o_2 \le \dots$. First, we certify unconditionally that the ground state is even ($\lambda_1 = e_1$) and the first excited state is simple and odd ($\lambda_2 = o_1 < e_2$). The proof contrasts a three-mode Hermite Fourier-self-dual Rayleigh-Ritz and odd heat-trace lower bound at inverse temperature $t = 7/5$ (exceeding $0.312$ if $e_2 \le o_1$) against a two-slice Schatten-Hölder Trotter convolution upper bound (below $0.311$ via a $1280$-bin rational majorant). Second, lifting the odd sector unitarily to the three-dimensional radial ground state of $|p| + r$ and invoking Kaleta-Kulczycki ground-state asymptotics yields $|u_1(r)| \asymp r^{-3}$ versus $|u_2(r)| \asymp r^{-4}$ as $r \to \infty$, forcing both $F_0(r) = |u_2(r)|^2/\lambda_2 - |u_1(r)|^2/\lambda_1$ and $D_0(r) = |u_2(r)|^2 - |u_1(r)|^2$ to be strictly negative for all sufficiently large $r$. Consequently, smooth perturbations $\pm \delta h(|x|)$ supported beyond $R > R_0^*$ added to $|x|$ (giving $G_\pm(x) = |x| \pm \delta h(|x|)$) strictly reverse both the convex lower bound and the concave upper bound for both the eigenvalue ratio $\lambda_2/\lambda_1$ and the additive gap $\lambda_2 - \lambda_1$ with first-variation scale $O(\delta R^{-4})$.

**Keywords.** relativistic Cauchy operator, fractional Laplacian, eigenvalue ratio, spectral gap, parity ordering, Trotter product formula.

**MSC 2020.** 35P15 (primary); 47G30, 81Q10, 47A75 (secondary).

*Version 1.0.1, 2026-12-31. DOI: [10.5281/zenodo.25822978](https://doi.org/10.5281/zenodo.25822978). Research paper. The text is licensed under CC BY 4.0; the accompanying code is MIT-licensed.*

```{=latex}
\newtheorem{proposition}[theorem]{Proposition}
\theoremstyle{remark}
\newtheorem{remark}[theorem]{Remark}
```

# Introduction {#sec.intro}

## Problem and overview {#sec.question}

For local Sturm-Liouville operators $-\partial_x^2 + V(x)$, classical comparison theorems establish sharp bounds on the lowest two eigenvalues under specific domain and potential hypotheses: Ashbaugh and Benguria prove the fundamental gap lower bound for symmetric single-well potentials on bounded intervals [AB89a] and the Dirichlet eigenvalue-ratio upper bound $\lambda_2/\lambda_1 \le 4$ for nonnegative potentials on bounded intervals [AB89b], Lavine proves the fundamental gap lower bound for convex potentials on finite intervals [Lav94], and Horváth and Kiss establish the real-line ratio upper bound $\lambda_n/\lambda_m < (n/m)^2$ for nonnegative confining single-well potentials [HK05]. Passing from the local Laplacian $-\partial_x^2$ to the nonlocal relativistic Cauchy kinetic energy $|p| = \sqrt{-\partial_x^2}$ fundamentally alters eigenfunction tail decay: instead of super-exponential localization, bound states of $|p| + V(x)$ decay algebraically at rates governed by the spatial dimension and potential growth [KK10].

This paper investigates the benchmark linear-well relativistic Cauchy operator
$$H_0 = |p| + |x| = \sqrt{-\partial_x^2} + |x| \qquad \text{on } L^2(\mathbb R), \tag{1}$$
defined as the self-adjoint form sum of $|p|$ (multiplication by $|\xi|$ under the unitary angular-frequency Fourier transform $(\mathcal F_1 f)(\xi) = (2\pi)^{-1/2}\int_{\mathbb R} e^{-ix\xi}f(x)\,dx$) and multiplication by $|x|$ on the form domain
$$\mathcal Q(H_0) = H^{1/2}(\mathbb R) \cap L^2(\mathbb R, (1 + |x|)\,dx). \tag{2}$$
Because $H_0$ is Fourier self-dual ($\mathcal F_1 H_0 \mathcal F_1^{-1} = H_0$) and $|x|$ sits on the boundary between convex and concave even confining profiles, one might expect $H_0$ to act as a sharp threshold separating convex lower bounds and concave upper bounds for the ratio $\lambda_2/\lambda_1$ and gap $\lambda_2 - \lambda_1$, and local perturbations near the origin indeed respect those signs. We prove that this local picture fails globally because of the nonlocal algebraic tail: first we certify rigorously that the first excited state of $H_0$ is strictly odd, and then we prove that smooth perturbations supported sufficiently far in the tail simultaneously reverse both convex and concave comparisons for both $\lambda_2/\lambda_1$ and $\lambda_2 - \lambda_1$.

## Main results {#sec.results}

Denote by $\lambda_1 < \lambda_2 \le \lambda_3 \le \dots$ the eigenvalues of $H_0$ in nondecreasing order repeated with multiplicity, and by $e_1 < e_2 \le e_3 \le \dots$ and $o_1 \le o_2 \le \dots$ the eigenvalues of its restrictions to the even subspace $L^2_{\mathrm{even}}(\mathbb R)$ and odd subspace $L^2_{\mathrm{odd}}(\mathbb R)$.

```{=latex}
\begin{theorem}[Certified parity ordering]\label{thm:parity}
```

The spectrum of $H_0 = |p| + |x|$ on $L^2(\mathbb R)$ is purely discrete. Its ground state is simple and even ($\lambda_1 = e_1$), its first odd level $o_1$ is simple, and
$$\lambda_2 = o_1 < e_2.$$
In particular, $\lambda_2$ is simple and its eigenfunction $u_2$ is strictly odd.

```{=latex}
\end{theorem}
```

<!-- statement
id: thm.parity
label: PROVED
-->

Theorem \ref{thm:parity} cannot be deduced from Sturm nodal oscillation alone, since nonlocal Courant-type nodal counts do not rule out a second even eigenfunction $e_2$ with two sign changes lying below $o_1$. Our proof bypasses nodal arguments completely: using the Fourier eigenbasis of Hermite functions and a two-slice Schatten-Hölder Trotter trace upper bound at $t = 7/5$, any hypothetical inequality $e_2 \le o_1$ forces $\mathrm{Tr}\,e^{-(7/5)H_0} > 0.312$, whereas the Trotter convolution majorant certifies $\mathrm{Tr}\,e^{-(7/5)H_0} < 0.311$.

Let $u_1$ and $u_2$ be normalized real eigenfunctions of $\lambda_1$ and $\lambda_2$, chosen positive on $(0,\infty)$, and define the ratio and gap sensitivity densities
$$F_0(r) := \frac{|u_2(r)|^2}{\lambda_2} - \frac{|u_1(r)|^2}{\lambda_1}, \qquad D_0(r) := |u_2(r)|^2 - |u_1(r)|^2 \qquad (r > 0). \tag{3}$$
For $R > 0$, choose any nonnegative bump $\phi \in C_c^\infty((R, R+1))$ with $\int_R^{R+1}\phi(t)\,dt = 1$, and set its double primitive
$$h(r) := \int_0^r \int_0^s \phi(t)\,dt\,ds \qquad (r \ge 0). \tag{4}$$
For $\delta \in (0, 1)$, consider the perturbed even potentials $G_\pm(x) := |x| \pm \delta h(|x|)$ and, for $\eta > 0$, the globally smooth convex potential $G_{+,\eta}(x) := \sqrt{x^2 + \eta^2} - \eta + \delta h(|x|)$. Write $\lambda_j(V)$ ($j = 1, 2$) for the lowest two eigenvalues of $|p| + V(x)$.

```{=latex}
\begin{theorem}[Simultaneous distant-tail reversal]\label{thm:reversal}
```

There exists a threshold $R_0^* > 0$ such that $F_0(r) < 0$ and $D_0(r) < 0$ for all $r > R_0^*$. Consequently, for every $R > R_0^*$ and every normalized bump $\phi \in C_c^\infty((R, R+1))$, there exists $\delta_0 \in (0, 1)$ such that for all $\delta \in (0, \delta_0)$:

1. $G_+$ is even, confining, strictly increasing on $[0,\infty)$, and convex on $\mathbb R$, yet both its ratio and its additive gap fall strictly below those of $|x|$:
   $$\frac{\lambda_2(G_+)}{\lambda_1(G_+)} < \frac{\lambda_2(|x|)}{\lambda_1(|x|)} \qquad\text{and}\qquad \lambda_2(G_+) - \lambda_1(G_+) < \lambda_2(|x|) - \lambda_1(|x|).$$
   Moreover, for each fixed $\delta \in (0, \delta_0)$, both strict reversals persist for the $C^\infty(\mathbb R)$ strictly convex potential $G_{+,\eta}$ for all sufficiently small $\eta > 0$.
2. $G_-$ is even, confining, strictly increasing on $[0,\infty)$, and concave on $[0,\infty)$ (with $C^\infty$ radial profile on $(0,\infty)$), yet both its ratio and its additive gap exceed strictly those of $|x|$:
   $$\frac{\lambda_2(G_-)}{\lambda_1(G_-)} > \frac{\lambda_2(|x|)}{\lambda_1(|x|)} \qquad\text{and}\qquad \lambda_2(G_-) - \lambda_1(G_-) > \lambda_2(|x|) - \lambda_1(|x|).$$

```{=latex}
\end{theorem}
```

<!-- statement
id: thm.reversal
label: PROVED
-->

In short, convex stiffening near $|x|$ and concave softening near $|x|$ produce opposite spectral ratio and gap shifts depending on spatial support: local origin-centered heuristics do not govern either $\lambda_2/\lambda_1$ or $\lambda_2 - \lambda_1$ universally across convex or concave perturbations of the 1D relativistic Cauchy operator $|p| + V(x)$.

## Relation to prior literature {#sec.prior}

Eigenvalue ratios and spectral gaps for nonlocal stable generators $(-\Delta)^{\alpha/2}$ have been studied extensively on bounded domains (Dirichlet killed processes) and for whole-space confining potentials. Bañuelos and Kulczycki [BK04; BK06] established upper bounds on the spectral gap of the Cauchy process on convex and symmetric domains via Steklov harmonic extensions and probabilistic coupling. Kwaśnicki [Kwa12] obtained sharp two-term asymptotics for the Dirichlet eigenvalues of $(-\Delta)^{\alpha/2}$ on intervals, and Kaleta [Kal12] derived spectral gap estimates for stable processes on intervals with index $\alpha > 1$. Chen and Wang [CW15] proved intrinsic contractivity properties of Feynman-Kac semigroups for symmetric whole-space jump processes with infinite-range jumps, while Bao, Ruan, Shen, and Sheng [BRSS19] formulated and numerically investigated fractional fundamental-gap conjectures on bounded intervals and balls as well as whole-space harmonic-type potentials ([BRSS19, Section 4]). For whole-space potentials, Lőrinczi and Małecki [LM12, Theorem 3.5] analyzed the massless relativistic harmonic oscillator $|p| + x^2$, exploiting its exact Fourier-dual Airy representation.

On the local side, Ashbaugh and Benguria [AB89a; AB89b] and Lavine [Lav94] proved optimal fundamental-gap lower bounds and Dirichlet eigenvalue-ratio upper bounds for $-\partial_x^2 + V$ on bounded intervals under symmetry, convexity, or nonnegativity hypotheses, and Horváth and Kiss [HK05] proved real-line eigenvalue-ratio upper bounds $\lambda_n/\lambda_m < (n/m)^2$ for nonnegative confining single-well Schrödinger operators. Pointwise ground-state decay for whole-space fractional Schrödinger operators $(-\Delta)^{\alpha/2} + q(x)$ was established by Kaleta and Kulczycki [KK10, Theorem 5]. To our knowledge, no prior work proves the parity ordering certificate $\lambda_2 = o_1 < e_2$ for $|p| + |x|$ or exhibits the dimension-induced tail reversal of both convex and concave ratio and gap shifts in Theorem \ref{thm:reversal}.

# Spectral foundation and parity decomposition {#sec.setup}

We first record the domain, discreteness, positivity-improvement, and 3D radial lift properties of $H_0$.

```{=latex}
\begin{lemma}[Discreteness, parity splitting, and ground-state simplicity]\label{lem:discrete}
```

The quadratic form
$$q_0(\psi) = \int_{\mathbb R} |\xi|\,|\widehat\psi(\xi)|^2\,d\xi + \int_{\mathbb R} |x|\,|\psi(x)|^2\,dx, \qquad \psi \in \mathcal Q(H_0),$$
defines a positive self-adjoint operator $H_0$ on $L^2(\mathbb R)$ with compact resolvent and purely discrete spectrum $\lambda_1 < \lambda_2 \le \dots \to \infty$. The parity operator $(P\psi)(x) = \psi(-x)$ commutes with $H_0$, splitting $L^2(\mathbb R) = L^2_{\mathrm{even}}(\mathbb R) \oplus L^2_{\mathrm{odd}}(\mathbb R)$. Moreover, $e^{-t H_0}$ is positivity improving on $L^2(\mathbb R)$ for every $t > 0$, so $\lambda_1 = e_1$ is simple and its normalized eigenfunction $u_1$ may be chosen strictly positive on $\mathbb R$.

```{=latex}
\end{lemma}
```

<!-- statement
id: lem.discrete
label: PROVED
-->

*Proof of Lemma \ref{lem:discrete}.* Since $|p| \ge 0$ and $|x| \ge 0$ are nonnegative self-adjoint operators whose form domain intersection $\mathcal Q(H_0)$ contains the Schwartz space $\mathcal S(\mathbb R)$ and is therefore dense, the form sum $H_0 = |p| \dot{+} |x|$ is a well-defined positive self-adjoint operator. On any sublevel set $\{q_0(\psi) \le C, \|\psi\|_2 = 1\}$, both $\|\psi\|_{H^{1/2}(\mathbb R)}$ and $\int_{\mathbb R} |x|\,|\psi(x)|^2\,dx$ are uniformly bounded, so Rellich-Kondrachov compactness on bounded intervals plus tightness at infinity gives compact embedding $\mathcal Q(H_0) \hookrightarrow L^2(\mathbb R)$ and hence compact resolvent $(H_0 + 1)^{-1}$. Since $|\xi|$ and $|x|$ are even, $P$ commutes with $H_0$ and preserves $\mathcal Q(H_0)$, decomposing $H_0 = H_{0,\mathrm{even}} \oplus H_{0,\mathrm{odd}}$.

For positivity improvement, recall that $e^{-t|p|}$ has the strictly positive continuous Cauchy convolution kernel $p_t(x - y) = \frac{t}{\pi(t^2 + (x-y)^2)} > 0$, while $e^{-t|x|} > 0$ is multiplication by a strictly positive function. By Kato's form-sum Trotter product formula [Kat78], $(e^{-t|x|/(2n)} e^{-t|p|/n} e^{-t|x|/(2n)})^n \to e^{-t H_0}$ strongly as $n \to \infty$, so $e^{-t H_0}$ is positivity preserving. In fact, the Feynman-Kac formula for the symmetric $1$-stable Cauchy process [KK10, Section 2] shows that $e^{-t H_0}$ has a continuous, strictly positive integral kernel $u_t(x, y) > 0$ on $\mathbb R \times \mathbb R$ (and that all $L^2$-eigenfunctions of $H_0$ admit continuous representatives). In particular, $e^{-t H_0}$ is positivity improving on $L^2(\mathbb R)$. By the Krein-Rutman / Perron-Frobenius theorem for positivity-improving self-adjoint semigroups, $\lambda_1$ is simple and $u_1$ may be chosen nonnegative and nontrivial almost everywhere; the semigroup identity $u_1(x) = e^{t \lambda_1} \int_{\mathbb R} u_t(x, y) u_1(y)\,dy$ then shows that $u_1$ is continuous and strictly positive at every $x \in \mathbb R$ (and even, since $P u_1$ is also a positive normalized ground state). $\square$

Next we lift the odd sector $H_{0,\mathrm{odd}}$ to the three-dimensional radial operator $|p|_3 + |x|$.

```{=latex}
\begin{lemma}[Unitary lift to 3D radial ground state]\label{lem:unitary}
```

Define $U : L^2_{\mathrm{odd}}(\mathbb R) \to L^2_{\mathrm{rad}}(\mathbb R^3)$ by $(Uu)(x) = \frac{u(|x|)}{\sqrt{2\pi}\,|x|}$ for $x \in \mathbb R^3 \setminus \{0\}$. Then $U$ is a unitary isomorphism mapping $\mathcal Q(H_{0,\mathrm{odd}})$ onto $\mathcal Q(|p|_3 + |x|) \cap L^2_{\mathrm{rad}}(\mathbb R^3)$ and intertwining $H_{0,\mathrm{odd}}$ with the radial restriction of $H_0^{(3)} = |p|_3 + |x|$ on $L^2(\mathbb R^3)$. Consequently, $o_1$ is simple, equals the ground-state eigenvalue of $H_0^{(3)}$ on $L^2(\mathbb R^3)$, and its odd eigenfunction $u_{\mathrm{odd},1}$ satisfies $u_{\mathrm{odd},1}(r) = \sqrt{2\pi}\,r\,g_0(r) > 0$ for all $r > 0$, where $g_0 > 0$ is the normalized ground state of $H_0^{(3)}$.

```{=latex}
\end{lemma}
```

<!-- statement
id: lem.unitary
label: PROVED
-->

*Proof of Lemma \ref{lem:unitary}.* For $u \in L^2_{\mathrm{odd}}(\mathbb R)$ and $g = Uu$, switching to spherical coordinates in $\mathbb R^3$ gives
$$\|g\|_{L^2(\mathbb R^3)}^2 = 4\pi \int_0^\infty |g(r)|^2 r^2\,dr = 2 \int_0^\infty |u(r)|^2\,dr = \|u\|_{L^2(\mathbb R)}^2,$$
and similarly $\int_{\mathbb R^3} |x|\,|g(x)|^2\,dx = \int_{\mathbb R} |x|\,|u(x)|^2\,dx$. Since $U$ is surjective onto $L^2_{\mathrm{rad}}(\mathbb R^3)$, it is unitary. For smooth compactly supported $u \in C_c^\infty(\mathbb R \setminus \{0\}) \cap L^2_{\mathrm{odd}}(\mathbb R)$, integrating over the sphere $S^2$ in the 3D unitary Fourier transform $(\mathcal F_3 g)(k) = (2\pi)^{-3/2}\int_{\mathbb R^3} e^{-ik\cdot x}g(|x|)\,dx$ yields, for $\kappa = |k| > 0$,
$$(\mathcal F_3 g)(k) = \frac{4\pi}{(2\pi)^{3/2}\kappa}\int_0^\infty r \sin(\kappa r) g(r)\,dr = \frac{1}{\pi \kappa}\int_0^\infty \sin(\kappa r) u(r)\,dr.$$
On the other hand, since $u$ is odd, its 1D unitary Fourier transform is
$$(\mathcal F_1 u)(\xi) = \frac{1}{\sqrt{2\pi}}\int_{-\infty}^\infty e^{-ix\xi} u(x)\,dx = -\frac{2i}{\sqrt{2\pi}}\int_0^\infty \sin(\xi r) u(r)\,dr.$$
Comparing the two identities for $\kappa = |k| > 0$ gives the operator relation
$$(\mathcal F_3 U u)(k) = i\,(U\mathcal F_1 u)(k) = \frac{i}{\sqrt{2\pi}\,\kappa}(\mathcal F_1 u)(\kappa) \qquad (\kappa = |k| > 0)$$
on $C_c^\infty(\mathbb R \setminus \{0\}) \cap L^2_{\mathrm{odd}}(\mathbb R)$, since $\mathcal F_1 u$ is odd and $(\mathcal F_1 u)(-\kappa) = -(\mathcal F_1 u)(\kappa)$. Since $C_c^\infty(\mathbb R \setminus \{0\}) \cap L^2_{\mathrm{odd}}(\mathbb R)$ is dense in $L^2_{\mathrm{odd}}(\mathbb R)$ and both $\mathcal F_3 U$ and $i U \mathcal F_1$ are unitary from $L^2_{\mathrm{odd}}(\mathbb R)$ onto $L^2_{\mathrm{rad}}(\mathbb R^3)$, the identity $\mathcal F_3 U = i U \mathcal F_1$ extends to all $u \in L^2_{\mathrm{odd}}(\mathbb R)$. Passing to spherical coordinates in momentum space therefore yields, for every $u \in L^2_{\mathrm{odd}}(\mathbb R)$ and $g = Uu \in L^2_{\mathrm{rad}}(\mathbb R^3)$,
$$\int_{\mathbb R^3} |k|\,|(\mathcal F_3 g)(k)|^2\,dk = 4\pi \int_0^\infty \kappa^3 |(\mathcal F_3 g)(\kappa)|^2\,d\kappa = 2\int_0^\infty \xi\,|(\mathcal F_1 u)(\xi)|^2\,d\xi = \int_{\mathbb R} |\xi|\,|(\mathcal F_1 u)(\xi)|^2\,d\xi,$$
with one side finite if and only if the other is. Thus $U$ maps $\mathcal Q(H_{0,\mathrm{odd}})$ unitarily onto $\mathcal Q(H_0^{(3)}) \cap L^2_{\mathrm{rad}}(\mathbb R^3)$ and preserves the quadratic form identically. Dimension-lifting identities of this form (via Bochner's relation between 1D antisymmetric and 3D radial Fourier transforms) also appear in [DKTV24; ZG16].

Just as in Lemma \ref{lem:discrete}, the 3D semigroup $e^{-t H_0^{(3)}}$ has strictly positive continuous Cauchy kernel $\frac{t}{\pi^2(t^2+|x-y|^2)^2}$ in the kinetic factor and continuous strictly positive integral kernel by [KK10, Section 2], so $e^{-t H_0^{(3)}}$ is positivity improving on $L^2(\mathbb R^3)$. Thus the 3D ground state $g_0$ is simple and strictly positive everywhere. Rotational invariance of $H_0^{(3)}$ implies that $g_0 \circ R$ is also a positive normalized ground state for every $R \in O(3)$, so $g_0$ is radial. Hence $g_0 \in L^2_{\mathrm{rad}}(\mathbb R^3)$ achieves the infimum of $H_0^{(3)}$ on both $L^2(\mathbb R^3)$ and $L^2_{\mathrm{rad}}(\mathbb R^3)$, proving simplicity of $o_1$ and $u_{\mathrm{odd},1}(r) = \sqrt{2\pi}\,r\,g_0(r) > 0$ on $(0,\infty)$. $\square$

# Certified parity ordering {#sec.parity}

We now prove Theorem \ref{thm:parity} by combining a three-mode Hermite Fourier-self-dual trial space with a two-slice Schatten-Hölder Trotter trace upper bound at $t = 7/5$.

## Hermite Fourier-self-dual matrix elements and Ritz bounds {#sec.ritz}

Let $h_n(x) = (2^n n! \sqrt{\pi})^{-1/2} H_n(x) e^{-x^2/2}$ ($n \ge 0$) denote the $L^2(\mathbb R)$-normalized Hermite functions, where $H_n(x) = (-1)^n e^{x^2}\frac{d^n}{dx^n}e^{-x^2}$ are the physicists' Hermite polynomials. Each $h_n$ belongs to $\mathcal S(\mathbb R) \subset \mathcal Q(H_0)$ and is a Fourier eigenfunction: $\mathcal F_1 h_n = (-i)^n h_n$.

```{=latex}
\begin{lemma}[Hermite Fourier-self-dual matrix]\label{lem:hermite}
```

For every $n, m \ge 0$ with $n \equiv m \pmod 2$,
$$\langle h_n, H_0 h_m \rangle = \bigl(1 + i^{n-m}\bigr)\langle h_n, |x| h_m \rangle = \begin{cases} 2\langle h_n, |x| h_m\rangle, & n - m \equiv 0 \pmod 4,\\ 0, & n - m \equiv 2 \pmod 4. \end{cases}$$
In particular, on the even subspace $\mathrm{span}(h_0, h_2, h_4)$ and on the odd vectors $(h_1, h_3, h_5)$,
$$\sqrt{\pi}\, H_{\mathrm{even}}^{(3)} = \begin{pmatrix} 2 & 0 & -1/\sqrt{6} \\ 0 & 5 & 0 \\ -1/\sqrt{6} & 0 & 27/4 \end{pmatrix}, \qquad \sqrt{\pi}\,\langle h_k, H_0 h_k \rangle = \begin{cases} 4, & k = 1, \\ 6, & k = 3, \\ 15/2, & k = 5. \end{cases}$$

```{=latex}
\end{lemma}
```

<!-- statement
id: lem.hermite
label: PROVED
-->

*Proof of Lemma \ref{lem:hermite}.* By unitary Fourier conjugation of $|p| = \mathcal F_1^{-1} |x| \mathcal F_1$,
$$\langle h_n, |p| h_m \rangle = \langle \mathcal F_1 h_n, |x|\,\mathcal F_1 h_m \rangle = \overline{(-i)^n}(-i)^m \langle h_n, |x| h_m \rangle = i^{n-m}\langle h_n, |x| h_m \rangle.$$
Adding $\langle h_n, |x| h_m \rangle$ yields the first claim; for $n - m \equiv 2 \pmod 4$, $i^{n-m} = -1$ cancels the $|x|$ and $|p|$ contributions identically. When $n \equiv m \pmod 2$, $x H_n(x) H_m(x)$ is an odd polynomial, and $\int_0^\infty x^{2j+1} e^{-x^2}\,dx = j!/2$, so
$$\sqrt{\pi}\, 2\langle h_n, |x| h_m \rangle = \frac{4}{\sqrt{2^{n+m} n!\, m!}} \int_0^\infty x H_n(x) H_m(x) e^{-x^2}\,dx.$$
Direct substitution of $H_0 = 1$, $H_1 = 2x$, $H_2 = 4x^2 - 2$, $H_3 = 8x^3 - 12x$, $H_4 = 16x^4 - 48x^2 + 12$, and $H_5 = 32x^5 - 160x^3 + 120x$ yields the seven entries:

- $(0,0)$: $4 \int_0^\infty x e^{-x^2}\,dx = 2$;
- $(0,4)$: $\frac{4}{\sqrt{384}}\int_0^\infty (16x^5 - 48x^3 + 12x)e^{-x^2}\,dx = \frac{4}{8\sqrt{6}}(16 - 24 + 6) = -\frac{1}{\sqrt{6}}$;
- $(2,2)$: $\frac{4}{8}\int_0^\infty (16x^5 - 16x^3 + 4x)e^{-x^2}\,dx = \frac{1}{2}(16 - 8 + 2) = 5$;
- $(4,4)$: $\frac{4}{384}\int_0^\infty (256x^9 - 1536x^7 + 2688x^5 - 1152x^3 + 144x)e^{-x^2}\,dx = \frac{648}{96} = \frac{27}{4}$;
- $(1,1)$: $2 \int_0^\infty 4x^3 e^{-x^2}\,dx = 4$;
- $(3,3)$: $\frac{1}{12}\int_0^\infty (64x^7 - 192x^5 + 144x^3)e^{-x^2}\,dx = \frac{72}{12} = 6$;
- $(5,5)$: $\frac{1}{960}\int_0^\infty (1024x^{11} - 10240x^9 + 33280x^7 - 38400x^5 + 14400x^3)e^{-x^2}\,dx = \frac{7200}{960} = \frac{15}{2}$. $\square$

Having evaluated the Hermite matrix elements on both parity subspaces, we now apply min-max and Jensen bounds to constrain the heat trace.

```{=latex}
\begin{lemma}[Ritz bounds and contradiction trace lower bound]\label{lem:ritz}
```

The even and odd eigenvalues satisfy $e_1 < 1.110$, $e_3 < 3.830$, and $o_1 < 2.257$. Consequently, if $e_2 \le o_1$, then at $t = 7/5$, writing $(b_1,\dots,b_6) = (1.110,\, 2.257,\, 3.830,\, 2.257,\, 3.386,\, 4.232)$,
$$\mathrm{Tr}\,e^{-t H_0} > \sum_{j=1}^6 e^{-t b_j} > 0.312368 > 0.312.$$

```{=latex}
\end{lemma}
```

<!-- statement
id: lem.ritz
label: PROVED
-->

*Proof of Lemma \ref{lem:ritz}.* By the Rayleigh-Ritz min-max theorem on $\mathrm{span}(h_0, h_2, h_4) \subset \mathcal Q(H_{0,\mathrm{even}})$, $e_1 \le \mu_1$ and $e_3 \le \mu_3$, where $\mu_1 < \mu_2 = 5/\sqrt{\pi} < \mu_3$ are the three eigenvalues of $H_{\mathrm{even}}^{(3)}$. The $2 \times 2$ block $\begin{pmatrix} 2 & -1/\sqrt{6} \\ -1/\sqrt{6} & 27/4 \end{pmatrix}$ has characteristic polynomial $P(x) = x^2 - \frac{35}{4}x + \frac{40}{3}$ with roots $\frac{35 \pm \sqrt{3345}/3}{8}$, giving
$$\mu_1 = \frac{35 - \sqrt{3345}/3}{8\sqrt{\pi}} \approx 1.108727 < 1.110, \qquad \mu_3 = \frac{35 + \sqrt{3345}/3}{8\sqrt{\pi}} \approx 3.827932 < 3.830.$$
(An explicit witness $(12/\sqrt{145}, 1/\sqrt{145})$ in the quadratic form and completing the square above $35/8$ verify $e_1 < 1.110$ and $e_3 < 3.830$ algebraically in `lean/`.)

On the odd subspace, $o_1 \le \langle h_1, H_0 h_1 \rangle = 4/\sqrt{\pi} < 2.257$, $\langle h_3, H_0 h_3 \rangle = 6/\sqrt{\pi} < 3.386$, and $\langle h_5, H_0 h_5 \rangle = 15/(2\sqrt{\pi}) < 4.232$.

For any orthonormal vectors $\{h_1, h_3, h_5\} \subset L^2_{\mathrm{odd}}(\mathbb R)$, Jensen's inequality applied to the convex function $\lambda \mapsto e^{-t\lambda}$ against the spectral measure of $H_{0,\mathrm{odd}}$ yields
$$\mathrm{Tr}\,e^{-t H_{0,\mathrm{odd}}} \ge \sum_{k \in \{1,3,5\}} \langle h_k, e^{-t H_0} h_k \rangle \ge \sum_{k \in \{1,3,5\}} e^{-t\langle h_k, H_0 h_k \rangle} > e^{-t\cdot 2.257} + e^{-t\cdot 3.386} + e^{-t\cdot 4.232}.$$
If $e_2 \le o_1$, then $e_2 < 2.257$, so summing the first three even terms $e^{-t e_1} + e^{-t e_2} + e^{-t e_3}$ together with the odd trace bound gives
$$\mathrm{Tr}\,e^{-t H_0} = \sum_{j=1}^\infty e^{-t e_j} + \mathrm{Tr}\,e^{-t H_{0,\mathrm{odd}}} > \sum_{j=1}^6 e^{-t b_j}.$$
At $t = 7/5$, truncating the alternating Taylor series $e^{-x} > \sum_{k=0}^{27} (-x)^k/k!$ ($x > 0$) yields exact degree-$27$ rational lower bounds whose individual millionth floors are $(211400, 42434, 4691, 42434, 8735, 2672)\times 10^{-6}$ (summing to $0.312366 > 0.312$), while the unrounded degree-$27$ rational Taylor sum equals $0.3123681265\dots > 0.312$. $\square$

## Two-slice Schatten-Hölder Trotter trace upper bound {#sec.trotter}

```{=latex}
\begin{lemma}[Trotter convolution upper bound]\label{lem:trotter}
```

At $t = 7/5$ and $a = t/2 = 7/10$,
$$\mathrm{Tr}\,e^{-t H_0} \le 2 \int_0^\infty e^{-ar}\left(r + \frac{1}{a}\right)\left(\frac{a}{\pi(a^2 + r^2)}\right)^2 dr < 0.311.$$
Specifically, the $1280$-bin left-endpoint rational majorant satisfies
$$\mathrm{Tr}\,e^{-(7/5)H_0} \le \frac{39629154722}{128\cdot 10^9} + 2\left(\frac{7/10}{3.14}\right)^2\left(\frac{1}{200} + \frac{1}{3000(7/10)}\right) < 0.310148 < 0.311.$$

```{=latex}
\end{lemma}
```

<!-- statement
id: lem.trotter
label: PROVED
-->

*Proof of Lemma \ref{lem:trotter}.* For each integer $m \ge 1$, set $A_m = e^{-t|x|/(2m)}$ and $B_m = e^{-t|p|/(2m)}$. The operator $T_m := A_m B_m$ has integral kernel $K_m(x,y) = e^{-t|x|/(2m)}\frac{t/(2m)}{\pi((t/(2m))^2 + (x-y)^2)} \in L^2(\mathbb R^2)$, so $T_m$ belongs to the Hilbert-Schmidt class $\mathcal S_2$. Set $S_{2m} := A_{2m} B_{2m}^2 A_{2m} = A_{2m} B_m A_{2m} \ge 0$. Since $B_m A_{2m} \in \mathcal S_2$ and $A_{2m} \in \mathcal B(L^2)$, cyclicity of the trace gives $\mathrm{Tr}(S_{2m}^{2m}) = \mathrm{Tr}((B_m A_m)^{2m}) = \mathrm{Tr}(T_m^{2m})$.

For $m = 2^k$ ($k \ge 1$), Weyl's inequality [Sim05, Theorems 1.15 and 3.7] for the compact operator $T_{2^k} \in \mathcal S_2$ yields
$$\mathrm{Tr}\bigl(T_{2^k}^{2^{k+1}}\bigr) \le \bigl\|T_{2^k}\bigr\|_{2^{k+1}}^{2^{k+1}} = \mathrm{Tr}\bigl((B_{2^k} A_{2^k}^2 B_{2^k})^{2^k}\bigr) = \mathrm{Tr}\bigl((A_{2^k}^2 B_{2^k}^2)^{2^k}\bigr) = \mathrm{Tr}\bigl(T_{2^{k-1}}^{2^k}\bigr),$$
where the next-to-last equality uses trace cyclicity for $B_{2^k} \in \mathcal B(L^2)$ and $(A_{2^k}^2 B_{2^k}^2)^{2^k-1} A_{2^k}^2 B_{2^k} \in \mathcal S_1$ (valid since $2^k \ge 2$ puts at least two $\mathcal S_2$ factors in the product). By induction on $k$, $\mathrm{Tr}(S_{2^{k+1}}^{2^{k+1}}) \le \mathrm{Tr}(T_1^2)$ for all $k \ge 0$. By Kato's form-sum Trotter product theorem [Kat78], $S_{2^{k+1}}^{2^{k+1}} \to e^{-t H_0}$ strongly as $k \to \infty$. Since $S_{2^{k+1}}^{2^{k+1}} \ge 0$, applying Fatou's lemma to the trace along any orthonormal basis $\{e_j\}$ gives
$$\mathrm{Tr}\,e^{-t H_0} = \sum_{j=1}^\infty \lim_{k\to\infty} \langle e_j, S_{2^{k+1}}^{2^{k+1}} e_j \rangle \le \liminf_{k\to\infty} \mathrm{Tr}\bigl(S_{2^{k+1}}^{2^{k+1}}\bigr) \le \mathrm{Tr}(T_1^2).$$
Because $T_1 = A_1 B_1 \in \mathcal S_2$ with $a = t/2$, evaluating $\mathrm{Tr}(T_1^2) = \int_{\mathbb R^2} K_1(x,y) K_1(y,x)\,dx\,dy$ and computing the inner weight integral for $r = |x - y| \ge 0$,
$$\int_{\mathbb R} e^{-a|x|} e^{-a|x-r|}\,dx = \frac{1}{2a}e^{-ar} + r e^{-ar} + \frac{1}{2a}e^{-ar} = e^{-ar}\left(r + \frac{1}{a}\right),$$
produces the stated integral upper bound $2\int_0^\infty f_a(r)\,dr$, where $f_a(r) := e^{-ar}(r + 1/a)\bigl(\frac{a}{\pi(a^2 + r^2)}\bigr)^2$.

Since $\frac{d}{dr}[e^{-ar}(r + 1/a)] = -ar e^{-ar} \le 0$ and $(a^2 + r^2)^{-2}$ is strictly decreasing on $[0,\infty)$, $f_a(r)$ is strictly decreasing on $[0,\infty)$. Partitioning $[0, 10]$ into $1280$ bins $[r_j, r_{j+1}]$ of width $1/128$ ($r_j = j/128$) and replacing $\pi$ by $3.14 < \pi$ and $e^{ar_j}$ by $\sum_{k=0}^5 (ar_j)^k/k! \le e^{ar_j}$ (with equality at $j = 0$) in the doubled integrand $2f_a$, define
$$\widehat f_j := \frac{2(a/3.14)^2(r_j + 1/a)}{(a^2 + r_j^2)^2 \sum_{k=0}^5 (a r_j)^k/k!}.$$
Then $2 f_{7/10}(r) \le \widehat f_j \le (1 + \lfloor 10^9 \widehat f_j \rfloor)/10^9$ holds on every bin $[r_j, r_{j+1}]$. Exact integer summation yields $\sum_{j=0}^{1279}(1 + \lfloor 10^9 \widehat f_j \rfloor) = 39629154722$. On $[10,\infty)$, dropping $e^{-ar} \le 1$ gives
$$2\int_{10}^\infty f_{7/10}(r)\,dr \le 2\left(\frac{7/10}{3.14}\right)^2 \int_{10}^\infty \left(\frac{1}{r^3} + \frac{1}{a r^4}\right)dr = 2\left(\frac{7/10}{3.14}\right)^2\left(\frac{1}{200} + \frac{1}{3000(7/10)}\right).$$
Adding the two rational contributions gives $0.310147080027\dots \le 0.310147080028 < 0.311$. $\square$

*Proof of Theorem \ref{thm:parity}.* Discreteness, simplicity of $\lambda_1 = e_1$, and simplicity of $o_1$ follow from Lemmas \ref{lem:discrete} and \ref{lem:unitary}. If $e_2 \le o_1$, Lemmas \ref{lem:ritz} and \ref{lem:trotter} give the contradiction $0.312 < \mathrm{Tr}\,e^{-(7/5)H_0} < 0.311$. Hence $o_1 < e_2$, so $\lambda_2 = o_1$ is simple with odd eigenfunction $u_2 = u_{\mathrm{odd},1}$. $\square$

Figure \ref{fig:parity} displays the contradiction trace window across $t \in [1.00, 1.82]$ peaking near $t = 7/5$, together with the doubled Trotter integrand $2f_{7/10}(r)$ and its degree-$5$ rational majorant on $[0, 10]$.

![Left: contradiction separation $10^3(\mathrm{Tr}_{\mathrm{lo}}(t) - \mathrm{Tr}_{\mathrm{hi}}(t))$ assuming $e_2 \le o_1$, peaking near $t = 7/5$ with numerical quadrature gap $+5.44\times 10^{-3}$ and certified rational gap $+2.22\times 10^{-3}$. Right: doubled Trotter convolution integrand $2f_{7/10}(r)$ (solid) and degree-$5$ rational majorant with $\pi \mapsto 3.14$ (dashed) on a logarithmic vertical scale across $[0, 10]$.\label{fig:parity}](figures/fig1_parity_certificate.png){width=96%}

<!-- audio-description
Figure 1 has two side-by-side panels. Panel (a) plots 10^3 times (Tr_lo(t) - Tr_hi(t)) against inverse temperature t from 1.00 to 1.82, with a dotted horizontal zero line and a vertical dashed line at t = 1.4. The solid blue curve rises above zero on roughly [1.13, 1.74] (shaded light blue) and peaks near t = 1.35. At t = 1.4, a blue dot marks the numerical quadrature separation +5.44e-3 and an orange dot marks the certified rational gap +2.22e-3. Panel (b) plots the doubled Trotter integrand 2 f_{7/10}(r) (solid blue) and the degree-5 rational majorant with pi replaced by 3.14 (dashed orange, with light orange fill between them) on a logarithmic vertical axis from 2e-6 to 1.2 against radial offset r from 0 to 10.
-->

Taken together, Lemmas \ref{lem:discrete} through \ref{lem:trotter} close the parity gap unconditionally, preparing the three-dimensional asymptotic tail comparison below.

# Distant-tail decay and simultaneous reversal {#sec.reversal}

We now combine the 3D lift of Lemma \ref{lem:unitary} with Kaleta-Kulczycki tail estimates to establish Theorem \ref{thm:reversal}.

```{=latex}
\begin{lemma}[Asymptotic tail dominance]\label{lem:tail}
```

There exist constants $c_1, C_2 > 0$ and $R_0 > 0$ such that for all $r > R_0$,
$$u_1(r) \ge c_1 r^{-3}, \qquad |u_2(r)| \le C_2 r^{-4}.$$
In particular, with $R_0^* := \max(R_0, C_2 / c_1)$, both $F_0(r) < 0$ and $D_0(r) < 0$ hold for all $r > R_0^*$.

```{=latex}
\end{lemma}
```

<!-- statement
id: lem.tail
label: PROVED
-->

*Proof of Lemma \ref{lem:tail}.* Consider $q(x) = |x|$ on $\mathbb R^d$ for $d \in \{1, 3\}$ and stable index $\alpha = 1$. Since $q \in L^\infty_{\mathrm{loc}}(\mathbb R^d)$, $q \ge 0$, $q(x) \to \infty$ as $|x| \to \infty$, and for every $|x| \ge 2$ and $y \in B(x, 1)$ we have $\frac{1}{2}|x| \le |y| \le \frac{3}{2}|x|$, the local comparability constant in [KK10, Theorem 5] is uniformly bounded at infinity (shifting $q$ by $+1$ only translates eigenvalues without changing eigenfunctions). Applying [KK10, Theorem 5] to the ground state $u_1$ in $d = 1$ yields $u_1(r) \asymp r^{-(1+1)} q(r)^{-1} = r^{-3}$ as $r \to \infty$. Applying [KK10, Theorem 5] to the 3D ground state $g_0$ of $H_0^{(3)}$ in $d = 3$ yields $g_0(r) \asymp r^{-(3+1)} q(r)^{-1} = r^{-5}$ as $r \to \infty$. By Theorem \ref{thm:parity} and Lemma \ref{lem:unitary}, $u_2(r) = u_{\mathrm{odd},1}(r) = \sqrt{2\pi}\,r\,g_0(r)$, so $u_2(r) \asymp r^{-4}$ as $r \to \infty$.

Consequently, there exist $0 < c_1 \le C_1$ and $C_2, R_0 > 0$ with $c_1 r^{-3} \le u_1(r) \le C_1 r^{-3}$ and $|u_2(r)| \le C_2 r^{-4}$ for all $r > R_0$. Since $0 < \lambda_1 < \lambda_2$ and $r > C_2/c_1 \implies C_2^2 r^{-8} < c_1^2 r^{-6}$, for all $r > R_0^*$ we obtain
$$D_0(r) = |u_2(r)|^2 - |u_1(r)|^2 \le \frac{C_2^2}{r^8} - \frac{c_1^2}{r^6} < 0, \qquad F_0(r) = \frac{|u_2(r)|^2}{\lambda_2} - \frac{|u_1(r)|^2}{\lambda_1} \le \frac{1}{\lambda_1} D_0(r) < 0,$$
and for $r > \max(R_0, \sqrt{2}\, C_2/c_1)$, $-D_0(r)$ is bounded between $\frac{1}{2} c_1^2 r^{-6}$ and $C_1^2 r^{-6}$ (with a matching two-sided $r^{-6}$ bound for $-\lambda_1 F_0(r)$). $\square$

```{=latex}
\begin{lemma}[Form-domain invariance and Hellmann-Feynman derivative]\label{lem:pert}
```

Let $R > R_0^*$ and let $h$ be the double primitive (4) of a normalized bump $\phi \in C_c^\infty((R, R+1))$. Then $0 \le h(r) \le (r - R)_+ \le r$ for all $r \ge 0$, with $h(r) = 0$ on $[0, R]$, $h'(r) \in [0, 1]$ nondecreasing, and $h''(r) = \phi(r) \ge 0$. For $\delta \in (-1/2, 1/2)$, the potential $V_\delta(x) = |x| + \delta h(|x|)$ defines a self-adjoint operator $H_\delta = |p| \dot{+} V_\delta$ with constant form domain $\mathcal Q(H_0)$, and its lowest two eigenvalues $\lambda_1(\delta) < \lambda_2(\delta)$ are simple and real-analytic near $\delta = 0$ with
$$\left.\frac{d}{d\delta}\log\frac{\lambda_2(\delta)}{\lambda_1(\delta)}\right|_{\delta=0} = 2 \int_R^\infty h(r) F_0(r)\,dr < 0, \qquad \left.\frac{d}{d\delta}\bigl(\lambda_2(\delta) - \lambda_1(\delta)\bigr)\right|_{\delta=0} = 2 \int_R^\infty h(r) D_0(r)\,dr < 0.$$

```{=latex}
\end{lemma}
```

<!-- statement
id: lem.pert
label: PROVED
-->

*Proof of Lemma \ref{lem:pert}.* Integrating $\phi \ge 0$ once gives $h'(r) = \int_0^r \phi(t)\,dt \in [0, 1]$ vanishing on $[0, R]$ and equal to $1$ on $[R+1, \infty)$; integrating again gives $0 \le h(r) \le (r - R)_+ \le r$ everywhere and
$$h(r) = r - \int_R^{R+1} t\,\phi(t)\,dt \ge r - (R+1) + \int_R^{R+1}(R+1-t)\phi(t)\,dt > 0 \qquad \text{for all } r \ge R+1,$$
since $\phi \in C_c^\infty((R, R+1))$ is nonnegative with $\int_R^{R+1}\phi = 1$. In particular, $(r - R - 1)_+ \le h(r) \le (r - R)_+$ for all $r \ge 0$. For complex $\delta$ with $|\delta| < 1/2$, every $\psi \in \mathcal Q(H_0)$ satisfies $|\delta \langle \psi, h(|x|)\psi\rangle| \le |\delta| \langle \psi, |x|\psi\rangle \le |\delta|\,q_0(\psi)$, so the family of quadratic forms $q_\delta(\psi) = q_0(\psi) + \delta\langle\psi, h(|x|)\psi\rangle$ is a holomorphic family of forms of type (a) whose associated m-sectorial operators $H_\delta$ form a holomorphic family of operators of type (B) in the sense of Kato [Kat95, Chapter VII, Section 4], with constant form domain $\mathcal Q(H_0)$ and compact resolvent for real $\delta \in (-1/2, 1/2)$. Because $\lambda_1(0) < \lambda_2(0)$ are simple isolated eigenvalues separated from the rest of the discrete spectrum ($\lambda_2(0) < \lambda_3(0)$ by Lemma \ref{lem:discrete} and Theorem \ref{thm:parity}), $\lambda_1(\delta)$ and $\lambda_2(\delta)$ remain simple and real-analytic for $|\delta|$ small, with $\lambda_j'(0) = \langle u_j, h(|x|) u_j \rangle = 2\int_0^\infty h(r)|u_j(r)|^2\,dr$ ($j = 1, 2$). By evenness of $h(|x|)|u_j(x)|^2$, dividing by $\lambda_j(0)$ and subtracting gives the logarithmic ratio derivative $2\int_R^\infty h(r)F_0(r)\,dr$, while subtracting directly gives the gap derivative $2\int_R^\infty h(r)D_0(r)\,dr$. Since $h(r) \ge 0$ on $(R, \infty)$, $h(r) > 0$ on $[R+1, \infty)$, and $F_0(r), D_0(r) < 0$ on $(R, \infty)$ by Lemma \ref{lem:tail}, both integrals converge (since $h(r) = O(r)$ and $|u_j(r)|^2 = O(r^{-6})$) and are strictly negative. $\square$

*Proof of Theorem \ref{thm:reversal}.* Taking $\delta \in (0, \delta_0)$ with $\delta_0 \in (0, 1/2]$ sufficiently small:
1. For $G_+(x) = |x| + \delta h(|x|)$ ($\delta > 0$), $G_+'(r) = 1 + \delta h'(r) \ge 1$ is nondecreasing on $(0,\infty)$ with $G_+'(0^+) = 1$, so $G_+$ is even, confining, strictly increasing on $[0,\infty)$, and convex on $\mathbb R$. By Lemma \ref{lem:pert}, the strictly negative derivatives at $\delta = 0$ force $\lambda_2(G_+)/\lambda_1(G_+) < \lambda_2(|x|)/\lambda_1(|x|)$ and $\lambda_2(G_+) - \lambda_1(G_+) < \lambda_2(|x|) - \lambda_1(|x|)$ for all $\delta \in (0, \delta_0)$. Fixing $\delta \in (0, \delta_0)$, let $G_{+,\eta}(x) = \sqrt{x^2 + \eta^2} - \eta + \delta h(|x|)$ ($\eta > 0$). Because $G_{+,\eta}$ is $C^\infty(\mathbb R)$ with $G_{+,\eta}''(x) = \eta^2(x^2+\eta^2)^{-3/2} + \delta\phi(|x|) > 0$ everywhere and $0 \ge G_{+,\eta}(x) - G_+(x) \ge -\eta$ uniformly on $\mathbb R$, min-max comparison yields $|\lambda_j(G_{+,\eta}) - \lambda_j(G_+)| \le \eta$ ($j = 1, 2$). Thus both strict inequalities survive for all sufficiently small $\eta > 0$.
2. For $G_-(x) = |x| - \delta h(|x|)$ ($\delta > 0$), $G_-'(r) = 1 - \delta h'(r) \ge 1 - \delta > 0$ is nonincreasing on $(0,\infty)$ with $G_-''(r) = -\delta \phi(r) \le 0$, so $G_-$ is even, confining ($G_-(x) \ge (1-\delta)|x|$), strictly increasing on $[0,\infty)$, and concave on $[0,\infty)$. Evaluating Lemma \ref{lem:pert} at $-\delta$ reverses both signs, giving $\lambda_2(G_-)/\lambda_1(G_-) > \lambda_2(|x|)/\lambda_1(|x|)$ and $\lambda_2(G_-) - \lambda_1(G_-) > \lambda_2(|x|) - \lambda_1(|x|)$ for all $\delta \in (0, \delta_0)$. $\square$

This establishes both opposite-sign reversal directions in Theorem \ref{thm:reversal}.

\begin{remark}[First-variation scaling in $R$ and smoothing scale]\label{rem:scaling}
Since $(r - R - 1)_+ \le h(r) \le (r - R)_+$ and $-F_0(r), -D_0(r) \asymp r^{-6}$ as $r \to \infty$ (from the two-sided Kaleta-Kulczycki comparability bounds in Lemma \ref{lem:tail}), the first-order Hellmann-Feynman derivatives in Lemma \ref{lem:pert} satisfy
$$\int_R^\infty (r - R - 1)_+ r^{-6}\,dr = \frac{1}{20}(R+1)^{-4} \qquad\text{and}\qquad \int_R^\infty (r - R)_+ r^{-6}\,dr = \frac{1}{20} R^{-4},$$
showing that the first-variation magnitude scales as $R^{-4}$ for large $R$. Thus for each fixed $R > R_0^*$, the shifts scale as $O(\delta R^{-4})$ as $\delta \to 0^+$; no uniform two-parameter finite-$\delta$ remainder estimate as $R \to \infty$ is claimed here. In part (1) of Theorem \ref{thm:reversal}, $\eta$ must be chosen small relative to the tail shift (at scale $\delta R^{-4}$) so that the $O(\eta)$ origin smoothing does not mask the distant-tail reversal.
\end{remark}

Figure \ref{fig:reversal} illustrates the numerical sign crossings of $F_0$ and $D_0$ on $(0, \infty)$, their negative $r^{-6}$ asymptotic tail, and the resulting simultaneous reversals of both $\lambda_2/\lambda_1$ and $\lambda_2 - \lambda_1$ under perturbations $\pm\delta h(|x|)$ generated by a genuine smooth $C_c^\infty((R, R+1))$ curvature bump supported on $[R+0.1, R+0.9]$ on Fourier collocation ($L = 80$, verified at $R \in \{6, 9, 12\}$ on both $N = 640$ and $N = 960$).

![Left: weighted sensitivity profiles $x^6 F_0(x)$ (solid) and $x^6 D_0(x)$ (dashed) on $[0, 14]$ at $L = 80, N = 640$, with linearly interpolated last zero crossings on the plotted weighted curves at $x \approx 4.11$ ($4.10$ at $N = 960$) and $x \approx 5.23$ ($5.23$ at $N = 960$) before remaining strictly negative across the shaded region $x \ge 5.5$. Right: collocation shifts $\Delta(\lambda_2/\lambda_1)\times 10^5$ and $\Delta(\lambda_2-\lambda_1)\times 10^5$ at $\delta = 0.20$ for genuine smooth $C_c^\infty((R, R+1))$ curvature bumps supported on $[R+0.1, R+0.9]$ across $R \in [4, 11]$, confirming both convex curves lie strictly below zero and both concave curves lie strictly above zero in the shaded sampled tail regime $R \ge 5.5$.\label{fig:reversal}](figures/fig2_tail_reversal.png){width=96%}

<!-- audio-description
Figure 2 has two side-by-side panels. Panel (a) plots x^6 F_0(x) (solid blue) and x^6 D_0(x) (dashed orange) for x from 0 to 14 against a dotted zero line, with the region x >= 5.5 shaded light blue. Both curves peak positively around x = 2.4, cross zero at interpolated positions x approx 4.11 (blue dot) and x approx 5.23 (orange dot), and stay near -0.5 for x >= 8. Panel (b) plots spectral shifts times 10^5 at delta = 0.20 against bump parameter R from 4 to 11 (curvature support [R+0.1, R+0.9]), with the sampled tail regime R >= 5.5 shaded light blue. Both convex ratio (blue circles) and convex gap (green triangles) curves stay strictly below zero, while both concave ratio (orange squares) and concave gap (purple inverted triangles) curves stay strictly above zero, decaying as R^{-4}.
-->

The collocation results illustrated in Figure \ref{fig:reversal} conform with the asymptotic dominance of Lemma \ref{lem:tail} and the first-variation signs of Lemma \ref{lem:pert}.

# Formal verification and numerical checks {#sec.checks}

## Lean 4 formalization and Challenge audit {#sec.lean}

The directory `lean/` contains a Lean 4 formalization on Mathlib `v4.36.0` (`leanprover/lean4:v4.36.0`). The proof library (`lean/CauchyTailReversal/`) builds cleanly with `lake build`, passes `#print axioms` in `lean/AxiomsCheck.lean`, and replays through `leanchecker` with zero `sorry` and only the standard axioms `[propext, Classical.choice, Quot.sound]`. A compact statement-only audit file `lean/Challenge.lean` intentionally uses six `sorry` placeholders for external specification audit and matches all six corresponding proofs via `lean-challenge-check`:

- `ritz_2x2_sandwich` and `odd_diagonal_bounds` (`lean/CauchyTailReversal/RitzSandwich.lean`): prove the finite-dimensional $2 \times 2$ quadratic-form inequalities for the explicit witness $(12/\sqrt{145}, 1/\sqrt{145})$ and the complete-the-square upper bound over all unit vectors in $\mathbb R^2$, together with the three odd diagonal bounds $(4, 6, 15/2)/\sqrt{\pi}$; infinite-dimensional Rayleigh-Ritz min-max comparison remains in prose.
- **`trotterSum_range_exact` and `trace_certificate_gap`** (`lean/CauchyTailReversal/TraceCertificate.lean`): verify in the Lean kernel that the $1280$-bin integer sum equals `39629154722`, establish rational bin-endpoint majorization (`trotterBinVal_majorizes`), prove $P_{27}(x) < e^{-x}$ for all $x > 0$ via the derivative sign of $e^x P_{27}(x)$, and verify the numerical separation between the finite exponential sum and rational bin bound; integrand monotonicity, improper integral bounds, and operator traces remain in prose.
- `tail_pointwise_neg` and `tail_negativity_lift` (`lean/CauchyTailReversal/TailLift.lean`): formalize the pointwise algebraic sign reversal $u(r)^2/\lambda_2 - g(r)^2/\lambda_1 < 0$ for $r > \max(R_0, C/c)$ and lift it to strict negativity of the continuous bump-weighted integral on $[R, R+1]$; the improper tail on $[R+1,\infty)$, Kaleta-Kulczycki asymptotics, and analytic perturbation theory remain in prose.

All spectral-theoretic foundations (compact resolvent, positivity improvement, Kato's Trotter product convergence, and Kaleta-Kulczycki Theorem 5) are proved analytically in Sections \ref{sec.setup}-\ref{sec.reversal} and archived in `PROVENANCE.md`.

## Zero-libm C99 certifier and pure-Python checks {#sec.c99}

The standalone zero-libm ISO C99 certifier (`code/certify_trace.c`, built by `code/run_c99_cert.sh` with `-std=c99 -Wall -Wextra -Werror -ffp-contract=off -mno-fma -fno-builtin`) implements $256$-bit exact integer/rational arithmetic with zero floating-point operations and zero `-lm` dependency (taking as inputs the standard decimal bounds $3.14159 < \pi < 3.14160$ and verifying their algebraic $\sqrt{\pi}$ consequences). Compiled under both GCC 15.2.0 and GCC 13.3.0 at `-O0`, `-O2`, and `-O1 -fsanitize=undefined`, fail-closed disassembly confirms `FMA = 0` and all binaries produce byte-identical output (archived with its SHA-256 digest in `results/c99_cert.txt`), certifying an upward-rounded upper enclosure $\le 0.310147080028 < 0.311$ and passing all five self-test checks (`1` positive control and `4` sabotaged mutants via `--selftest`).

Independent pure-Python scripts (`code/verify_parity_and_tail.py` and `code/verify_boundary_scan.py`, using `fractions.Fraction`, SymPy, 50-digit `mpmath` numerical quadrature, and NumPy $\ge 1.24$ without SciPy) verify all symbolic Hermite entries, high-precision convolution quadrature, Fourier collocation crossing brackets ($L = 80$, $N \in \{640, 960\}$), genuine smooth $C_c^\infty((R, R+1))$ curvature-bump perturbations supported on $[R+0.1, R+0.9]$ at $R \in \{6, 9, 12\}$ on both $N = 640$ and $N = 960$, smooth $C^\infty(\mathbb R)$ convex regularizations ($\eta = 10^{-8}$), and adversarial boundary regimes across $R \in [1.5, 12]$. Table \ref{tab:checks} summarizes the verification suite.

| Check | Scope tested | Result |
|:-------------------|:-------------------------------------|:----------------------------------|
| Lean 4 (`lean/`) | 9 library theorems, `leanchecker`, `Challenge.lean` | 0 library `sorry`, standard axioms |
| Zero-libm C99 | GCC 15.2 & 13.3, `-O0 == -O2 == UBSan`, 1 control + 4 mutants | `FMA = 0`, 5/5 self-tests pass |
| Symbolic & trace | Hermite matrix, deg-27 Taylor, 1280-bin sum `39629154722` | $0.310148 < 0.311$ and $0.312 < 0.312368$ |
| Collocation & bumps | $L = 80, N \in \{640, 960\}$, $C_c^\infty$ bump at $R \in \{6, 9, 12\}$, $\delta \in \{0.05, 0.25\}$, $\eta = 10^{-8}$ | all ratio & gap signs reverse |
| Boundary scan | $t \in [1.0, 1.8]$, $R \in [1.5, 12]$, $\delta \in (0, 1)$ vs $\delta \ge 1$, $\eta \in [10^{-8}, 10^{-1}]$ | positive lobe vs far-tail separated |

: Summary of formal, C99, and pure-Python verification checks.\label{tab:checks}

All archived logs and SHA-256 checksums for Table \ref{tab:checks} reside in `results/`.

# Concluding remarks {#sec.concluding}

We have certified unconditionally that the first excited state of the 1D relativistic Cauchy operator $H_0 = |p| + |x|$ is simple and strictly odd ($\lambda_2 = o_1 < e_2$), and proved that distant-tail curvature perturbations $\pm \delta h(|x|)$ of $|x|$ strictly reverse both the convex lower bound and the concave upper bound for both the eigenvalue ratio $\lambda_2/\lambda_1$ and the spectral gap $\lambda_2 - \lambda_1$. The results establish that local ratio and gap heuristics near the origin fail to govern global comparison inequalities for nonlocal operators with algebraic tails. Effective quantitative bounds on the sufficient analytical threshold $R_0^*$ and fractional indices $\alpha \ne 1$ lie outside the scope of this work.

# Code and data {#sec.code}

This repository holds the Lean 4 project (`lean/`), C99 and Python verification scripts (`code/`), archived verification logs (`results/`), figures (`figures/`), and companion introduction (`intro/`). Scripts use pure Python 3 (NumPy, SymPy, mpmath, Matplotlib) and standard GCC C99: `make check` runs Python and boundary-scan checks, `make c99` runs the zero-libm C99 certifier, `make figures` redraws both figures, `make pdf` builds the PDFs, and `make lean` builds the Lean 4 project (`elan`). The code and data are archived at https://github.com/mik-tf/relativistic-cauchy-parity-certificate-tail-reversal (DOI: 10.5281/zenodo.25822978).

# Acknowledgements {#sec.ack .unnumbered}

We are grateful to Kamil Kaleta and Tadeusz Kulczycki, whose pointwise ground-state decay theorem in *Intrinsic ultracontractivity for Schrödinger operators based on fractional Laplacians*, *Potential Analysis* 33 (2010), 313-339 [KK10], is the starting point of the asymptotic tail dominance used in Section \ref{sec.reversal}.

# Use of AI {#sec.ai .unnumbered}

Claude (Anthropic), Gemini (Google), Grok (xAI), ChatGPT (OpenAI) and Qwen (Alibaba) were used in December 2026, under the author's direction, for exploratory computation, derivations, code, checks, literature search and drafting.

# References {#sec.refs .unnumbered}

- **[AB89a]** M. S. Ashbaugh, R. D. Benguria, *Optimal lower bound for the gap between the first two eigenvalues of one-dimensional Schrödinger operators with symmetric single-well potentials*, Proc. Amer. Math. Soc. **105** (1989), no. 2, 419-424, doi:10.1090/S0002-9939-1989-0942630-X.
- **[AB89b]** M. S. Ashbaugh, R. D. Benguria, *Optimal bounds for ratios of eigenvalues of one-dimensional Schrödinger operators with Dirichlet boundary conditions and positive potentials*, Comm. Math. Phys. **124** (1989), no. 3, 403-415, doi:10.1007/BF01219657.
- **[BK04]** R. Bañuelos, T. Kulczycki, *The Cauchy process and the Steklov problem*, J. Funct. Anal. **211** (2004), no. 2, 355-423, doi:10.1016/j.jfa.2004.02.005.
- **[BK06]** R. Bañuelos, T. Kulczycki, *Eigenvalue gaps for the Cauchy process and a Poincaré inequality*, J. Funct. Anal. **234** (2006), no. 1, 199-225, doi:10.1016/j.jfa.2005.11.016, arXiv:math/0408267.
- **[BRSS19]** W. Bao, X. Ruan, J. Shen, C. Sheng, *Fundamental gaps of the fractional Schrödinger operator*, Commun. Math. Sci. **17** (2019), no. 2, 447-471, doi:10.4310/CMS.2019.v17.n2.a7, arXiv:1801.06517.
- **[CW15]** X. Chen, J. Wang, *Intrinsic contractivity properties of Feynman-Kac semigroups for symmetric jump processes with infinite range jumps*, Front. Math. China **10** (2015), no. 4, 753-776, doi:10.1007/s11464-015-0477-8, arXiv:1501.06128.
- **[DKTV24]** S. Dipierro, M. Kwaśnicki, J. Thompson, E. Valdinoci, *The nonlocal Harnack inequality for antisymmetric functions: an approach via Bochner's relation and harmonic analysis* (2024), arXiv:2411.11272.
- **[HK05]** M. Horváth, M. Kiss, *A Bound for Ratios of Eigenvalues of Schrödinger Operators on the Real Line*, Discrete Contin. Dyn. Syst. Suppl. (2005), 403-409.
- **[Kal12]** K. Kaleta, *Spectral gap lower bound for the one-dimensional fractional Schrödinger operator in the interval*, Studia Math. **209** (2012), no. 3, 267-287, doi:10.4064/sm209-3-5, arXiv:1104.3502.
- **[Kat78]** T. Kato, *Trotter's product formula for an arbitrary pair of self-adjoint contraction semigroups*, in *Topics in Functional Analysis*, Adv. Math. Suppl. Stud. **3**, Academic Press (1978), 185-195.
- **[Kat95]** T. Kato, *Perturbation Theory for Linear Operators*, Classics in Mathematics, Springer-Verlag, Berlin (1995), doi:10.1007/978-3-642-66282-9.
- **[KK10]** K. Kaleta, T. Kulczycki, *Intrinsic ultracontractivity for Schrödinger operators based on fractional Laplacians*, Potential Anal. **33** (2010), no. 4, 313-339, doi:10.1007/s11118-010-9170-4, arXiv:0904.4386.
- **[Kwa12]** M. Kwaśnicki, *Eigenvalues of the fractional Laplace operator in the interval*, J. Funct. Anal. **262** (2012), no. 5, 2379-2402, doi:10.1016/j.jfa.2011.12.004, arXiv:1012.1133.
- **[Lav94]** R. Lavine, *The eigenvalue gap for one-dimensional convex potentials*, Proc. Amer. Math. Soc. **121** (1994), no. 3, 815-821, doi:10.2307/2160281.
- **[LM12]** J. Lőrinczi, J. Małecki, *Spectral properties of the massless relativistic harmonic oscillator*, J. Differential Equations **253** (2012), no. 10, 2846-2871, doi:10.1016/j.jde.2012.07.010, arXiv:1006.3665.
- **[Sim05]** B. Simon, *Trace Ideals and Their Applications*, 2nd ed., Math. Surveys Monogr. **120**, Amer. Math. Soc., Providence, RI (2005).
- **[ZG16]** M. Żaba, P. Garbaczewski, *Ultrarelativistic bound states in the spherical well* (2016), arXiv:1601.07866.
