import Mathlib

open scoped BigOperators

def binaryWordFitSquaredError (n : ℕ) (b : ℕ → ℚ) (intercept slope : ℚ) : ℚ :=
  ∑ i ∈ Finset.range n, (b i - intercept - slope * (i + 1)) ^ 2

def wishpool_target_prop : Prop :=
  ∀ (n : ℕ) (b : ℕ → ℚ), 0 < n →
    (∀ i ∈ Finset.range n, b i = 0 ∨ b i = 1) →
      ((∃ intercept₀ : ℚ, ∀ intercept slope : ℚ,
          binaryWordFitSquaredError n b intercept₀ 0 ≤
            binaryWordFitSquaredError n b intercept slope) ↔
        2 * (∑ i ∈ Finset.range n, ((i : ℚ) + 1) * b i) =
          ((n : ℚ) + 1) * (∑ i ∈ Finset.range n, b i))
