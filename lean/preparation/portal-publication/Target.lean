import Mathlib

open scoped BigOperators

def wishpool_target_prop : Prop :=
  ∀ n : ℕ,
    let isPartition (p : Fin n → ℕ) : Prop :=
      ∑ s : Fin n, (s.val + 1) * p s = n
    let combines (r : ℕ) (p : Fin n → ℕ) (v : Fin r → Fin n → ℕ)
        (w : Fin r → ℝ) : Prop :=
      (∑ i, w i = 1) ∧ ∀ s, (p s : ℝ) = ∑ i, w i * (v i s : ℝ)
    let represents (r : ℕ) (p : Fin n → ℕ) (v : Fin r → Fin n → ℕ)
        (w : Fin r → ℝ) : Prop :=
      Function.Injective v ∧ (∀ i, isPartition (v i)) ∧ (∀ i, v i ≠ p) ∧
        (∀ i, 0 < w i) ∧ combines r p v w
    let exactIndexFive (p : Fin n → ℕ) : Prop :=
      (∃ (v : Fin 5 → Fin n → ℕ) (w : Fin 5 → ℝ), represents 5 p v w) ∧
        ∀ (r : ℕ) (v : Fin r → Fin n → ℕ) (w : Fin r → ℝ),
          represents r p v w → 5 ≤ r
    let inSimplex (v : Fin 5 → Fin n → ℕ) (p : Fin n → ℕ) : Prop :=
      ∃ w : Fin 5 → ℝ, (∀ i, 0 ≤ w i) ∧ combines 5 p v w
    let inInterior (v : Fin 5 → Fin n → ℕ) (p : Fin n → ℕ) : Prop :=
      ∃ w : Fin 5 → ℝ, (∀ i, 0 < w i) ∧ combines 5 p v w
    let independent (v : Fin 5 → Fin n → ℕ) : Prop :=
      AffineIndependent ℝ (fun i s => (v i s : ℝ))
    let extraBoundary (v : Fin 5 → Fin n → ℕ) (p : Fin n → ℕ) : Prop :=
      isPartition p ∧ inSimplex v p ∧ ¬ inInterior v p ∧ p ∉ Set.range v
    let clean (v : Fin 5 → Fin n → ℕ) (p : Fin n → ℕ) : Prop :=
      independent v ∧ inInterior v p ∧
        ∀ q : Fin n → ℕ, isPartition q → inSimplex v q → q = p ∨ q ∈ Set.range v
    let weights : Fin 5 → ℝ := ![7/21, 5/21, 4/21, 4/21, 1/21]
    ∀ (p : Fin n → ℕ) (v : Fin 5 → Fin n → ℕ),
      0 < n → isPartition p → exactIndexFive p → independent v →
      (∃ σ : Equiv.Perm (Fin 5), represents 5 p v (weights ∘ σ)) →
      (∀ q : Fin n → ℕ, isPartition q → inInterior v q → q = p) →
      ∃ (q : Fin n → ℕ) (j : Fin 5), extraBoundary v q ∧ clean (Function.update v j q) p
