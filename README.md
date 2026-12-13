# OpenAI's Lean library on Lean / Mathlib v4.36.0 (unofficial port, subset)

[openai/math](https://github.com/openai/math) (commit `0a7d702ba75db81ba09de7600adeefcd637588c1`,
12 December 2026) pins Lean v4.34.1 and Mathlib `d13f23b7`. Palomar, the registry that formal-conjectures links
`formal_proof`s to, requires Lean ≥ v4.35.0-rc2. This repository ports part of OpenAI's library to Lean and Mathlib
**v4.36.0** so that results depending on it can be registered.

**Unofficial.** Not affiliated with OpenAI. The mathematics and the Lean proofs are OpenAI's (Apache-2.0, see `LICENSE`).
Only the changes needed for the newer Mathlib were made.

## What builds here

All of the following build on Lean/Mathlib v4.36.0. `#print axioms` gives only `propext`, `Classical.choice` and `Quot.sound` for each.

| Module | Main declarations |
|---|---|
| `OAI.NumberTheory.ABC.Main`, `OAI.NumberTheory.ABC.Effective.Main` | `abc`, `abc.variants.lt_constant_mul`, `abc.variants.quality` (statements match formal-conjectures `ABC.abc` word for word), `Effective.explicit_abc_bound` |
| `OAI.NumberTheory.ExtendedRiemannHypothesis.FormalConjectures` | `ERH.extended_riemann_hypothesis`, `GRH.generalized_riemann_hypothesis` |
| `OAI.NumberTheory.Transcendence.Exponential.EulerPi` | `algebraicIndependent_e_pi`, `algebraicIndependent_e_add_pi_e_mul_pi`, `algebraicIndependent_exp_pi` |
| `OAI.NumberTheory.Transcendence.Exponential.Powers` | `transcendental_e_pow_e`, `exp_exp_transcendental`, `transcendental_two_pow_e`, … |
| `OAI.NumberTheory.Transcendence.MixedTate.RiemannZetaValues` | `irrational_odd`, `transcendental_three`, … |
| `OAI.NumberTheory.Transcendence.MixedTate.ZagierMZV` | `zagier_conjecture` |
| `OAI.NumberTheory.Transcendence.MixedTate.HoffmanBasis` | `Hoffman.hoffman_basis`, `Hoffman.algebraicIndependent_pi_oddZeta`, … |

That is 2,552 modules, the full import closure of the targets above.

Not ported yet:

- `OAI.NumberTheory.Vojta.Main`. `Geo/Log/DR.lean` (`DR_eq`, `DMap.dr_eq`) now runs out of kernel memory on Lean v4.36.
- Schanuel and the four-exponentials modules.


## Consequence built on the port: Erdős Problem 291 (Wu–Yan's hypothesis)

`Erdos291OAI/Basic.lean` proves `Erdos291OAI.linearIndependent_inv_log_primes`:

```lean
LinearIndependent ℚ (fun p : {p : ℕ // p.Prime} ↦ 1 / Real.log (p : ℝ))
```

This is word for word the hypothesis `h_indep` of Formal Conjectures' `erdos_291.variants.wu_yan` (Wu–Yan, C. R. Math. 2022). The proof derives it from OpenAI's `algebraicIndependent_pi_primeLogs` in `MixedTate/NumericalPeriods.lean`: a ℚ-linear relation among the reciprocals `1/log p`, multiplied by `∏ log p`, becomes a polynomial relation among the `log p`. Axioms: `propext`, `Classical.choice`, `Quot.sound`.

This is written by Mark Vladimir Prizmic with the assistance of Claude, not by OpenAI.

## What changed

`PORTING.patch` is the complete diff against openai/math `0a7d702`, covering 216 files. No statement of a main theorem was
changed. The changes:

- renamed or moved lemmas and induction cases (`Nat.strong_induction_on … | h` → `| ind`);
- `Matrix.*_apply` lemmas are now protected;
- `MultilinearMap R` is now written `MultilinearMap (RingHom.id R)`;
- `Submonoid.FG` became `IsMulFG`, and `AbsoluteValue.Completion` is now opaque;
- `Polynomial.coeff` changed to the `AddMonoidAlgebra` form;
- set-builder membership needs type ascriptions;
- missing imports were added; in module files, some became `public import`;
- `Set α` is no longer definitionally `α → Prop`, so predicates are written `(· ∈ s)` and set-builder sets are rewritten with `Set.setOf_and`; one `Set`-valued def (`mzvSetOfWeight`) is now `noncomputable`;
- `Ideal.absNorm` is no longer definitionally `Nat.card` of the quotient, so the code goes through `Ideal.absNorm_eq_natCard`, which also affects `IsArithFrobAt` exponents;
- `padicValNat` lemmas now produce `multiplicity`, handled with `Nat.padicValNat_def`;
- sets that agree almost everywhere use `EventuallyEqSet`;
- a few elaboration and kernel hot spots needed explicit arguments, smaller steps or one raised `maxHeartbeats`.

One new file, `OAI/NumberTheory/Transcendence/Curves/Paths/FGCompat.lean`, handles one Mathlib change. `FundamentalGroup X x`
(now `CategoryTheory.End`) is no longer definitionally the type of path classes. The file adds `toPath`/`fromPath` lemmas and
a coercion from path classes to loops. Definitions that took a loop as a path class now go through `toPath`/`fromPath`.

## Build

```
lake exe cache get
lake build OAI.NumberTheory.ABC.Main OAI.NumberTheory.Transcendence.Exponential.EulerPi \
  OAI.NumberTheory.ExtendedRiemannHypothesis.FormalConjectures OAI.NumberTheory.Transcendence.MixedTate.ZagierMZV
```

Ported by Mark Vladimir Prizmic with the assistance of Claude (Anthropic). Used by
[erdos373-lean](https://github.com/markprizmic1-source/erdos373-lean) (Erdős Problem 373, unconditional).
