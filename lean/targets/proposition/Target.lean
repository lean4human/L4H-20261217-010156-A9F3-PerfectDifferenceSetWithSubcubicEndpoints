import Mathlib

def IsPositivePerfectDifferenceSet (A : Set ℕ) : Prop :=
  0 ∉ A ∧
    ∀ n : ℕ, 0 < n →
      ∃! p : ℕ × ℕ, p.1 ∈ A ∧ p.2 ∈ A ∧ p.1 = p.2 + n

def wishpool_target_prop : Prop :=
  ∃ A : Set ℕ, IsPositivePerfectDifferenceSet A ∧
    ∀ ε : ℝ, 0 < ε →
      ∃ N : ℕ, 0 < N ∧
        ∀ n : ℕ, N ≤ n →
          ∀ a b : ℕ, a ∈ A → b ∈ A → a = b + n →
            (b : ℝ) < ε * (n : ℝ) ^ 3
