# Port to Lean and Mathlib v4.36.0 (December 2026)

Palomar registers only projects on Lean v4.35.0-rc2 or later whose every source file uses the module
system. Yao Xu's development (commit `ee22b19` of cadamcat/equal-divisor-sums-lean4, Lean v4.34.1)
was ported as follows. No theorem statement was changed.

## What is included

- `Erdos821/`, `Erdos824/`, `Verification/`: Yao Xu's files (Apache-2.0), plus the squarefree files
  `Erdos824/LiZhuangSq/`, `Erdos824/SquarefreeChallenge.lean`, `Erdos824/Squarefree.lean`.
- `OAI/`: the 71 modules of OpenAI's library that the development imports, copied from
  github.com/openai/math at commit `adc7f1241b42e322a6451854ab7e4b4c146bf78a` (Apache-2.0,
  `LICENSE-APACHE-OAI`). Previously fetched by Lake; now vendored so they can be ported.
- `PrimeNumberTheoremAnd/Erdos970/`: the two modules `EulerMaclaurin` and `MertensClassical`, which
  OpenAI's compatibility patch adds to PrimeNumberTheoremAnd at commit `c39a751`
  (`patches/PrimeNumberTheoremAnd-lean4341.patch` in openai/math; Apache-2.0, `LICENSE-APACHE-PNT`).
- `Challenge.lean` / `Solution.lean` / `comparator.json` / `formalization.yaml`: the Palomar package
  for `Erdos824.erdos_824_squarefree`. Yao Xu's original challenge for `Erdos824.erdos_824` is kept
  as `Erdos824Challenge.lean`.

## Mechanical changes (every file)

- `module` header; every `import` became `public import`; `@[expose] public section` after the
  imports.
- `private` removed from declarations (public statements may not mention private names in the
  module system).
- `lakefile.lean` replaced by `lakefile.toml` (Mathlib `v4.36.0`, no external dependencies beyond
  Mathlib); OpenAI's dependency patches are no longer needed.

## Proof-level changes (54 files, listed in full in `PORTING.patch`)

- Mathlib renames: `*_finset_sum` → `*_finsetSum` (`continuous_finsetSum`, `integrable_finsetSum`,
  `intervalIntegral.integral_finsetSum`, `Finsupp.coe_finsetSum`); the local lemma
  `average_finset_sum` was renamed `average_finsetSum` along with its uses;
  `Mathlib.Analysis.SpecialFunctions.Integrability.LogMeromorphic` → `...Integrability.Log`.
- `Nat.strong_induction_on` case name `h` → `ind`.
- `contDiff_apply` now takes `𝕜` and the fibre family explicitly.
- `Set` is a structure: `ae_eq_refl` → `Filter.EventuallyEqSet.rfl`; `hsub.eventuallyLE` →
  `Filter.EventuallySubset.of_subset hsub`; `tsum_subtype Nat.Prime` replaced by
  `Function.Injective.tsum_eq` over `Subtype.val`; `integrableOn_indicator_iff` takes a
  `NullMeasurableSet`.
- `simp only` no longer reduces `True ∧ True` in these contexts: `and_self` added to the simp sets
  that rewrite with a conjunction hypothesis.
- A few `positivity`, `fun_prop` and closing `rfl` steps replaced by explicit terms or `try rfl`.

## Check

`lake build Challenge Solution Verification` succeeds with Lean v4.36.0 and Mathlib v4.36.0.
`#print axioms Erdos824.erdos_824_squarefree` and `#print axioms Erdos824.erdos_824` give
`propext`, `Classical.choice`, `Quot.sound`.
