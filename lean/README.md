# Lean 4 Verification (`CauchyTailReversal`)

Lean 4 project on Mathlib `v4.36.0` (`leanprover/lean4:v4.36.0`) certifying the finite algebraic, rational, and integral-positivity ingredients of the parity certificate and tail-reversal lift for `|p| + |x|`.

## Modules

- `CauchyTailReversal/ChallengeDefs.lean`: shared definitions (`ritzQuad`, `trotterBinVal`, `sumStep`, `sumBlocks`, `trotterUpperSum`, `taylorExp27`).
- `CauchyTailReversal/RitzSandwich.lean`: explicit unit witness `(12/sqrt(145), 1/sqrt(145))` for `e_1 < 1.110`, complete-the-square upper bound `e_3 < 3.830` over all unit vectors, and odd diagonal bounds `(4, 6, 15/2)/sqrt(pi)`.
- `CauchyTailReversal/TraceCertificate.lean`: kernel proof of the 1280-bin integer sum `39629154722`, rational majorization, derivative proof of `P_27(x) < exp(-x)` for all `x > 0`, and strict trace gap `0.312 < Tr_lo`, `Tr_hi < 0.311`.
- `CauchyTailReversal/TailLift.lean`: pointwise tail negativity `u(r)^2 / lam_2 - g(r)^2 / lam_1 < 0` for `r > max(R_0, C/c)` and integral negativity lift on `[R, R+1]`.
- `Challenge.lean`: compact (`80`-line) statement-only audit file verified by `lean-challenge-check`.
- `AxiomsCheck.lean`: `#print axioms` audit across all 9 public theorems.

## Build and check

```bash
cd lean
lake exe cache get
lake build
lake env lean AxiomsCheck.lean
for m in ChallengeDefs RitzSandwich TraceCertificate TailLift CauchyTailReversal; do
  lake env leanchecker CauchyTailReversal.$m || lake env leanchecker $m
done
```
