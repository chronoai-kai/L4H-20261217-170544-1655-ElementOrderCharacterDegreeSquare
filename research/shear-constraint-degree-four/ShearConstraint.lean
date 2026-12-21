import Mathlib

namespace Wilde

variable {F : Type*} [Field F]

def shear (t : F) : Matrix (Fin 2) (Fin 2) F := !![1, 0; t, 1]

private theorem first_entry (M : Matrix (Fin 2) (Fin 2) F) (t : F) :
    (shear t * M * shear (-t)) 0 0 = M 0 0 - M 0 1 * t := by
  simp [shear, Matrix.mul_apply, Matrix.vecMul, dotProduct, Fin.sum_univ_two]
  ring

private theorem second_entry (M : Matrix (Fin 2) (Fin 2) F) (t : F) :
    (shear t * M * shear (-t)) 1 0 =
      M 1 0 + (M 0 0 - M 1 1) * t - M 0 1 * t ^ 2 := by
  simp [shear, Matrix.mul_apply, Matrix.vecMul, dotProduct, Fin.sum_univ_two]
  ring

theorem shear_constraint_iff (two_ne_zero : (2 : F) ≠ 0)
    (M : Matrix (Fin 2) (Fin 2) F) (k : F) :
    (∀ t : F, (shear t * M * shear (-t)) 1 0 = k * (shear t * M * shear (-t)) 0 0) ↔
      ∃ a : F, M = a • shear k := by
  constructor
  · intro onLine
    have eqn (t : F) :
        M 1 0 + (M 0 0 - M 1 1) * t - M 0 1 * t ^ 2 =
          k * (M 0 0 - M 0 1 * t) := by
      simpa only [first_entry, second_entry] using onLine t
    have entry10 : M 1 0 = k * M 0 0 := by simpa using eqn 0
    have entry01 : M 0 1 = 0 := by
      have h : (2 : F) * M 0 1 = 0 := by
        linear_combination 2 * entry10 - eqn 1 - eqn (-1)
      exact (mul_eq_zero.mp h).resolve_left two_ne_zero
    have entry11 : M 1 1 = M 0 0 := by
      have one := eqn 1
      rw [entry01] at one
      linear_combination entry10 - one
    refine ⟨M 0 0, ?_⟩
    ext i j
    fin_cases i <;> fin_cases j <;> simp [shear, entry01, entry10, entry11, mul_comm]
  · rintro ⟨a, rfl⟩ t
    rw [first_entry, second_entry]
    simp [shear, mul_comm]

theorem det_of_shear_constraint (two_ne_zero : (2 : F) ≠ 0)
    (M : Matrix (Fin 2) (Fin 2) F) (k : F)
    (onLine : ∀ t : F, (shear t * M * shear (-t)) 1 0 =
      k * (shear t * M * shear (-t)) 0 0) : M.det = M 0 0 ^ 2 := by
  obtain ⟨a, rfl⟩ := (shear_constraint_iff two_ne_zero M k).mp onLine
  simp [shear, Matrix.det_fin_two, pow_two]

end Wilde

#print axioms Wilde.shear_constraint_iff
#print axioms Wilde.det_of_shear_constraint
