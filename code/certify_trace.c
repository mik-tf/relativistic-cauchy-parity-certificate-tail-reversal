/* Zero-libm pure ISO C99 exact multi-limb integer/rational certifier for:
 *   1. Even 3x3 Hermite Ritz bounds (e_1 < 1.110, e_3 < 3.830) and odd diagonals
 *   2. Degree-27 Taylor heat-trace lower bound at t = 7/5 (> 312/1000) under e_2 <= o_1
 *   3. 1280-bin rational Trotter upper bound sum (39629154722) + tail (< 311/1000)
 *   4. Paired sabotage self-tests (--selftest) verifying rejection of corrupted inputs.
 *
 * Build with: -std=c99 -O0/-O2 -Wall -Wextra -Werror -ffp-contract=off -mno-fma -fno-builtin
 * No libm (-lm) and no floating-point arithmetic used anywhere in the certificate paths.
 */
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>

/* 256-bit unsigned integer (4 x 64-bit limbs, little-endian) for exact rational checks. */
typedef struct {
    uint64_t w[4];
} u256;

static u256 u256_zero(void) {
    u256 r = {{0, 0, 0, 0}};
    return r;
}

static u256 u256_from_u64(uint64_t x) {
    u256 r = {{x, 0, 0, 0}};
    return r;
}

static int u256_is_zero(u256 a) {
    return (a.w[0] | a.w[1] | a.w[2] | a.w[3]) == 0;
}

static int u256_cmp(u256 a, u256 b) {
    for (int i = 3; i >= 0; --i) {
        if (a.w[i] < b.w[i]) return -1;
        if (a.w[i] > b.w[i]) return 1;
    }
    return 0;
}

static u256 u256_add(u256 a, u256 b, int *ovf) {
    u256 r;
    uint64_t c = 0;
    for (int i = 0; i < 4; ++i) {
        uint64_t s1 = a.w[i] + b.w[i];
        uint64_t c1 = (s1 < a.w[i]) ? 1ULL : 0ULL;
        uint64_t s2 = s1 + c;
        uint64_t c2 = (s2 < s1) ? 1ULL : 0ULL;
        r.w[i] = s2;
        c = c1 + c2;
    }
    if (ovf && c) *ovf = 1;
    return r;
}

static u256 u256_sub(u256 a, u256 b) {
    u256 r;
    uint64_t borrow = 0;
    for (int i = 0; i < 4; ++i) {
        uint64_t d1 = a.w[i] - b.w[i];
        uint64_t b1 = (a.w[i] < b.w[i]) ? 1ULL : 0ULL;
        uint64_t d2 = d1 - borrow;
        uint64_t b2 = (d1 < borrow) ? 1ULL : 0ULL;
        r.w[i] = d2;
        borrow = b1 + b2;
    }
    return r;
}

static void mul64(uint64_t a, uint64_t b, uint64_t *hi, uint64_t *lo) {
    uint64_t a0 = a & 0xFFFFFFFFULL, a1 = a >> 32;
    uint64_t b0 = b & 0xFFFFFFFFULL, b1 = b >> 32;
    uint64_t p00 = a0 * b0;
    uint64_t p01 = a0 * b1;
    uint64_t p10 = a1 * b0;
    uint64_t p11 = a1 * b1;
    uint64_t mid = (p00 >> 32) + (p01 & 0xFFFFFFFFULL) + (p10 & 0xFFFFFFFFULL);
    *lo = (p00 & 0xFFFFFFFFULL) | (mid << 32);
    *hi = p11 + (p01 >> 32) + (p10 >> 32) + (mid >> 32);
}

static u256 u256_mul_u64(u256 a, uint64_t b, int *ovf) {
    u256 r = u256_zero();
    uint64_t carry = 0;
    for (int i = 0; i < 4; ++i) {
        uint64_t hi, lo;
        mul64(a.w[i], b, &hi, &lo);
        uint64_t s1 = lo + carry;
        uint64_t c1 = (s1 < lo) ? 1ULL : 0ULL;
        r.w[i] = s1;
        carry = hi + c1;
    }
    if (ovf && carry) *ovf = 1;
    return r;
}

