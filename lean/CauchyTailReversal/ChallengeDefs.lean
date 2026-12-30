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

def sumStep (lo : ℕ) : ℕ → ℕ
  | 0 => 0
  | n + 1 => trotterBinVal lo + sumStep (lo + 1) n

def sumBlocks (lo : ℕ) : ℕ → ℕ
  | 0 => 0
  | b + 1 => sumStep lo 80 + sumBlocks (lo + 80) b

def trotterUpperSum : ℕ := sumBlocks 0 16

def taylorExp27 (x : ℚ) : ℚ :=
  ∑ k ∈ Finset.range 28, (-x) ^ k / (Nat.factorial k : ℚ)

end CauchyTailReversal
