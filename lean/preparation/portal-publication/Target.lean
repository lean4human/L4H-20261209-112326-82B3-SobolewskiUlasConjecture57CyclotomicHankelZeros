import Mathlib.Data.Complex.Basic
import Mathlib.LinearAlgebra.Matrix.Determinant.Basic
import Mathlib.RingTheory.RootsOfUnity.PrimitiveRoots

/-- The binary digits of `u` weighted by powers of `t`, starting at the least significant digit. -/
def SobolewskiUlasConjecture57.weightedDigitSum (u : ℕ) (t : ℂ) : ℂ :=
  ((Nat.digits 2 u).mapIdx fun j e => (e : ℂ) * t ^ j).sum

/-- The order-`n` Hankel determinant of the weighted binary digit sums. -/
noncomputable def SobolewskiUlasConjecture57.hankelDet (n : ℕ) (t : ℂ) : ℂ :=
  (Matrix.of fun i j : Fin n => weightedDigitSum (i.val + j.val) t).det

/-- The radius in Theorem 5.4, using the remainder in `{1, …, d}` for `ℓ ≥ d + 1`. -/
def SobolewskiUlasConjecture57.zeroRadius (d ℓ : ℕ) : ℤ :=
  let r := (ℓ - 1) % d + 1
  let q := (ℓ - r) / d
  (2 : ℤ) ^ r * (2 ^ (q * d) - 1) / (2 ^ d - 1) - if r < d then 2 else 1

/-- Membership of the positive integer `n` in the half-open intervals defining `A_d`. -/
def SobolewskiUlasConjecture57.inZeroSet (d n : ℕ) : Prop :=
  0 < n ∧ ∃ ℓ s : ℕ, d + 1 ≤ ℓ ∧ Odd s ∧
    (2 : ℤ) ^ ℓ * s - zeroRadius d ℓ - 1 < n ∧ (n : ℤ) ≤ 2 ^ ℓ * s + zeroRadius d ℓ + 1

/-- Sobolewski–Ulas, arXiv:2607.09376v1, §5.1, Conjecture 5.7. -/
def wishpool_target_prop : Prop :=
  ∀ d : ℕ, 2 ≤ d → ∀ ζ : ℂ, IsPrimitiveRoot ζ d → ∀ n : ℕ, 2 ≤ n →
    (SobolewskiUlasConjecture57.hankelDet n (2 * ζ) = 0 ↔
      SobolewskiUlasConjecture57.inZeroSet d n)