static u256 u256_mul(u256 a, u256 b, int *ovf) {
    uint64_t acc[8] = {0, 0, 0, 0, 0, 0, 0, 0};
    for (int i = 0; i < 4; ++i) {
        uint64_t carry = 0;
        for (int j = 0; j < 4; ++j) {
            uint64_t hi, lo;
            mul64(a.w[i], b.w[j], &hi, &lo);
            uint64_t s1 = acc[i + j] + lo;
            uint64_t c1 = (s1 < acc[i + j]) ? 1ULL : 0ULL;
            uint64_t s2 = s1 + carry;
            uint64_t c2 = (s2 < s1) ? 1ULL : 0ULL;
            acc[i + j] = s2;
            carry = hi + c1 + c2;
        }
        int k = i + 4;
        while (carry && k < 8) {
            uint64_t s = acc[k] + carry;
            carry = (s < acc[k]) ? 1ULL : 0ULL;
            acc[k] = s;
            ++k;
        }
        if (carry && ovf) *ovf = 1;
    }
    for (int k = 4; k < 8; ++k) {
        if (acc[k] && ovf) *ovf = 1;
    }
    u256 r = {{acc[0], acc[1], acc[2], acc[3]}};
    return r;
}

static int u256_bit(u256 a, int idx) {
    return (int)((a.w[idx >> 6] >> (idx & 63)) & 1ULL);
}

static u256 u256_shl1_set0(u256 a, int bit0) {
    u256 r;
    r.w[3] = (a.w[3] << 1) | (a.w[2] >> 63);
    r.w[2] = (a.w[2] << 1) | (a.w[1] >> 63);
    r.w[1] = (a.w[1] << 1) | (a.w[0] >> 63);
    r.w[0] = (a.w[0] << 1) | (uint64_t)(bit0 & 1);
    return r;
}

static void u256_set_bit(u256 *a, int idx) {
    a->w[idx >> 6] |= (1ULL << (idx & 63));
}

static u256 u256_divmod(u256 a, u256 b, u256 *rem_out) {
    u256 q = u256_zero();
    u256 r = u256_zero();
    for (int i = 255; i >= 0; --i) {
        r = u256_shl1_set0(r, u256_bit(a, i));
        if (u256_cmp(r, b) >= 0) {
            r = u256_sub(r, b);
            u256_set_bit(&q, i);
        }
    }
    if (rem_out) *rem_out = r;
    return q;
}

/* Verify pi bounds: 314159/100000 < pi < 314160/100000 (standard),
 * and sqrt(pi) bounds: (17724/10000)^2 < 314159/100000 and (17725/10000)^2 > 314160/100000.
 * Check Ritz 2x2 block roots of P(x) = x^2 - (35/4)x + 40/3:
 * At x1_lo = 1110 * 17724 / 10^7: 12 * x1_lo^2 - 105 * x1_lo + 160 < 0
 * At x3_lo = 3830 * 17724 / 10^7: 12 * x3_lo^2 - 105 * x3_lo + 160 > 0 and 8 * x3_lo > 35.
 */
