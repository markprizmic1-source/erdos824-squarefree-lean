module

public import Mathlib

/-!
# Erdős Problem 824, squarefree variant

Let `h'(x)` count the pairs of squarefree integers `1 ≤ a < b < x` with `σ(a) = σ(b)`. Erdős asked
whether `h'(x) > x^(2 - o(1))`.

The definition `Erdos824.hSquarefree` and the statement are copied verbatim from formal-conjectures
(`FormalConjectures/ErdosProblems/824.lean`, theorem `Erdos824.erdos_824.variants.squarefree`,
category research open), with the theorem renamed `Erdos824.erdos_824_squarefree`.
-/

@[expose] public section

open Filter
open scoped ArithmeticFunction.sigma

namespace Erdos824

/-- `hSquarefree x` is the number of pairs of integers $1 \leq a < b < x$ such that $a$ and $b$
are squarefree and $\sigma(a) = \sigma(b)$. -/
def hSquarefree (x : ℕ) : ℕ :=
  ((Finset.Ico 1 x ×ˢ Finset.Ico 1 x).filter fun (a, b) ↦
    a < b ∧ Squarefree a ∧ Squarefree b ∧ σ 1 a = σ 1 b).card

/-- **Erdős Problem 824, squarefree variant.** For every `ε > 0` and all large `x`, there are
more than `x ^ (2 - ε)` pairs `1 ≤ a < b < x` of squarefree integers with `σ(a) = σ(b)`. -/
theorem erdos_824_squarefree :
    ∀ ε : ℝ, 0 < ε → ∀ᶠ x : ℕ in atTop, (x : ℝ) ^ (2 - ε) < (hSquarefree x : ℝ) := by
  sorry

end Erdos824
