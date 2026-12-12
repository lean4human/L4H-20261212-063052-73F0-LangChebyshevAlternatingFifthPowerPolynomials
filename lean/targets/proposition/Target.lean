import Mathlib

open scoped BigOperators
open Finset Polynomial

def wishpool_target_prop : Prop :=
  ∀ (n : ℕ), 0 < n →
    let toFraction : ℤ[X] →+* FractionRing ℤ[X] := algebraMap ℤ[X] (FractionRing ℤ[X])
    let x := toFraction X
    let z := (-1) ^ n * toFraction (Chebyshev.S ℤ (2 * (n : ℤ)))
    let p := (1 - z) / x ^ 2
    let f := (x ^ 2 - 3) * (x ^ 4 - 5 * x ^ 2 + 5)
    let total := ∑ k ∈ range (n + 1),
      (-1) ^ k * (toFraction (Chebyshev.S ℤ (2 * (k : ℤ) - 1)) / x) ^ 5
    p ≠ 0 ∧ ∃ H h : ℤ[X],
      H.natDegree = 3 * n ∧ h.natDegree = 3 * n ∧ h.eval (-1) = -14 ∧
      toFraction (H.comp (X ^ 2)) = f * total / p ^ 2 ∧
      toFraction (h.comp (X ^ 2)) = f * total / p ^ 2 + 3 * z - 8 * z ^ 2 - 4 * z ^ 3
