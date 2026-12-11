import Mathlib

-- Substitution and factorization definitions follow the published Fibonacci
-- factor limsup target and the TrureTuring palindrome factorization definition.
-- The letter true represents 0 and false represents 1.
def FibonacciFactorPalindromicLength.subst : Bool → List Bool
  | true => [true, false]
  | false => [true]

def FibonacciFactorPalindromicLength.prefix : ℕ → List Bool
  | 0 => [true]
  | k + 1 => (FibonacciFactorPalindromicLength.prefix k).flatMap
      FibonacciFactorPalindromicLength.subst

def FibonacciFactorPalindromicLength.isFactor (n : ℕ) (w : List Bool) : Prop :=
  w.length = n ∧ ∃ k : ℕ, List.IsInfix w (FibonacciFactorPalindromicLength.prefix k)

def FibonacciFactorPalindromicLength.hasDecomposition (w : List Bool) (k : ℕ) : Prop :=
  ∃ ps : List (List Bool), ps.flatten = w ∧ ps.length = k ∧
    ∀ p ∈ ps, p ≠ [] ∧ List.Palindrome p

private theorem fibonacciFactor_singletons (w : List Bool) :
    FibonacciFactorPalindromicLength.hasDecomposition w w.length := by
  refine ⟨w.map (fun a => [a]), ?_, by simp, ?_⟩
  · induction w with
    | nil => rfl
    | cons a w ih => simpa using congrArg (List.cons a) ih
  · intro p hp
    obtain ⟨a, _, rfl⟩ := List.mem_map.mp hp
    exact ⟨by simp, List.Palindrome.singleton a⟩

noncomputable def FibonacciFactorPalindromicLength.pl (w : List Bool) : ℕ := by
  classical
  exact Nat.find ⟨w.length, fibonacciFactor_singletons w⟩

noncomputable def FibonacciFactorPalindromicLength.maxPL (n : ℕ) : ℕ :=
  sSup {k : ℕ | ∃ w : List Bool,
    FibonacciFactorPalindromicLength.isFactor n w ∧
      FibonacciFactorPalindromicLength.pl w = k}

-- Shifting the index by two restricts the sequence to positive logarithms.
def wishpool_target_prop : Prop :=
  ((1 / (3 * Real.log Real.goldenRatio) : ℝ) : EReal) ≤
    Filter.limsup
      (fun n : ℕ =>
        (((FibonacciFactorPalindromicLength.maxPL (n + 2) : ℝ) /
          Real.log (n + 2 : ℝ)) : EReal))
      Filter.atTop
