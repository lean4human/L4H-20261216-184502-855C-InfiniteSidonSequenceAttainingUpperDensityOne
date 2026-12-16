import Mathlib

/-- Erdős's printed B₂ convention: distinct subsets of at most two terms
have distinct sums. -/
def Erdos329IsBTwo (A : Set ℕ) : Prop :=
  Set.InjOn (fun s : Finset ℕ => s.sum (fun a => a))
    {s : Finset ℕ | (s : Set ℕ) ⊆ A ∧ s.card ≤ 2}

/-- Attainment of the normalized counting limsup by one infinite B₂ sequence. -/
def wishpool_target_prop : Prop :=
  ∃ A : Set ℕ, A.Infinite ∧ 0 ∉ A ∧ Erdos329IsBTwo A ∧
    Filter.limsup
      (fun n : ℕ => ((A ∩ Set.Ico 1 n).ncard : ℝ) / Real.sqrt (n : ℝ))
      Filter.atTop = 1
