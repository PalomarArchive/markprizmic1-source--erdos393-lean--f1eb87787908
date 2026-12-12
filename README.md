# Erdős Problem 393 in Lean 4, unconditionally

Let $f(n)$ be the least $m \ge 1$ such that $n! = a_1 \cdots a_t$ with $a_1 < \cdots < a_t = a_1 + m$.
Erdős asked about the behaviour of $f(n)$ ([erdosproblems.com/393](https://www.erdosproblems.com/393)).
This repository proves in Lean 4 (Mathlib v4.36.0), with no hypotheses:

- `Erdos393.erdos_393 : Tendsto f atTop atTop`, that is, $f(n) \to \infty$;
- `Erdos393.erdos_393.variants.infinitely_often_one : ¬ {n | f n = 1}.Infinite`: a factorial is a
  product of two consecutive integers only finitely often.

The statements and the definition of `f` are those of
[formal-conjectures](https://github.com/google-deepmind/formal-conjectures)
(`FormalConjectures/ErdosProblems/393.lean`, commit `80b5e12`); see `Challenge.lean`.

## How the proof is put together

- `Erdos393Luca.lean`: Daniel Veljjanoski's Lean proof that the abc conjecture, in the form of
  formal-conjectures' `ABC.abc`, implies $f(n) \to \infty$, following Luca (2002)
  ([veljjanoski/erdos393-palomar](https://github.com/veljjanoski/erdos393-palomar), commit `ec05768`,
  Palomar entry PALOMAR-2026-11-02-000011; Apache-2.0, see `LICENSE-APACHE-VELJJANOSKI`).
- `OAI/`: OpenAI's Lean proof of the abc conjecture (github.com/openai/math, commit
  `0a7d702ba75db81ba09de7600adeefcd637588c1`; Apache-2.0, see `LICENSE-APACHE-OAI`), whose statement
  `OAI.NumberTheory.ABC.abc` is word for word formal-conjectures' `ABC.abc`. It is ported from Lean
  v4.34.1 to v4.36.0 as in [erdos373-lean](https://github.com/markprizmic1-source/erdos373-lean)
  (`PORTING.patch`); the changes are proof-level only.
- `Solution.lean`: applies the first to the second, and deduces the variant from $f(n) \to \infty$.

OpenAI's abc proof is a preprint (December 2026) and has not been refereed.

## Build

```
lake exe cache get
lake build
```
