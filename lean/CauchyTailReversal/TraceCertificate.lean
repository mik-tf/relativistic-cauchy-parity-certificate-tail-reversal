import CauchyTailReversal.ChallengeDefs

namespace CauchyTailReversal

lemma sumStep_eq_Ico (n lo : ℕ) :
    sumStep lo n = ∑ j ∈ Finset.Ico lo (lo + n), trotterBinVal j := by
  induction n generalizing lo with
  | zero => simp [sumStep]
  | succ k ih =>
    simp only [sumStep, ih (lo + 1)]
    have hle1 : lo ≤ lo + 1 := by omega
    have hle2 : lo + 1 ≤ lo + (k + 1) := by omega
    have hsplit := Finset.sum_Ico_consecutive trotterBinVal hle1 hle2
    have hhead : (∑ j ∈ Finset.Ico lo (lo + 1), trotterBinVal j) = trotterBinVal lo := by
      simp [Nat.Ico_succ_singleton]
    have heq : lo + 1 + k = lo + (k + 1) := by omega
    rw [heq, ← hsplit, hhead]

lemma sumBlocks_eq_Ico (b lo : ℕ) :
    sumBlocks lo b = ∑ j ∈ Finset.Ico lo (lo + 80 * b), trotterBinVal j := by
  induction b generalizing lo with
  | zero => simp [sumBlocks]
  | succ k ih =>
    simp only [sumBlocks, sumStep_eq_Ico, ih (lo + 80)]
    have hle1 : lo ≤ lo + 80 := by omega
    have hle2 : lo + 80 ≤ lo + 80 * (k + 1) := by omega
    have heq : lo + 80 + 80 * k = lo + 80 * (k + 1) := by omega
    rw [heq, Finset.sum_Ico_consecutive _ hle1 hle2]

theorem trotterUpperSum_exact : trotterUpperSum = 39629154722 := by
  rfl

theorem trotterSum_range_exact :
    (∑ j ∈ Finset.range 1280, trotterBinVal j) = 39629154722 := by
  have h := sumBlocks_eq_Ico 16 0
  simp only [zero_add, Nat.reduceMul, Nat.Ico_zero_eq_range] at h
  rw [← h]
  exact trotterUpperSum_exact

lemma trotterBinVal_majorizes (j : ℕ) :
    let r : ℚ := (j : ℚ) / 128
    let a : ℚ := 7 / 10
    let piLo : ℚ := 314 / 100
    let expDen : ℚ := ∑ k ∈ Finset.range 6, (a * r) ^ k / (Nat.factorial k : ℚ)
    let fj : ℚ := 2 * (a / piLo) ^ 2 * (r + 1 / a) / (expDen * (a ^ 2 + r ^ 2) ^ 2)
    fj ≤ (trotterBinVal j : ℚ) / 10 ^ 9 := by
  intro r a piLo expDen fj
  have hnum_pos : (0 : ℚ) < (10 ^ 9 : ℚ) := by norm_num
  have hfj_eq :
      fj * 10 ^ 9 =
        ((cNum : ℚ) * (7 * (j : ℚ) + 1280)) /
         ((cDen : ℚ) *
           ((c1280_5 : ℚ) + (7 * (j : ℚ)) * (c1280_4 : ℚ) +
            (7 * (j : ℚ)) ^ 2 * (c1280_3 : ℚ) + (7 * (j : ℚ)) ^ 3 * (c1280_2 : ℚ) +
            (7 * (j : ℚ)) ^ 4 * (c1280_1 : ℚ) + (7 * (j : ℚ)) ^ 5) *
           ((10 * (j : ℚ)) ^ 2 + (c7_128 : ℚ)) ^ 2) := by
    simp only [fj, expDen, r, a, piLo, cNum, cDen, c1280_5, c1280_4, c1280_3, c1280_2, c1280_1,
      c7_128, Finset.sum_range_succ, Finset.range_zero, Finset.sum_empty, zero_add, Nat.factorial]
    push_cast
    field_simp
    ring
  have hdiv :
      ∀ N D : ℕ, 0 < D → (N : ℚ) / (D : ℚ) < (1 + N / D : ℕ) := by
    intro N D hD
    have hD_pos : (0 : ℚ) < D := Nat.cast_pos.mpr hD
    rw [div_lt_iff₀ hD_pos]
    have hmod : N = D * (N / D) + N % D := (Nat.div_add_mod N D).symm
    have hrem : N % D < D := Nat.mod_lt N hD
    have hq : (N : ℚ) < (D : ℚ) * (N / D : ℕ) + (D : ℚ) := by
      exact_mod_cast (by omega : N < D * (N / D) + D)
    push_cast
    linarith
  unfold trotterBinVal
  set aj : ℕ := 7 * j
  set E_num : ℕ := c1280_5 + aj * c1280_4 + aj ^ 2 * c1280_3 + aj ^ 3 * c1280_2 +
    aj ^ 4 * c1280_1 + aj ^ 5
  set R_num : ℕ := (10 * j) ^ 2 + c7_128
  set N : ℕ := cNum * (aj + 1280)
  set D : ℕ := cDen * E_num * R_num ^ 2
  have hE_pos : 0 < E_num := by
    simp only [E_num, c1280_5, c1280_4, c1280_3, c1280_2, c1280_1]; positivity
  have hR_pos : 0 < R_num := by simp only [R_num, c7_128]; positivity
  have hD_pos : 0 < D := by simp only [D, cDen]; positivity
  have hcast : (N : ℚ) / (D : ℚ) = fj * 10 ^ 9 := by
    rw [hfj_eq]
    simp only [N, D, E_num, R_num, aj]
    push_cast
    ring
  have hlt := hdiv N D hD_pos
  rw [hcast] at hlt
  rw [le_div_iff₀ hnum_pos]
  exact le_of_lt hlt

