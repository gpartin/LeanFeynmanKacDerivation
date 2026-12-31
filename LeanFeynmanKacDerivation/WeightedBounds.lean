import LeanFeynmanKacDerivation.TotalMass

/-! # Uniform potential-range bounds for general positive payoffs -/

open Matrix

namespace C19FeynmanKac

noncomputable section

/-- A payoff lying between two nonnegative constants stays between the
corresponding exponential survival envelopes for the actual spatial
potential range. This is stronger than the unit-payoff survival theorem. -/
theorem killedKernel_payoff_range (L : ℕ) [NeZero L]
    (V f : Site L → ℝ) {rate t lo hi a b : ℝ}
    (hrate : 0 < rate) (ht : 0 ≤ t)
    (hlo0 : 0 ≤ lo) (hlo : ∀ x, lo ≤ V x) (hhi : ∀ x, V x ≤ hi)
    (hV : ∀ x, 24 / 19 + V x ≤ rate)
    (hhiRate : 24 / 19 + hi ≤ rate)
    (ha : 0 ≤ a) (hb : 0 ≤ b)
    (hflo : ∀ x, a ≤ f x) (hfhi : ∀ x, f x ≤ b)
    (x : Site L) :
    a * Real.exp (-t * hi) ≤ (killedKernel L V t *ᵥ f) x ∧
      (killedKernel L V t *ᵥ f) x ≤ b * Real.exp (-t * lo) := by
  have hV0 (z : Site L) : 0 ≤ V z := hlo0.trans (hlo z)
  have hkpos (y : Site L) :=
    killedKernel_nonneg L V hrate ht hV0 hV x y
  have hrow := killedKernel_row_mass_sandwich L V
    hrate ht hlo hhi hV hhiRate x
  have hpointlo : a * (∑ y, killedKernel L V t x y) ≤
      (killedKernel L V t *ᵥ f) x := by
    change a * (∑ y, killedKernel L V t x y) ≤
      ∑ y, killedKernel L V t x y * f y
    rw [Finset.mul_sum]
    apply Finset.sum_le_sum
    intro y _
    rw [mul_comm a]
    exact mul_le_mul_of_nonneg_left (hflo y) (hkpos y)
  have hpointhi : (killedKernel L V t *ᵥ f) x ≤
      b * (∑ y, killedKernel L V t x y) := by
    change (∑ y, killedKernel L V t x y * f y) ≤
      b * (∑ y, killedKernel L V t x y)
    rw [Finset.mul_sum]
    apply Finset.sum_le_sum
    intro y _
    rw [mul_comm b]
    exact mul_le_mul_of_nonneg_left (hfhi y) (hkpos y)
  exact ⟨(mul_le_mul_of_nonneg_left hrow.1 ha).trans hpointlo,
    hpointhi.trans (mul_le_mul_of_nonneg_left hrow.2 hb)⟩

/-- For an arbitrary nonnegative payoff, the total surviving amount is
between the two exponential rates set by the actual potential range. -/
theorem killedKernel_total_range (L : ℕ) [NeZero L]
    (V f : Site L → ℝ) {rate t lo hi : ℝ}
    (hrate : 0 < rate) (ht : 0 ≤ t)
    (hlo : ∀ x, lo ≤ V x) (hhi : ∀ x, V x ≤ hi)
    (hV : ∀ x, 24 / 19 + V x ≤ rate)
    (hhiRate : 24 / 19 + hi ≤ rate)
    (hf : ∀ x, 0 ≤ f x) :
    Real.exp (-t * hi) * (∑ x, f x) ≤
      (∑ x, (killedKernel L V t *ᵥ f) x) ∧
      (∑ x, (killedKernel L V t *ᵥ f) x) ≤
        Real.exp (-t * lo) * (∑ x, f x) := by
  rw [killedKernel_total_duality]
  have hcol (y : Site L) :
      Real.exp (-t * hi) ≤ ∑ x, killedKernel L V t x y ∧
      (∑ x, killedKernel L V t x y) ≤ Real.exp (-t * lo) := by
    rw [killedKernel_column_row]
    exact killedKernel_row_mass_sandwich L V
      hrate ht hlo hhi hV hhiRate y
  constructor
  · rw [Finset.mul_sum]
    apply Finset.sum_le_sum
    intro y _
    exact mul_le_mul_of_nonneg_right (hcol y).1 (hf y)
  · rw [Finset.mul_sum]
    apply Finset.sum_le_sum
    intro y _
    exact mul_le_mul_of_nonneg_right (hcol y).2 (hf y)

end
end C19FeynmanKac