static int verify_ritz_bounds(uint64_t sqpi_lo_num, uint64_t sqpi_hi_num, int verbose) {
    /* sqpi_lo = sqpi_lo_num / 10000, sqpi_hi = sqpi_hi_num / 10000 */
    uint64_t lhs_lo = sqpi_lo_num * sqpi_lo_num;
    uint64_t rhs_lo = 314159ULL * 1000ULL;
    if (lhs_lo >= rhs_lo) {
        if (verbose) printf("FAIL: sqpi_lo^2 >= 3.14159\n");
        return 1;
    }
    uint64_t lhs_hi = sqpi_hi_num * sqpi_hi_num;
    uint64_t rhs_hi = 314160ULL * 1000ULL;
    if (lhs_hi <= rhs_hi) {
        if (verbose) printf("FAIL: sqpi_hi^2 <= 3.14160\n");
        return 1;
    }
    /* x = b_milli * sqpi_lo_num / 10^7 */
    int ovf = 0;
    u256 D = u256_from_u64(10000000ULL);
    u256 D2 = u256_mul(D, D, &ovf);

    /* Check e1 < 1.110: x1 = 1110 * sqpi_lo_num / D satisfies 12*x1^2 + 160 < 105*x1 */
    u256 X1 = u256_mul_u64(u256_from_u64(1110ULL), sqpi_lo_num, &ovf);
    u256 X1_sq = u256_mul(X1, X1, &ovf);
    u256 lhs1 = u256_add(u256_mul_u64(X1_sq, 12ULL, &ovf), u256_mul_u64(D2, 160ULL, &ovf), &ovf);
    u256 rhs1 = u256_mul_u64(u256_mul(X1, D, &ovf), 105ULL, &ovf);
    if (ovf || u256_cmp(lhs1, rhs1) >= 0) {
        if (verbose) printf("FAIL: Ritz e1 < 1.110 check failed\n");
        return 1;
    }

    /* Check e3 < 3.830: x3 = 3830 * sqpi_lo_num / D satisfies 8*x3 > 35 and 12*x3^2 + 160 > 105*x3 */
    u256 X3 = u256_mul_u64(u256_from_u64(3830ULL), sqpi_lo_num, &ovf);
    if (u256_cmp(u256_mul_u64(X3, 8ULL, &ovf), u256_mul_u64(D, 35ULL, &ovf)) <= 0) {
        if (verbose) printf("FAIL: Ritz midpoint check failed\n");
        return 1;
    }
    u256 X3_sq = u256_mul(X3, X3, &ovf);
    u256 lhs3 = u256_add(u256_mul_u64(X3_sq, 12ULL, &ovf), u256_mul_u64(D2, 160ULL, &ovf), &ovf);
    u256 rhs3 = u256_mul_u64(u256_mul(X3, D, &ovf), 105ULL, &ovf);
    if (ovf || u256_cmp(lhs3, rhs3) <= 0) {
        if (verbose) printf("FAIL: Ritz e3 < 3.830 check failed\n");
        return 1;
    }

    /* Check odd diagonals: 4/sqpi_lo < 2.257, 6/sqpi_lo < 3.386, 15/(2*sqpi_lo) < 4.232 */
    if (40000000ULL >= 2257ULL * sqpi_lo_num ||
        60000000ULL >= 3386ULL * sqpi_lo_num ||
        75000000ULL >= 4232ULL * sqpi_lo_num) {
        if (verbose) printf("FAIL: Odd diagonal upper bound check failed\n");
        return 1;
    }

    if (verbose) {
        printf("Ritz 2x2 & odd diagonal bounds: PASS (sqpi in [%llu/10000, %llu/10000])\n",
               (unsigned long long)sqpi_lo_num, (unsigned long long)sqpi_hi_num);
    }
    return 0;
}

/* Verify degree-27 Taylor lower bound for sum_{b in B} exp(-t * b) at t = 7/5.
 * Since e^{-x} - sum_{k=0}^{27} (-x)^k / k! = (1/27!) int_0^x (x-s)^27 e^{-s} ds > 0 for x > 0,
 * each truncated sum is a strict lower bound. We accumulate each pair (x^{2m}/(2m)! - x^{2m+1}/(2m+1)!)
 * using exact floor scaling by S = 10^15 (subtracting 1 ulp for any truncated division).
 */
