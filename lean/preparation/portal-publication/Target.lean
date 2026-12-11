import Mathlib

def wishpool_target_prop : Prop :=
  ∀ n : ℕ, 34 < n →
    let missingCount := fun p : Nat.Partition n =>
      ((Finset.Ico 1 (p.parts.toFinset.sup id)).filter
        (fun j => j ∉ p.parts.toFinset)).card
    let partitions : Finset (Nat.Partition n) := Finset.univ
    (partitions.filter (fun p => missingCount p % 2 = 1)).card <
      (partitions.filter (fun p => missingCount p % 2 = 0)).card
