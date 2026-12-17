import Mathlib

theorem pairwise_determinant_zero_on_line
    {K : Type*} [Field K] (S : Set (K × K))
    (hdet : ∀ x ∈ S, ∀ y ∈ S, x.1 * y.2 = x.2 * y.1) :
    ∃ v : K × K, v ≠ 0 ∧ ∀ x ∈ S, ∃ t : K, x = t • v := by
  classical
  by_cases h : ∃ v ∈ S, v ≠ 0
  · obtain ⟨v, hv, hv0⟩ := h
    refine ⟨v, hv0, fun x hx => ?_⟩
    have hcross := hdet x hx v hv
    by_cases hleft : v.1 = 0
    · have hright : v.2 ≠ 0 := by
        intro heq
        apply hv0
        exact Prod.ext hleft heq
      refine ⟨x.2 / v.2, Prod.ext ?_ ?_⟩
      · simp [hleft] at hcross
        simpa [hleft] using hcross.resolve_right hright
      · simpa using (div_mul_cancel₀ x.2 hright).symm
    · refine ⟨x.1 / v.1, Prod.ext ?_ ?_⟩
      · simpa using (div_mul_cancel₀ x.1 hleft).symm
      · change x.2 = x.1 / v.1 * v.2
        field_simp
        exact hcross.symm
  · push Not at h
    exact ⟨(1, 0), by simp, fun x hx => ⟨0, by simp [h x hx]⟩⟩

#print axioms pairwise_determinant_zero_on_line