static int verify_trace_lower(uint64_t t_num, uint64_t t_den, uint64_t target_milli, int verbose) {
    /* b_milli = {1110, 2257, 3830, 2257, 3386, 4232} */
    static const uint64_t b_milli[6] = {1110, 2257, 3830, 2257, 3386, 4232};
    uint64_t SCALE = 1000000000000ULL; /* 10^12 fixed-point precision */
    uint64_t total_scaled = 0;

    for (int idx = 0; idx < 6; ++idx) {
        /* x = (t_num * b_milli[idx]) / (t_den * 1000) */
        uint64_t x_num = t_num * b_milli[idx];
        uint64_t x_den = t_den * 1000ULL;

        /* Maintain exact term_k = S * x^k / k! with directed rounding:
         * for even k (positive sign), maintain lower bound term_lo;
         * for odd k (negative sign), maintain upper bound term_hi.
         * Better yet, maintain exact rational? 27! ~ 1.08e28 < 2^94, and (x_num)^27 ~ (5925)^27 ~ 10^102 > 2^256.
         * So directed fixed-point with S = 10^15 is exact and guaranteed sound!
         */
        uint64_t S15 = 1000000000000000ULL; /* 10^15 */
        int ovf = 0;
        u256 t_lo = u256_from_u64(S15);
        u256 t_hi = u256_from_u64(S15);
        u256 pos_lo = t_lo; /* even k = 0 */
        u256 neg_hi = u256_zero(); /* odd k */

        for (uint64_t k = 1; k <= 27; ++k) {
            u256 den = u256_mul_u64(u256_from_u64(x_den), k, &ovf);
            u256 r1, r2;
            u256 next_lo = u256_divmod(u256_mul_u64(t_lo, x_num, &ovf), den, &r1);
            u256 next_hi = u256_divmod(u256_mul_u64(t_hi, x_num, &ovf), den, &r2);
            if (!u256_is_zero(r2)) next_hi = u256_add(next_hi, u256_from_u64(1ULL), &ovf);
            t_lo = next_lo;
            t_hi = next_hi;
            if (k % 2 == 1) {
                neg_hi = u256_add(neg_hi, t_hi, &ovf);
            } else {
                pos_lo = u256_add(pos_lo, t_lo, &ovf);
            }
        }
        if (ovf || u256_cmp(pos_lo, neg_hi) < 0) {
            if (verbose) printf("FAIL: overflow or negative Taylor sum\n");
            return 1;
        }
        u256 sum_lo = u256_sub(pos_lo, neg_hi);
        /* Convert sum_lo (in 10^-15) down to 10^-12 by floor division by 1000 */
        u256 q_12 = u256_divmod(sum_lo, u256_from_u64(1000ULL), NULL);
        total_scaled += q_12.w[0];
    }

    /* Compare total_scaled / 10^12 > target_milli / 1000 */
    uint64_t threshold = target_milli * (SCALE / 1000ULL);
    if (verbose) {
        printf("Taylor deg-27 lower bound: %llu.%012llu (target > 0.%03llu) -> %s\n",
               (unsigned long long)(total_scaled / SCALE),
               (unsigned long long)(total_scaled % SCALE),
               (unsigned long long)target_milli,
               (total_scaled > threshold) ? "PASS" : "FAIL");
    }
    return (total_scaled > threshold) ? 0 : 1;
}

/* Verify 1280-bin rational Trotter upper bound at a = t/2 = 7/10, pi_lo = 314/100.
 * Uses exact u256 cross-products with ZERO rounding loss per bin except the exact
 * outward ceiling: 1 + floor(10^9 * f_j).
 */
