import Mathlib.Data.Nat.Prime.Defs

def lowerTwinTriangularRepresentation (p : Nat) : Prop :=
  ∃ k q : Nat, 1 ≤ k ∧ Nat.Prime q ∧ Nat.Prime (q + 2) ∧ p = k * (k + 1) + q

def listedLowerTwinExceptions : List Nat :=
  [739, 907, 1579, 2851, 3607, 4153, 6073, 7789, 10663, 12637, 18451, 46807]

def wishpool_target_prop : Prop :=
  ∀ p : Nat, p < 1000000000 → ((Nat.Prime p ∧ p % 6 = 1 ∧ ¬ lowerTwinTriangularRepresentation p) ↔
    p ∈ listedLowerTwinExceptions)
