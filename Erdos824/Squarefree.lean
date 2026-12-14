module

public import Erdos824.SquarefreeChallenge
public import Erdos824.Bridge
public import Erdos824.Final
public import Erdos824.LiZhuangSq.Main

@[expose] public section

/-!
# Erdős Problem 824, squarefree variant

Li and Zhuang's counting argument (`Erdos824.LiZhuang`) builds its pairs as
`u = ∏_{p ∈ S} p`, `v = ∏_{p ∈ S'} p` over disjoint sets of primes. Such `u` and `v` are
squarefree as well as coprime. `Erdos824.LiZhuangSq` is the same argument with the count
`h` changed to require `a` and `b` squarefree (only `card_good` changes, by the lemma
`squarefree_prod`). With the smooth-successor supply proved in `Erdos824.Final`, this gives
`hSquarefree x > x ^ (2 - ε)` for every `ε > 0` and all large `x`.
-/

namespace Erdos824

open ArithmeticFunction

theorem liZhuangSq_h_eq : LiZhuangSq.h = hSquarefree := by
  funext x
  unfold LiZhuangSq.h hSquarefree
  congr 1
  apply Finset.filter_congr
  intro p _
  simp only [and_assoc]

/-- The squarefree variant follows from the successor supply. -/
theorem squarefreeStatement_of_supply (hsupply : Succ.SmoothSuccessorSupply) :
    SquarefreeStatement := by
  intro ε hε
  have hweak : LiZhuangSq.SmoothSuccessorHypWeak := weak_of_supply hsupply
  obtain ⟨X, hX⟩ := LiZhuangSq.erdos824_of_smoothSuccessorWeak hweak ε hε
  obtain ⟨N, hN⟩ := exists_nat_gt X
  apply Filter.eventually_atTop.2
  refine ⟨N, fun x hx => ?_⟩
  have hxReal : X ≤ (x : ℝ) := le_of_lt (lt_of_lt_of_le hN (by exact_mod_cast hx))
  simpa only [liZhuangSq_h_eq] using hX x hxReal

/-- **Erdős Problem 824, squarefree variant.** For every `ε > 0` and all large `x`, there are
more than `x ^ (2 - ε)` pairs `1 ≤ a < b < x` of squarefree integers with `σ(a) = σ(b)`. -/
theorem erdos_824_squarefree :
    ∀ ε : ℝ, 0 < ε → ∀ᶠ x : ℕ in Filter.atTop, (x : ℝ) ^ (2 - ε) < (hSquarefree x : ℝ) :=
  squarefreeStatement_of_supply Final.supply

end Erdos824
