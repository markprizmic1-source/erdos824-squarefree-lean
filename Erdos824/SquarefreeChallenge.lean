module

public import Mathlib

@[expose] public section

/-!
# Erdős Problem 824, squarefree variant: the target statement

Mathlib definitions only. `hSquarefree` and the statement follow Formal Conjectures'
`FormalConjectures/ErdosProblems/824.lean` (`Erdos824.hSquarefree`,
`erdos_824.variants.squarefree`, Apache-2.0), with `σ 1` written as `ArithmeticFunction.sigma 1`.
-/

namespace Erdos824

/-- The number of pairs `1 ≤ a < b < x` with `a`, `b` squarefree and `σ(a) = σ(b)`. -/
noncomputable def hSquarefree (x : ℕ) : ℕ :=
  ((Finset.Ico 1 x ×ˢ Finset.Ico 1 x).filter fun (a, b) ↦
    a < b ∧ Squarefree a ∧ Squarefree b ∧
      ArithmeticFunction.sigma 1 a = ArithmeticFunction.sigma 1 b).card

/-- Formal Conjectures' `erdos_824.variants.squarefree`. -/
def SquarefreeStatement : Prop :=
  ∀ ε : ℝ, 0 < ε → ∀ᶠ x : ℕ in Filter.atTop, (x : ℝ) ^ (2 - ε) < (hSquarefree x : ℝ)

end Erdos824
