import Mathlib

open scoped BigOperators

/-- The exceptional Vidinli product, using zero-based coordinates for Definition 5.1. -/
def vidinliProduct (a b : Fin 7 → ℝ) : Fin 7 → ℝ := fun i =>
  if i = 0 then
    a 0 * b 0 - ∑ j ∈ Finset.Ioi (0 : Fin 7), a j * b j +
      (a 1 * b 2 - a 2 * b 1) + (a 3 * b 4 - a 4 * b 3) + (a 5 * b 6 - a 6 * b 5)
  else a 0 * b i + b 0 * a i

/-- The real octonion product in signed Cayley–Dickson coordinates.
Coordinate zero is the real part. -/
def realOctonionProduct (x y : Fin 8 → ℝ) : Fin 8 → ℝ := fun i => (![
    x 0 * y 0 - x 1 * y 1 - x 2 * y 2 - x 3 * y 3 -
      x 4 * y 4 - x 5 * y 5 - x 6 * y 6 - x 7 * y 7,
    x 0 * y 1 + x 1 * y 0 + x 2 * y 3 - x 3 * y 2 +
      x 4 * y 5 - x 5 * y 4 - x 6 * y 7 + x 7 * y 6,
    x 0 * y 2 - x 1 * y 3 + x 2 * y 0 + x 3 * y 1 +
      x 4 * y 6 + x 5 * y 7 - x 6 * y 4 - x 7 * y 5,
    x 0 * y 3 + x 1 * y 2 - x 2 * y 1 + x 3 * y 0 +
      x 4 * y 7 - x 5 * y 6 + x 6 * y 5 - x 7 * y 4,
    x 0 * y 4 - x 1 * y 5 - x 2 * y 6 - x 3 * y 7 +
      x 4 * y 0 + x 5 * y 1 + x 6 * y 2 + x 7 * y 3,
    x 0 * y 5 + x 1 * y 4 - x 2 * y 7 + x 3 * y 6 -
      x 4 * y 1 + x 5 * y 0 - x 6 * y 3 + x 7 * y 2,
    x 0 * y 6 + x 1 * y 7 + x 2 * y 4 - x 3 * y 5 -
      x 4 * y 2 + x 5 * y 3 + x 6 * y 0 - x 7 * y 1,
    x 0 * y 7 - x 1 * y 6 + x 2 * y 5 + x 3 * y 4 -
      x 4 * y 3 - x 5 * y 2 + x 6 * y 1 + x 7 * y 0]) i

/-- The affirmative assertion in the octonion clause of Remark 5.9. -/
def wishpool_target_prop : Prop :=
  ∃ (ν : (Fin 7 → ℝ) →ₗ[ℝ] (Fin 8 → ℝ)) (π : (Fin 8 → ℝ) →ₗ[ℝ] (Fin 7 → ℝ)),
    ∀ a b, vidinliProduct a b = π (realOctonionProduct (ν a) (ν b))
