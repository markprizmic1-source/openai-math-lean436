# OpenAI's Lean library on Lean / Mathlib v4.36.0 (unofficial port, subset)

[openai/math](https://github.com/openai/math) (commit `0a7d702ba75db81ba09de7600adeefcd637588c1`,
12 December 2026) pins Lean v4.34.1 and Mathlib `d13f23b7`. Palomar, the registry that formal-conjectures links
`formal_proof`s to, requires Lean ≥ v4.35.0-rc2. This repository ports part of OpenAI's library to Lean and Mathlib
**v4.36.0** so that results depending on it can be registered.

**Unofficial.** Not affiliated with OpenAI. The mathematics and the Lean proofs are OpenAI's (Apache-2.0, see `LICENSE`).
Only the changes needed for the newer Mathlib were made.

## What builds here

| Module | Main declarations | Axioms |
|---|---|---|
| `OAI.NumberTheory.ABC.Main`, `OAI.NumberTheory.ABC.Effective.Main` | `abc`, `abc.variants.lt_constant_mul`, `abc.variants.quality` (word for word formal-conjectures `ABC.abc`), `Effective.explicit_abc_bound`, … | propext, Classical.choice, Quot.sound |
| `OAI.NumberTheory.Transcendence.Exponential.EulerPi` | `algebraicIndependent_e_pi` (e and π algebraically independent over ℚ), `algebraicIndependent_e_add_pi_e_mul_pi`, `algebraicIndependent_exp_pi` | propext, Classical.choice, Quot.sound |

1,591 modules in total: everything these import. The port of the ERH, odd-zeta, MZV, Hoffman and Vojta modules is in
progress. Schanuel's conjecture itself (about 6,000 modules) is not ported yet.

## What changed

`PORTING.patch` is the complete diff against openai/math `0a7d702`, covering 122 files. No statement of a main theorem was
changed. The changes:

- renamed or moved lemmas and induction cases (`Nat.strong_induction_on … | h` → `| ind`);
- `Matrix.*_apply` lemmas are now protected;
- `MultilinearMap R` is now written `MultilinearMap (RingHom.id R)`;
- `Submonoid.FG` became `IsMulFG`, and `AbsoluteValue.Completion` is now opaque;
- `Polynomial.coeff` changed to the `AddMonoidAlgebra` form;
- set-builder membership needs type ascriptions;
- missing imports were added.

One new file, `OAI/NumberTheory/Transcendence/Curves/Paths/FGCompat.lean`, handles one Mathlib change. `FundamentalGroup X x`
(now `CategoryTheory.End`) is no longer definitionally the type of path classes. The file adds `toPath`/`fromPath` lemmas and
a coercion from path classes to loops. Definitions that took a loop as a path class now go through `toPath`/`fromPath`.

## Build

```
lake exe cache get
lake build OAI.NumberTheory.ABC.Main OAI.NumberTheory.Transcendence.Exponential.EulerPi
```

Ported by Mark Vladimir Prizmic with the assistance of Claude (Anthropic). Used by
[erdos373-lean](https://github.com/markprizmic1-source/erdos373-lean) (Erdős Problem 373, unconditional).