static int verify_trotter_upper(uint64_t a_num, uint64_t a_den,
                                uint64_t pi_lo_num, uint64_t pi_lo_den,
                                uint64_t expected_sum, uint64_t upper_milli, int verbose) {
    /* Let r = j / 128 for 0 <= j < 1280.
     * ar = (a_num * j) / (128 * a_den). With a = 7/10, ar = (7*j) / 1280.
     * General exact form:
     * Let M = 128 * a_den. Then ar = (a_num * j) / M.
     * exp_den(ar) = sum_{k=0}^5 (ar)^k / k! = E_num / (120 * M^5),
     * where E_num = 120*M^5 + 120*(a_num*j)*M^4 + 60*(a_num*j)^2*M^3
     *               + 20*(a_num*j)^3*M^2 + 5*(a_num*j)^4*M + (a_num*j)^5.
     * Next, r + 1/a = (j * a_num + 128 * a_den) / (128 * a_num) = (a_num*j + M) / (128 * a_num).
     * Next, (a^2 + r^2)^2 = ((a_num^2 * 16384 + j^2 * a_den^2) / (16384 * a_den^2))^2
     *                     = R_num^2 / (16384^2 * a_den^4).
     * Prefactor 2 * (a / pi_lo)^2 = 2 * a_num^2 * pi_lo_den^2 / (a_den^2 * pi_lo_num^2).
     * Combining all factors cleanly in u256:
     * f_j = [2 * a_num^2 * pi_lo_den^2 * (a_num*j + M) * 120 * M^5 * 16384^2 * a_den^4]
     *     / [a_den^2 * pi_lo_num^2 * (128 * a_num) * E_num * R_num^2]
     * Notice M = 128 * a_den, so 128^2 * a_den^2 = M^2, and 16384^2 * a_den^4 = (128 * M)^2? Wait:
     * 16384 = 128^2, so 16384^2 * a_den^4 = (128 * a_den)^4 = M^4!
     * And a_num^2 / a_num = a_num, a_den^2 in denom with 128 in denom:
     * Simply cancel 128 * a_den = M and a_num!
     * Wait: 16384 * a_den^2 = M^2, so (16384 * a_den^2)^2 = M^4.
     * Cancel a_num^2 / (128 * a_num) = a_num / 128, and a_den^2:
     * Numerator factor: 2 * a_num * pi_lo_den^2 * (a_num*j + M) * 120 * M^9 / (128 * a_den^2)?
     * Wait: M = 128 * a_den, so 128 * a_den^2 = M * a_den. Even cleaner: keep exact powers of M!
     * Notice r^2 + a^2 = (j^2 * a_den^2 + a_num^2 * 16384) / M^2 since M^2 = 16384 * a_den^2!
     * Let R_num = (j * a_den)^2 + (128 * a_num)^2 = (j * a_den)^2 + (a_num * 128)^2.
     * Then (r^2 + a^2)^2 = R_num^2 / M^4.
     * Also r + 1/a = (a_num * j + M) / (128 * a_num).
     * Prefactor 2 * a^2 / pi_lo^2 = 2 * a_num^2 * pi_lo_den^2 / (a_den^2 * pi_lo_num^2).
     * Multiply numerator and denominator:
     * Numerator = 2 * a_num * pi_lo_den^2 * (a_num*j + M) * 120 * M^9
     * Denominator = 128 * a_den^2 * pi_lo_num^2 * E_num * R_num^2
     * Wait: check! M^5 from 1/exp_den * M^4 from 1/(r^2+a^2)^2 = M^9; and 128 * a_den^2 = M * a_den,
     * so cancel one M -> Numerator has M^8 and Denominator has a_den!
     * Let's verify: M = 128 * a_den.
     * (2 * a_num^2 * pi_lo_den^2 / (a_den^2 * pi_lo_num^2)) * ((a_num*j + M) / (128 * a_num))
     * * (120 * M^5 / E_num) * (M^4 / R_num^2)
     * = [240 * a_num * pi_lo_den^2 * (a_num*j + M) * M^8] / [a_den * pi_lo_num^2 * E_num * R_num^2].
     * Check magnitude for a = 7/10, j = 1279: M = 1280.
     * M^8 = 1280^8 = (1.28e3)^8 ~ 7.2e24.
     * 240 * 7 * 100^2 * (7*1279 + 1280) * 10^9 ~ 1.68e7 * 1.02e4 * 10^9 ~ 1.7e20.
     * Total Num * 10^9 ~ 1.2e45 < 2^150 << 2^256! Fits easily in u256 with huge headroom!
     */
    int ovf = 0;
    uint64_t M = 128ULL * a_den;
    u256 M_u = u256_from_u64(M);
    u256 M2 = u256_mul(M_u, M_u, &ovf);
    u256 M3 = u256_mul(M2, M_u, &ovf);
    u256 M4 = u256_mul(M2, M2, &ovf);
    u256 M5 = u256_mul(M4, M_u, &ovf);
    u256 M8 = u256_mul(M4, M4, &ovf);

    u256 const_num = u256_mul_u64(
        u256_mul_u64(u256_mul_u64(M8, 240ULL * a_num, &ovf), pi_lo_den * pi_lo_den, &ovf),
        1000000000ULL, &ovf);
    u256 const_den = u256_from_u64(a_den * pi_lo_num * pi_lo_num);

    uint64_t sum_int = 0;
    for (uint64_t j = 0; j < 1280ULL; ++j) {
        uint64_t aj = a_num * j;
        u256 aj_u = u256_from_u64(aj);
        u256 aj2 = u256_mul(aj_u, aj_u, &ovf);
        u256 aj3 = u256_mul(aj2, aj_u, &ovf);
        u256 aj4 = u256_mul(aj2, aj2, &ovf);
        u256 aj5 = u256_mul(aj4, aj_u, &ovf);

        u256 E_num = u256_mul_u64(M5, 120ULL, &ovf);
        E_num = u256_add(E_num, u256_mul_u64(u256_mul(aj_u, M4, &ovf), 120ULL, &ovf), &ovf);
        E_num = u256_add(E_num, u256_mul_u64(u256_mul(aj2, M3, &ovf), 60ULL, &ovf), &ovf);
        E_num = u256_add(E_num, u256_mul_u64(u256_mul(aj3, M2, &ovf), 20ULL, &ovf), &ovf);
        E_num = u256_add(E_num, u256_mul_u64(u256_mul(aj4, M_u, &ovf), 5ULL, &ovf), &ovf);
        E_num = u256_add(E_num, aj5, &ovf);

        uint64_t jd = j * a_den;
        uint64_t a128 = a_num * 128ULL;
        uint64_t R_num = jd * jd + a128 * a128;
        u256 R_sq = u256_mul(u256_from_u64(R_num), u256_from_u64(R_num), &ovf);

        u256 num = u256_mul_u64(const_num, aj + M, &ovf);
        u256 den = u256_mul(const_den, u256_mul(E_num, R_sq, &ovf), &ovf);

        u256 q = u256_divmod(num, den, NULL);
        if (ovf) {
            if (verbose) printf("FAIL: u256 overflow at bin j=%llu\n", (unsigned long long)j);
            return 1;
        }
        sum_int += 1ULL + q.w[0];
    }

    if (expected_sum != 0 && sum_int != expected_sum) {
        if (verbose) {
            printf("FAIL: 1280-bin sum mismatch: got %llu, expected %llu\n",
                   (unsigned long long)sum_int, (unsigned long long)expected_sum);
        }
        return 1;
    }

    /* Tail beyond r = 10:
     * 2 * (a / pi_lo)^2 * (1/200 + 1/(3000*a))
     * Check total: sum_int / (128 * 10^9) + 2*(a_num*pi_lo_den)^2/(a_den*pi_lo_num)^2 * (1/200 + a_den/(3000*a_num)) < upper_milli / 1000
     * Common denominator for tail: 3000 * a_num * a_den^2 * pi_lo_num^2.
     * Tail_num = 2 * a_num^2 * pi_lo_den^2 * (15 * a_num + a_den).
     * Check total against upper_milli / 1000 via cross-multiplication in u256!
     */
    u256 T_den = u256_from_u64(3000ULL * a_num * a_den * a_den * pi_lo_num * pi_lo_num);
    u256 T_num = u256_from_u64(2ULL * a_num * a_num * pi_lo_den * pi_lo_den * (15ULL * a_num + a_den));
    u256 S_den = u256_from_u64(128000000000ULL);
    u256 S_num = u256_from_u64(sum_int);

    /* Combined fraction: (S_num * T_den + T_num * S_den) / (S_den * T_den) < upper_milli / 1000 */
    u256 comb_num = u256_add(u256_mul(S_num, T_den, &ovf), u256_mul(T_num, S_den, &ovf), &ovf);
    u256 comb_den = u256_mul(S_den, T_den, &ovf);
    u256 lhs = u256_mul_u64(comb_num, 1000ULL, &ovf);
    u256 rhs = u256_mul_u64(comb_den, upper_milli, &ovf);
    if (ovf || u256_cmp(lhs, rhs) >= 0) {
        if (verbose) printf("FAIL: Trotter upper bound >= 0.%03llu\n", (unsigned long long)upper_milli);
        return 1;
    }

    if (verbose) {
        /* Compute 12-digit ceiling enclosure so the printed decimal is a strict upper bound */
        u256 rem12 = u256_zero();
        u256 scaled12 = u256_divmod(u256_mul_u64(comb_num, 1000000000000ULL, &ovf), comb_den, &rem12);
        if (!u256_is_zero(rem12)) {
            scaled12 = u256_add(scaled12, u256_from_u64(1ULL), &ovf);
        }
        printf("Trotter 1280-bin sum: %llu (exact), upper bound <= 0.%012llu (< 0.%03llu) -> PASS\n",
               (unsigned long long)sum_int,
               (unsigned long long)scaled12.w[0],
               (unsigned long long)upper_milli);
    }
    return 0;
}

