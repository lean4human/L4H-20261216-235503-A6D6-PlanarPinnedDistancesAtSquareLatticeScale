import Mathlib

open scoped Classical

def wishpool_target_prop : Prop :=
  let Plane := EuclideanSpace ℝ (Fin 2)
  let pinnedCount (A : Finset Plane) (x : Plane) : ℕ :=
    ((A.erase x).image (fun y => dist x y)).card
  ∃ c : ℝ, 0 < c ∧ ∃ N : ℕ, 2 ≤ N ∧
    ∀ A : Finset Plane, N ≤ A.card →
      ∃ x ∈ A,
        c * (A.card : ℝ) / Real.sqrt (Real.log (A.card : ℝ)) ≤ (pinnedCount A x : ℝ)
