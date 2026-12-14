import Mathlib

def wishpool_target_prop : Prop := (
let sameAcrossWord (n : ℕ) (black : Finset (Fin n × Fin n))
    (p q : Fin n × Fin n) : Prop :=
  p.1 = q.1 ∧
    (∀ j : Fin n, min p.2 q.2 ≤ j → j ≤ max p.2 q.2 → (p.1, j) ∉ black)
let sameDownWord (n : ℕ) (black : Finset (Fin n × Fin n))
    (p q : Fin n × Fin n) : Prop :=
  p.2 = q.2 ∧
    (∀ i : Fin n, min p.1 q.1 ≤ i → i ≤ max p.1 q.1 → (i, p.2) ∉ black)
let complete (n : ℕ) (black rooks : Finset (Fin n × Fin n)) : Prop :=
  (∀ r ∈ rooks, r ∉ black) ∧
    (∀ p : Fin n × Fin n, p ∉ black →
      ∃! r : Fin n × Fin n, r ∈ rooks ∧ sameAcrossWord n black p r) ∧
    (∀ p : Fin n × Fin n, p ∉ black →
      ∃! r : Fin n × Fin n, r ∈ rooks ∧ sameDownWord n black p r)
let rookCount (n : ℕ) (black : Finset (Fin n × Fin n)) : ℕ := by
  classical
  exact ((Finset.univ : Finset (Fin n × Fin n)).powerset.filter (complete n black)).card
let hasDensity (κ : ℚ) (n : ℕ) (black : Finset (Fin n × Fin n)) : Prop :=
  (black.card : ℚ) = κ * (n : ℚ)^2
let isMaximum (κ : ℚ) (n m : ℕ) : Prop :=
  (∃ black : Finset (Fin n × Fin n), hasDensity κ n black ∧ rookCount n black = m) ∧
    (∀ black : Finset (Fin n × Fin n), hasDensity κ n black → rookCount n black ≤ m)
∀ κ : ℚ, 0 ≤ κ → κ ≤ 1 →
  ∃ L : ℝ, ∀ ε : ℝ, 0 < ε →
    ∃ N : ℕ, ∀ n : ℕ, N ≤ n → 0 < n →
      (∃ b : ℕ, b ≤ n^2 ∧ (b : ℚ) = κ * (n : ℚ)^2) →
      ∃ m : ℕ, 0 < m ∧ isMaximum κ n m ∧
        |Real.log (m : ℝ) / (n : ℝ)^2 - L| < ε

)