static int run_nominal(int verbose) {
    int rc = 0;
    rc |= verify_ritz_bounds(17724ULL, 17725ULL, verbose);
    rc |= verify_trace_lower(7ULL, 5ULL, 312ULL, verbose);
    rc |= verify_trotter_upper(7ULL, 10ULL, 314ULL, 100ULL, 39629154722ULL, 311ULL, verbose);
    return rc;
}

static int run_selftest(void) {
    printf("Running paired sabotage self-tests (MT-424: 1 control + 4 sabotaged mutants):\n");

    /* 1. Unsabotaged control MUST pass */
    int ctrl_rc = run_nominal(0);
    if (ctrl_rc != 0) printf("FAIL: unsabotaged control failed (rc=%d)\n", ctrl_rc);
    if (ctrl_rc != 0) return 1;
    printf("  [PASS] unsabotaged control accepted (exit=0)\n");

    /* 2. Sabotaged mutant 1: corrupt sqrt(pi) lower bound (too large: 17725 instead of 17724) */
    int m1_rc = verify_ritz_bounds(17725ULL, 17726ULL, 0);
    if (m1_rc == 0) printf("FAIL: sabotaged mutant 1 (invalid sqrt(pi) lower bound) was not rejected\n");
    if (m1_rc == 0) return 1;
    printf("  [PASS] sabotaged mutant 1 rejected (invalid sqrt(pi) lower bound)\n");

    /* 3. Sabotaged mutant 2: impossible trace lower bound threshold (> 0.313 instead of > 0.312) */
    int m2_rc = verify_trace_lower(7ULL, 5ULL, 313ULL, 0);
    if (m2_rc == 0) printf("FAIL: sabotaged mutant 2 (false lower threshold 0.313) was not rejected\n");
    if (m2_rc == 0) return 1;
    printf("  [PASS] sabotaged mutant 2 rejected (false lower threshold 0.313)\n");

    /* 4. Sabotaged mutant 3: tampered 1280-bin sum (off by 1) */
    int m3_rc = verify_trotter_upper(7ULL, 10ULL, 314ULL, 100ULL, 39629154721ULL, 311ULL, 0);
    if (m3_rc == 0) printf("FAIL: sabotaged mutant 3 (tampered 1280-bin sum) was not rejected\n");
    if (m3_rc == 0) return 1;
    printf("  [PASS] sabotaged mutant 3 rejected (tampered 1280-bin sum)\n");

    /* 5. Sabotaged mutant 4: impossible upper bound threshold (< 0.310 instead of < 0.311) */
    int m4_rc = verify_trotter_upper(7ULL, 10ULL, 314ULL, 100ULL, 39629154722ULL, 310ULL, 0);
    if (m4_rc == 0) printf("FAIL: sabotaged mutant 4 (false upper threshold 0.310) was not rejected\n");
    if (m4_rc == 0) return 1;
    printf("  [PASS] sabotaged mutant 4 rejected (false upper threshold 0.310)\n");

    printf("ALL 5 SELF-TEST CHECKS PASSED (1 control + 4 sabotaged mutants).\n");
    return 0;
}

int main(int argc, char **argv) {
    if (argc > 1 && strcmp(argv[1], "--selftest") == 0) {
        return run_selftest();
    }
    printf("=== Relativistic Cauchy |p|+|x| Zero-libm C99 Parity Certificate ===\n");
    int rc = run_nominal(1);
    if (rc == 0) {
        printf("CERTIFICATE PASS: 0.310147080028 < 0.311 < 0.312 < 0.312368126533 => o_1 < e_2.\n");
    } else {
        printf("CERTIFICATE FAIL.\n");
    }
    return rc;
}
