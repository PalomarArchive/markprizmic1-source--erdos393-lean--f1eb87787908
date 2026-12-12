module

public import OAI.NumberTheory.ABC.Main
public import Erdos393Luca

/-!
# Proof of the statements in `Challenge.lean`

`Erdos393.erdos_393.variants.luca` (file `Erdos393Luca.lean`: Daniel Veljjanoski's proof,
Palomar PALOMAR-2026-11-02-000011, github.com/veljjanoski/erdos393-palomar commit `ec05768`,
Apache-2.0) proves $f(n) \to \infty$ from the statement of formal-conjectures' `ABC.abc`. OpenAI's
Lean library proves that statement, word for word, as `OAI.NumberTheory.ABC.abc`
(github.com/openai/math, commit 0a7d702ba75db81ba09de7600adeefcd637588c1, files under `OAI/`).
-/

@[expose] public section

open Filter

namespace Erdos393

theorem erdos_393 : Tendsto f atTop atTop :=
  erdos_393.variants.luca fun ε hε => OAI.NumberTheory.ABC.abc ε hε

theorem erdos_393.variants.infinitely_often_one :
    ¬ {n : ℕ | f n = 1}.Infinite := by
  rw [Set.not_infinite]
  obtain ⟨N, hN⟩ := Filter.eventually_atTop.mp (erdos_393.eventually_ge_atTop 2)
  refine (Set.finite_lt_nat N).subset fun n hn => ?_
  by_contra h
  have := hN n (not_lt.mp h)
  simp only [Set.mem_setOf_eq] at hn
  omega

end Erdos393
