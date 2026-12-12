import Mathlib

def wishpool_target_prop : Prop :=
  let f (j : ℕ) : ℕ := Nat.fib (j + 1)
  let isPartition (n : ℕ) (s : Finset ℕ) : Prop :=
    (∀ j ∈ s, 1 ≤ j) ∧ Finset.sum s f = n
  let partitionCount (n : ℕ) : ℕ :=
    Nat.card {s : Finset ℕ // isPartition n s}
  let isSimpleZeckendorf (n : ℕ) : Prop :=
    ∃ s : Finset ℕ, isPartition n s ∧
      (∀ a ∈ s, ∀ b ∈ s, a < b → a + 2 ≤ b) ∧
      (∀ a ∈ s, ∀ b ∈ s, a % 2 = b % 2)
  let isFPrimitive (k : ℕ) : Prop :=
    1 < k ∧ ∃ n : ℕ, 0 < n ∧ partitionCount n = k ∧
      (∀ m : ℕ, 0 < m → partitionCount m = k → n ≤ m) ∧
      isSimpleZeckendorf n
  ∀ i : ℕ, 1 ≤ i → isFPrimitive (f i + f (i + 3) + f (i + 5))
