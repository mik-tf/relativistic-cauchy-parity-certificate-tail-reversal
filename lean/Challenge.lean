import Mathlib

namespace CauchyTailReversal

noncomputable def ritzQuad (x y : ℝ) : ℝ :=
  (2 * x ^ 2 - 2 / Real.sqrt 6 * x * y + 27 / 4 * y ^ 2) / Real.sqrt Real.pi

def cNum : ℕ := 240 * 7 * 10000 * 1000000000 * (1280 ^ 8)
def cDen : ℕ := 10 * 314 * 314
def c1280_5 : ℕ := 120 * 1280 ^ 5
def c1280_4 : ℕ := 120 * 1280 ^ 4
def c1280_3 : ℕ := 60 * 1280 ^ 3
def c1280_2 : ℕ := 20 * 1280 ^ 2
def c1280_1 : ℕ := 5 * 1280
def c7_128 : ℕ := (7 * 128) ^ 2

def trotterBinVal (j : ℕ) : ℕ :=
  let aj := 7 * j
  let E_num := c1280_5 + aj * c1280_4 + aj ^ 2 * c1280_3 + aj ^ 3 * c1280_2 + aj ^ 4 * c1280_1 + aj ^ 5
  let R_num := (10 * j) ^ 2 + c7_128
  1 + (cNum * (aj + 1280)) / (cDen * E_num * R_num ^ 2)

theorem ritz_2x2_sandwich :
    (∃ x y : ℝ, x ^ 2 + y ^ 2 = 1 ∧ ritzQuad x y < 111 / 100) ∧
    (∀ x y : ℝ, x ^ 2 + y ^ 2 = 1 → ritzQuad x y < 383 / 100) := by
  sorry

theorem odd_diagonal_bounds :
    4 / Real.sqrt Real.pi < 2257 / 1000 ∧
    6 / Real.sqrt Real.pi < 3386 / 1000 ∧
    15 / (2 * Real.sqrt Real.pi) < 4232 / 1000 := by
  sorry

theorem trotterSum_range_exact :
    (∑ j ∈ Finset.range 1280, trotterBinVal j) = 39629154722 := by
  sorry

theorem trace_certificate_gap :
    (312 / 1000 : ℝ) <
      Real.exp (-(7 / 5 : ℝ) * (1110 / 1000)) + Real.exp (-(7 / 5 : ℝ) * (2257 / 1000)) +
      Real.exp (-(7 / 5 : ℝ) * (3830 / 1000)) + Real.exp (-(7 / 5 : ℝ) * (2257 / 1000)) +
      Real.exp (-(7 / 5 : ℝ) * (3386 / 1000)) + Real.exp (-(7 / 5 : ℝ) * (4232 / 1000)) ∧
    (((∑ j ∈ Finset.range 1280, trotterBinVal j : ℕ) : ℝ) / (128 * 10 ^ 9) +
      2 * ((7 / 10 : ℝ) / (314 / 100)) ^ 2 * (1 / 200 + 1 / (3000 * (7 / 10)))) < 311 / 1000 := by
  sorry

theorem tail_pointwise_neg
    {c C R₀ lam₁ lam₂ : ℝ} {g u : ℝ → ℝ}
    (hc : 0 < c) (hC : 0 < C) (hR₀ : 0 < R₀)
    (hlam₁ : 0 < lam₁) (hlam : lam₁ ≤ lam₂)
    (hbound : ∀ r : ℝ, R₀ < r → c / r ^ 3 ≤ g r ∧ |u r| ≤ C / r ^ 4)
    {R : ℝ} (hR : max R₀ (C / c) ≤ R) :
    ∀ r : ℝ, R < r → u r ^ 2 / lam₂ - g r ^ 2 / lam₁ < 0 := by
  sorry

theorem tail_negativity_lift
    {c C R₀ lam₁ lam₂ R : ℝ} {g u h : ℝ → ℝ}
    (hc : 0 < c) (hC : 0 < C) (hR₀ : 0 < R₀)
    (hlam₁ : 0 < lam₁) (hlam : lam₁ ≤ lam₂)
    (hbound : ∀ r : ℝ, R₀ < r → c / r ^ 3 ≤ g r ∧ |u r| ≤ C / r ^ 4)
    (hR : max R₀ (C / c) ≤ R)
    (hg_cont : ContinuousOn g (Set.Icc R (R + 1)))
    (hu_cont : ContinuousOn u (Set.Icc R (R + 1)))
    (hh_cont : ContinuousOn h (Set.Icc R (R + 1)))
    (hh_nonneg : ∀ r ∈ Set.Icc R (R + 1), 0 ≤ h r)
    (hh_pos : ∃ r₀ ∈ Set.Ioo R (R + 1), 0 < h r₀) :
    (∫ r in R..(R + 1), h r * (u r ^ 2 / lam₂ - g r ^ 2 / lam₁)) < 0 := by
  sorry

end CauchyTailReversal
