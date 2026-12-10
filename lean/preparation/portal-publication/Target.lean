import Mathlib

/-- Count partitions whose parts avoid the forbidden sizes and have a strict
majority of parts of the specified parity. Parity 0 is even and parity 1 is odd. -/
noncomputable def banerjee603MajorityCount (parity : ℕ) (forbidden : Finset ℕ)
    (n : ℕ) : ℕ :=
  Nat.card {p : Nat.Partition n //
    (∀ a ∈ p.parts, a ∉ forbidden) ∧
    (p.parts.filter (fun a => a % 2 ≠ parity)).card <
      (p.parts.filter (fun a => a % 2 = parity)).card}

/-- A common cutoff requires both strict inequalities at every weight above it. -/
def banerjee603Cutoffs (k : ℕ) : Set ℕ :=
  {N | ∀ n : ℕ, N < n →
    banerjee603MajorityCount 0 {k} n < banerjee603MajorityCount 1 {k} n ∧
    banerjee603MajorityCount 1 {1, k} n < banerjee603MajorityCount 0 {1, k} n}

/-- Problem 6.3 and the eventual value of the least common cutoff. -/
def wishpool_target_prop : Prop :=
  (∀ k : ℕ, 2 < k → (banerjee603Cutoffs k).Nonempty) ∧
  (∃ K : ℕ, 2 < K ∧ ∀ k : ℕ, K ≤ k → IsLeast (banerjee603Cutoffs k) 7)
