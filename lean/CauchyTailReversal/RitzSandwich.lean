import CauchyTailReversal.ChallengeDefs

namespace CauchyTailReversal

lemma sqrt_pi_gt : (17724 / 10000 : ℝ) < Real.sqrt Real.pi := by
  have hpi : (31415 / 10000 : ℝ) < Real.pi := by linarith [Real.pi_gt_d4]
  have hsq : ((17724 / 10000 : ℝ) ^ 2) < Real.pi := by linarith
  exact Real.lt_sqrt_of_sq_lt hsq

lemma sqrt_six_gt : (2449 / 1000 : ℝ) < Real.sqrt 6 := by
  have hsq : ((2449 / 1000 : ℝ) ^ 2) < (6 : ℝ) := by norm_num
  exact Real.lt_sqrt_of_sq_lt hsq

lemma sqrt_six_lt : Real.sqrt 6 < (2450 / 1000 : ℝ) := by
  rw [Real.sqrt_lt' (by norm_num)]
  norm_num

theorem ritz_2x2_lower_witness :
    ∃ x y : ℝ, x ^ 2 + y ^ 2 = 1 ∧ ritzQuad x y < 111 / 100 := by
  have h145pos : (0 : ℝ) < 145 := by norm_num
  have hsq145_ne : Real.sqrt 145 ≠ 0 := ne_of_gt (Real.sqrt_pos.mpr h145pos)
  refine ⟨12 / Real.sqrt 145, 1 / Real.sqrt 145, ?_, ?_⟩
  · have hsq : Real.sqrt 145 ^ 2 = 145 := Real.sq_sqrt (by norm_num)
    field_simp [hsq145_ne]
    nlinarith
  · unfold ritzQuad
    have hpi := sqrt_pi_gt
    have hs6 := sqrt_six_gt
    have hpipos : (0 : ℝ) < Real.sqrt Real.pi := lt_trans (by norm_num) hpi
    have hs6pos : (0 : ℝ) < Real.sqrt 6 := lt_trans (by norm_num) hs6
    have hsq145 : Real.sqrt 145 ^ 2 = 145 := Real.sq_sqrt (by norm_num)
    have hnum_eq :
        2 * (12 / Real.sqrt 145) ^ 2 - 2 / Real.sqrt 6 * (12 / Real.sqrt 145) * (1 / Real.sqrt 145) +
          27 / 4 * (1 / Real.sqrt 145) ^ 2 =
        (288 - 24 / Real.sqrt 6 + 27 / 4) / 145 := by
      field_simp [hsq145_ne, ne_of_gt hs6pos]
      rw [hsq145]
      ring
    rw [hnum_eq, div_lt_iff₀ hpipos]
    have h24 : 24 / Real.sqrt 6 > 24 / (2450 / 1000 : ℝ) := by
      exact div_lt_div_of_pos_left (by norm_num) hs6pos sqrt_six_lt
    nlinarith

theorem ritz_2x2_upper_bound :
    ∀ x y : ℝ, x ^ 2 + y ^ 2 = 1 → ritzQuad x y < 383 / 100 := by
  intro x y hxy
  unfold ritzQuad
  have hpi := sqrt_pi_gt
  have hpipos : (0 : ℝ) < Real.sqrt Real.pi := lt_trans (by norm_num) hpi
  have hs6pos : (0 : ℝ) < Real.sqrt 6 := Real.sqrt_pos.mpr (by norm_num)
  rw [div_lt_iff₀ hpipos]
  have hmul : (383 / 100 : ℝ) * (17724 / 10000) < 383 / 100 * Real.sqrt Real.pi :=
    mul_lt_mul_of_pos_left hpi (by norm_num)
  have h6788 : (6788 / 1000 : ℝ) * (x ^ 2 + y ^ 2) < 383 / 100 * Real.sqrt Real.pi := by
    rw [hxy, mul_one]
    linarith
  have hsq6 : Real.sqrt 6 ^ 2 = 6 := Real.sq_sqrt (by norm_num)
  have hcomplete :
      0 ≤ (4788 / 1000 : ℝ) * (x + y / ((4788 / 1000 : ℝ) * Real.sqrt 6)) ^ 2 +
          ((38 / 1000 : ℝ) - 1 / (6 * (4788 / 1000 : ℝ))) * y ^ 2 := by
    have h1 : 0 ≤ (4788 / 1000 : ℝ) * (x + y / ((4788 / 1000 : ℝ) * Real.sqrt 6)) ^ 2 := by positivity
    have h2 : 0 ≤ ((38 / 1000 : ℝ) - 1 / (6 * (4788 / 1000 : ℝ))) * y ^ 2 := by
      have hc : (0 : ℝ) ≤ (38 / 1000 : ℝ) - 1 / (6 * (4788 / 1000 : ℝ)) := by norm_num
      exact mul_nonneg hc (sq_nonneg y)
    linarith
  have hsq_term :
      (4788 / 1000 : ℝ) * (x + y / ((4788 / 1000 : ℝ) * Real.sqrt 6)) ^ 2 =
        (4788 / 1000 : ℝ) * x ^ 2 + 2 / Real.sqrt 6 * x * y +
          y ^ 2 / (6 * (4788 / 1000 : ℝ)) := by
    field_simp [ne_of_gt hs6pos]
    ring_nf
    rw [hsq6]
    ring
  have hid :
      (6788 / 1000 : ℝ) * (x ^ 2 + y ^ 2) -
          (2 * x ^ 2 - 2 / Real.sqrt 6 * x * y + 27 / 4 * y ^ 2) =
        (4788 / 1000 : ℝ) * (x + y / ((4788 / 1000 : ℝ) * Real.sqrt 6)) ^ 2 +
          ((38 / 1000 : ℝ) - 1 / (6 * (4788 / 1000 : ℝ))) * y ^ 2 := by
    rw [hsq_term]
    ring
  linarith

theorem ritz_2x2_sandwich :
    (∃ x y : ℝ, x ^ 2 + y ^ 2 = 1 ∧ ritzQuad x y < 111 / 100) ∧
    (∀ x y : ℝ, x ^ 2 + y ^ 2 = 1 → ritzQuad x y < 383 / 100) :=
  ⟨ritz_2x2_lower_witness, ritz_2x2_upper_bound⟩

theorem odd_diagonal_bounds :
    4 / Real.sqrt Real.pi < 2257 / 1000 ∧
    6 / Real.sqrt Real.pi < 3386 / 1000 ∧
    15 / (2 * Real.sqrt Real.pi) < 4232 / 1000 := by
  have hpi := sqrt_pi_gt
  have hpipos : (0 : ℝ) < Real.sqrt Real.pi := lt_trans (by norm_num) hpi
  refine ⟨?_, ?_, ?_⟩
  · rw [div_lt_iff₀ hpipos]; nlinarith
  · rw [div_lt_iff₀ hpipos]; nlinarith
  · rw [div_lt_iff₀ (by positivity)]; nlinarith

end CauchyTailReversal
