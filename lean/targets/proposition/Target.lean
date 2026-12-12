import Mathlib

def wishpool_target_prop : Prop := (
let gap : ℕ → ℕ := fun n => Nat.nth Nat.Prime (n + 1) - Nat.nth Nat.Prime n
  let frequency : Set ℕ → ℕ → ℝ := fun S N =>
    ((S ∩ Set.Iio N).ncard : ℝ) / (N : ℝ)
  Filter.Tendsto (frequency {n : ℕ | gap n ≤ gap (n + 1)}) Filter.atTop (nhds (1 / 2 : ℝ)) ∧
  Filter.Tendsto (frequency {n : ℕ | gap (n + 1) ≤ gap n}) Filter.atTop (nhds (1 / 2 : ℝ))
)