lemma taylorExp27_real_lt_exp {x : ℝ} (hx : 0 < x) :
    (∑ k ∈ Finset.range 28, (-x) ^ k / (Nat.factorial k : ℝ)) < Real.exp (-x) := by
  let P : ℕ → ℝ → ℝ := fun m t => ∑ k ∈ Finset.range (m + 1), (-t) ^ k / (Nat.factorial k : ℝ)
  let g : ℝ → ℝ := fun t => Real.exp t * P 27 t
  have hP_deriv : ∀ t : ℝ, ∀ n : ℕ,
      HasDerivAt (fun s => (-s) ^ n / (Nat.factorial n : ℝ))
        (if n = 0 then 0 else -((-t) ^ (n - 1) / (Nat.factorial (n - 1) : ℝ))) t := by
    intro t n
    cases n with
    | zero =>
      simp only [pow_zero, Nat.factorial_zero, Nat.cast_one, div_one, ↓reduceIte]
      exact hasDerivAt_const t 1
    | succ k =>
      simp only [Nat.succ_ne_zero, ↓reduceIte, Nat.add_sub_cancel]
      have h1 : HasDerivAt (fun s : ℝ => -s) (-1) t := (hasDerivAt_id t).neg
      have h2 : HasDerivAt (fun s : ℝ => (-s) ^ (k + 1)) ((k + 1 : ℝ) * (-t) ^ k * (-1)) t := by
        simpa using (HasDerivAt.fun_pow h1 (k + 1))
      have h3 : HasDerivAt (fun s : ℝ => (-s) ^ (k + 1) / (Nat.factorial (k + 1) : ℝ))
          (((k + 1 : ℝ) * (-t) ^ k * (-1)) / (Nat.factorial (k + 1) : ℝ)) t :=
        h2.div_const _
      have hfac : (Nat.factorial (k + 1) : ℝ) = (k + 1 : ℝ) * (Nat.factorial k : ℝ) := by
        rw [Nat.factorial_succ]; push_cast; ring
      have heq : (((k + 1 : ℝ) * (-t) ^ k * (-1)) / (Nat.factorial (k + 1) : ℝ)) =
          -((-t) ^ k / (Nat.factorial k : ℝ)) := by
        rw [hfac]
        have hk1 : (k + 1 : ℝ) ≠ 0 := by positivity
        field_simp [hk1]
      rwa [heq] at h3
  have hg_deriv : ∀ t : ℝ, HasDerivAt g (-Real.exp t * t ^ 27 / (Nat.factorial 27 : ℝ)) t := by
    intro t
    have hsum : HasDerivAt (P 27)
        (∑ k ∈ Finset.range 28,
          if k = 0 then 0 else -((-t) ^ (k - 1) / (Nat.factorial (k - 1) : ℝ))) t :=
      HasDerivAt.fun_sum (fun k _ => hP_deriv t k)
    have hsum_eq :
        (∑ k ∈ Finset.range 28,
          if k = 0 then 0 else -((-t) ^ (k - 1) / (Nat.factorial (k - 1) : ℝ))) =
        -P 26 t := by
      rw [Finset.sum_range_succ']
      simp only [↓reduceIte, add_zero, Nat.add_eq_zero_iff, one_ne_zero, and_false,
        Nat.add_sub_cancel, Finset.sum_neg_distrib, P]
    rw [hsum_eq] at hsum
    have hprod := (Real.hasDerivAt_exp t).mul hsum
    have hdiff : Real.exp t * (-P 26 t) + Real.exp t * P 27 t =
        -Real.exp t * t ^ 27 / (Nat.factorial 27 : ℝ) := by
      have hP27 : P 27 t = P 26 t + (-t) ^ 27 / (Nat.factorial 27 : ℝ) := by
        simp [P, Finset.sum_range_succ]
      rw [hP27]
      have hpow : (-t) ^ 27 = -(t ^ 27) := by ring
      rw [hpow]
      ring
    convert hprod using 1
    linarith [hdiff]
  have hanti : StrictAntiOn g (Set.Ici 0) := by
    apply strictAntiOn_of_deriv_neg (convex_Ici 0)
    · exact fun t _ => (hg_deriv t).continuousAt.continuousWithinAt
    · intro t ht
      rw [interior_Ici] at ht
      have hgt : 0 < t := ht
      have hderiv : deriv g t = -Real.exp t * t ^ 27 / (Nat.factorial 27 : ℝ) :=
        (hg_deriv t).deriv
      rw [hderiv]
      have hexp : 0 < Real.exp t := Real.exp_pos t
      have hfac : (0 : ℝ) < (Nat.factorial 27 : ℝ) := by positivity
      have hnum : 0 < Real.exp t * t ^ 27 := by positivity
      linarith [div_pos hnum hfac]
  have h0_mem : (0 : ℝ) ∈ Set.Ici 0 := by simp
  have hx_mem : x ∈ Set.Ici 0 := hx.le
  have hg_lt : g x < g 0 := hanti h0_mem hx_mem hx
  have hg0 : g 0 = 1 := by
    have hP0 : P 27 0 = 1 := by
      simp only [P]
      rw [Finset.sum_range_succ']
      simp [zero_pow (Nat.succ_ne_zero _)]
    simp [g, hP0, Real.exp_zero]
  rw [hg0] at hg_lt
  have hexp_pos : 0 < Real.exp x := Real.exp_pos x
  have hmul : P 27 x < 1 / Real.exp x := (lt_div_iff₀ hexp_pos).mpr (by simpa [g, mul_comm] using hg_lt)
  simpa [one_div, Real.exp_neg] using hmul

lemma trace_lower_taylor_gt :
    (312 / 1000 : ℚ) <
      taylorExp27 (7 / 5 * (1110 / 1000)) + taylorExp27 (7 / 5 * (2257 / 1000)) +
      taylorExp27 (7 / 5 * (3830 / 1000)) + taylorExp27 (7 / 5 * (2257 / 1000)) +
      taylorExp27 (7 / 5 * (3386 / 1000)) + taylorExp27 (7 / 5 * (4232 / 1000)) := by
  unfold taylorExp27
  norm_num [Finset.sum_range_succ]

theorem trace_certificate_gap :
    (312 / 1000 : ℝ) <
      Real.exp (-(7 / 5 : ℝ) * (1110 / 1000)) + Real.exp (-(7 / 5 : ℝ) * (2257 / 1000)) +
      Real.exp (-(7 / 5 : ℝ) * (3830 / 1000)) + Real.exp (-(7 / 5 : ℝ) * (2257 / 1000)) +
      Real.exp (-(7 / 5 : ℝ) * (3386 / 1000)) + Real.exp (-(7 / 5 : ℝ) * (4232 / 1000)) ∧
    (((∑ j ∈ Finset.range 1280, trotterBinVal j : ℕ) : ℝ) / (128 * 10 ^ 9) +
      2 * ((7 / 10 : ℝ) / (314 / 100)) ^ 2 * (1 / 200 + 1 / (3000 * (7 / 10)))) < 311 / 1000 := by
  refine ⟨?_, ?_⟩
  · have hq : ((312 / 1000 : ℚ) : ℝ) <
        ((taylorExp27 (7 / 5 * (1110 / 1000)) + taylorExp27 (7 / 5 * (2257 / 1000)) +
          taylorExp27 (7 / 5 * (3830 / 1000)) + taylorExp27 (7 / 5 * (2257 / 1000)) +
          taylorExp27 (7 / 5 * (3386 / 1000)) + taylorExp27 (7 / 5 * (4232 / 1000)) : ℚ) : ℝ) :=
      Rat.cast_lt.mpr trace_lower_taylor_gt
    have h1 := taylorExp27_real_lt_exp (x := (7 / 5 : ℝ) * (1110 / 1000)) (by norm_num)
    have h2 := taylorExp27_real_lt_exp (x := (7 / 5 : ℝ) * (2257 / 1000)) (by norm_num)
    have h3 := taylorExp27_real_lt_exp (x := (7 / 5 : ℝ) * (3830 / 1000)) (by norm_num)
    have h4 := taylorExp27_real_lt_exp (x := (7 / 5 : ℝ) * (3386 / 1000)) (by norm_num)
    have h5 := taylorExp27_real_lt_exp (x := (7 / 5 : ℝ) * (4232 / 1000)) (by norm_num)
    push_cast at hq
    simp only [taylorExp27] at hq
    push_cast at hq
    have he1 : -(7 / 5 : ℝ) * (1110 / 1000) = -((7 / 5 : ℝ) * (1110 / 1000)) := by ring
    have he2 : -(7 / 5 : ℝ) * (2257 / 1000) = -((7 / 5 : ℝ) * (2257 / 1000)) := by ring
    have he3 : -(7 / 5 : ℝ) * (3830 / 1000) = -((7 / 5 : ℝ) * (3830 / 1000)) := by ring
    have he4 : -(7 / 5 : ℝ) * (3386 / 1000) = -((7 / 5 : ℝ) * (3386 / 1000)) := by ring
    have he5 : -(7 / 5 : ℝ) * (4232 / 1000) = -((7 / 5 : ℝ) * (4232 / 1000)) := by ring
    rw [he1, he2, he3, he4, he5]
    linarith
  · rw [trotterSum_range_exact]
    norm_num

end CauchyTailReversal
