import Mathlib.RepresentationTheory.Character
import Mathlib.GroupTheory.PGroup
import Mathlib.Basic.Complex.Basic

def wishpool_target_prop : Prop :=
  ∀ (p : ℕ), p.Prime → Odd p →
    ∀ (P : Type*) [Group P] [Finite P], IsPGroup p P →
      ∀ (V : Type*) [AddCommGroup V] [Module ℂ V] [FiniteDimensional ℂ V]
        (ρ : Representation ℂ P V), ρ.IsIrreducible →
        ∀ x : P, ρ.character x ≠ 0 →
          orderOf x * (Module.finrank ℂ V) ^ 2 ∣ Nat.card P