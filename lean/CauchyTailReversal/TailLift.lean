import Mathlib

namespace CauchyTailReversal

theorem tail_pointwise_neg
    {c C R₀ lam₁ lam₂ : ℝ} {g u : ℝ → ℝ}
    (hc : 0 < c) (hC : 0 < C) (hR₀ : 0 < R₀)
    (hlam₁ : 0 < lam₁) (hlam : lam₁ ≤ lam₂)
    (hbound : ∀ r : ℝ, R₀ < r → c / r ^ 3 ≤ g r ∧ |u r| ≤ C / r ^ 4)
    {R : ℝ} (hR : max R₀ (C / c) ≤ R) :
    ∀ r : ℝ, R < r → u r ^ 2 / lam₂ - g r ^ 2 / lam₁ < 0 := by
  intro r hr
  have hr_R₀ : R₀ < r := lt_of_le_of_lt (le_trans (le_max_left _ _) hR) hr
  have hr_Cc : C / c < r := lt_of_le_of_lt (le_trans (le_max_right _ _) hR) hr
  have hr_pos : 0 < r := lt_trans hR₀ hr_R₀
  obtain ⟨hg, hu⟩ := hbound r hr_R₀
  have hu_sq : u r ^ 2 ≤ C ^ 2 / r ^ 8 := by
    have h1 : |u r| ^ 2 ≤ (C / r ^ 4) ^ 2 := by
      exact sq_le_sq' (by linarith [abs_nonneg (u r), div_pos hC (pow_pos hr_pos 4)]) hu
    rw [sq_abs] at h1
    simpa [div_pow, ← pow_mul] using h1
  have hg_sq : c ^ 2 / r ^ 6 ≤ g r ^ 2 := by
    have hc_pos : 0 ≤ c / r ^ 3 := by positivity
    have h1 : (c / r ^ 3) ^ 2 ≤ g r ^ 2 := by nlinarith
    simpa [div_pow, ← pow_mul] using h1
  have hC_lt : C < c * r := by linarith [(div_lt_iff₀ hc).mp hr_Cc]
  have hC2_lt : C ^ 2 < c ^ 2 * r ^ 2 := by
    have h1 : 0 ≤ C := hC.le
    nlinarith
  have hr8_pos : 0 < r ^ 8 := pow_pos hr_pos 8
  have hterm : C ^ 2 / r ^ 8 < c ^ 2 / r ^ 6 := by
    rw [div_lt_div_iff₀ hr8_pos (pow_pos hr_pos 6)]
    have : r ^ 8 = r ^ 6 * r ^ 2 := by ring
    rw [this]
    nlinarith [pow_pos hr_pos 6]
  have h1 : u r ^ 2 / lam₂ ≤ u r ^ 2 / lam₁ :=
    div_le_div_of_nonneg_left (sq_nonneg (u r)) hlam₁ hlam
  have h2 : u r ^ 2 / lam₁ ≤ (C ^ 2 / r ^ 8) / lam₁ :=
    div_le_div_of_nonneg_right hu_sq hlam₁.le
  have h3 : (C ^ 2 / r ^ 8) / lam₁ < (c ^ 2 / r ^ 6) / lam₁ :=
    div_lt_div_of_pos_right hterm hlam₁
  have h4 : (c ^ 2 / r ^ 6) / lam₁ ≤ g r ^ 2 / lam₁ :=
    div_le_div_of_nonneg_right hg_sq hlam₁.le
  linarith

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
  let F : ℝ → ℝ := fun r => u r ^ 2 / lam₂ - g r ^ 2 / lam₁
  have hF_cont : ContinuousOn F (Set.Icc R (R + 1)) :=
    ((hu_cont.pow 2).div_const lam₂).sub ((hg_cont.pow 2).div_const lam₁)
  have hneg_cont : ContinuousOn (fun r => -(h r * F r)) (Set.Icc R (R + 1)) :=
    (hh_cont.mul hF_cont).neg
  have hle : R < R + 1 := by linarith
  have hnonneg : ∀ r ∈ Set.Ioc R (R + 1), 0 ≤ -(h r * F r) := by
    intro r hr
    have hF_lt : F r < 0 := tail_pointwise_neg hc hC hR₀ hlam₁ hlam hbound hR r hr.1
    have hh_ge : 0 ≤ h r := hh_nonneg r ⟨hr.1.le, hr.2⟩
    nlinarith
  obtain ⟨r₀, hr₀_mem, hr₀_pos⟩ := hh_pos
  have hF₀ : F r₀ < 0 := tail_pointwise_neg hc hC hR₀ hlam₁ hlam hbound hR r₀ hr₀_mem.1
  have hstrict : 0 < -(h r₀ * F r₀) := by nlinarith
  have hint_pos : 0 < ∫ r in R..(R + 1), -(h r * F r) :=
    intervalIntegral.integral_pos hle hneg_cont hnonneg ⟨r₀, Set.Ioo_subset_Icc_self hr₀_mem, hstrict⟩
  have hneg_eq : (∫ r in R..(R + 1), -(h r * F r)) =
      -(∫ r in R..(R + 1), h r * F r) := intervalIntegral.integral_neg
  linarith [hint_pos, hneg_eq]

end CauchyTailReversal
