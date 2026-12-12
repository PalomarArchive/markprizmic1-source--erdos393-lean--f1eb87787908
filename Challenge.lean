module

public import Mathlib

/-!
# Erdős Problem 393

Statements of Erdős Problem 393 ([erdosproblems.com/393](https://www.erdosproblems.com/393)), as
in [formal-conjectures](https://github.com/google-deepmind/formal-conjectures) (Apache-2.0),
`FormalConjectures/ErdosProblems/393.lean` at commit `80b5e12`: the definition `Erdos393.f` is
copied verbatim, `erdos_393` is the main question (does $f(n) \to \infty$?) with answer yes, and
`erdos_393.variants.infinitely_often_one` is the negation of the variant asking whether $f(n) = 1$
infinitely often (answer no).
-/

@[expose] public section

open Filter Asymptotics
open scoped Nat

namespace Erdos393

/--
`f n` is $f(n)$, the minimal $m \geq 1$ such that $n! = a_1 \cdots a_t$ with
$a_1 < \cdots < a_t = a_1 + m$. The factors are recorded as a finite set
$s \subseteq [a, a + m]$ of natural numbers that contains $a = a_1$ and $a + m = a_t$. Since
$m \geq 1$ there are at least two factors, and they are positive because $n! \neq 0$.

Such a factorisation exists for $n \geq 2$. For $n \leq 1$ there is none, since $n! = 1$, and
`f n` is the junk value `0`.
-/
noncomputable def f (n : ℕ) : ℕ :=
  sInf {m : ℕ | 1 ≤ m ∧ ∃ a : ℕ, ∃ s ⊆ Finset.Icc a (a + m), a ∈ s ∧ a + m ∈ s ∧
    ∏ i ∈ s, i = n !}

/-- Erdős Problem 393: $f(n) \to \infty$. -/
theorem erdos_393 : Tendsto f atTop atTop := by
  sorry

/-- A factorial is the product of two consecutive integers for only finitely many $n$. -/
theorem erdos_393.variants.infinitely_often_one :
    ¬ {n : ℕ | f n = 1}.Infinite := by
  sorry

end Erdos393
