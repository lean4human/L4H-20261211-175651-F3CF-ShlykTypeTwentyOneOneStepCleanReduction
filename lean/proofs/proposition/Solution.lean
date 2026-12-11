-- trureturing-ref: 5f1bb01d92f79c036c93b564d2a7931573620ef4
import Target
import D5.S3.Combinatorics.Partitions.ShlykCleanReduction.OneStepReduction

open scoped BigOperators
open D5.S3.Combinatorics.Partitions.ShlykCleanReduction

private theorem combines_iff {n r : ℕ} {p : Fin n → ℕ} {v : Fin r → Fin n → ℕ}
    {w : Fin r → ℝ} :
    OneStepReduction.Combines p v w ↔
      (∑ i, w i = 1) ∧ ∀ s, (p s : ℝ) = ∑ i, w i * (v i s : ℝ) := by
  constructor
  · intro h
    exact ⟨h.normalized, h.coordinate⟩
  · intro h
    exact ⟨h.1, h.2⟩

private theorem representation_iff {n r : ℕ} {p : Fin n → ℕ} {v : Fin r → Fin n → ℕ}
    {w : Fin r → ℝ} :
    OneStepReduction.Representation p v w ↔
      Function.Injective v ∧ (∀ i, OneStepReduction.IsPartition (v i)) ∧ (∀ i, v i ≠ p) ∧
        (∀ i, 0 < w i) ∧ OneStepReduction.Combines p v w := by
  constructor
  · intro h
    exact ⟨h.distinct, h.partition, h.other, h.positive, h.combines⟩
  · rintro ⟨hDistinct, hPartition, hOther, hPositive, hCombines⟩
    exact ⟨hDistinct, hPartition, hOther, hPositive, hCombines⟩

theorem wishpool_disproof : ¬ wishpool_target_prop := by
  have h := OneStepReduction.result
  simp only [OneStepReduction.claim, OneStepReduction.ExactIndex, OneStepReduction.Clean,
    OneStepReduction.ExtraBoundaryPoint, OneStepReduction.InSimplexInterior,
    OneStepReduction.InSimplex, representation_iff, combines_iff, OneStepReduction.IsPartition,
    OneStepReduction.realVector] at h
  simp only [wishpool_target_prop]
  exact h
