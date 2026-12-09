import Mathlib.Data.Fintype.Pi
import Mathlib.Data.Fin.Rev
import Mathlib.Logic.Function.Iterate

/-- Read the cycle of `a` from `a` up to the first return. A permutation on
`Fin n` needs at most `n - 1` further entries. -/
def archerLaudoneCycleFrom {n : ℕ} (p : Fin n → Fin n) (a : Fin n) : List (Fin n) :=
  a :: ((List.range (n - 1)).map fun j => (p^[j + 1]) a).takeWhile (· != a)

/-- Concatenate the cycles, each starting at its maximum, in increasing order of
their maxima. On a permutation the resulting word has length `n`. -/
def archerLaudoneTheta {n : ℕ} (p : Fin n → Fin n) : Fin n → Fin n :=
  let maxima := (List.finRange n).filter fun a =>
    (archerLaudoneCycleFrom p a).all fun b => decide (b ≤ a)
  let word := maxima.flatMap (archerLaudoneCycleFrom p)
  fun j => word[j.val]?.getD j

/-- Classical avoidance of a length-three pattern in the one-line word. -/
def archerLaudoneAvoids {n : ℕ} (σ : Equiv.Perm (Fin 3)) (p : Fin n → Fin n) : Prop :=
  ¬ ∃ a b c : Fin n, a < b ∧ b < c ∧
    (p a < p b ↔ σ 0 < σ 1) ∧
    (p a < p c ↔ σ 0 < σ 2) ∧
    (p b < p c ↔ σ 1 < σ 2)

instance {n : ℕ} (σ : Equiv.Perm (Fin 3)) (p : Fin n → Fin n) :
    Decidable (archerLaudoneAvoids σ p) := by
  unfold archerLaudoneAvoids
  infer_instance

/-- The number of length-`n` permutations that avoid `σ` and are fixed by
`k` iterations of the fundamental bijection. An injective endofunction of
`Fin n` represents a permutation. -/
def archerLaudoneFixedAvoiderCount (n k : ℕ) (σ : Equiv.Perm (Fin 3)) : ℕ :=
  (Finset.univ.filter fun p : Fin n → Fin n =>
    Function.Injective p ∧ archerLaudoneAvoids σ p ∧ (archerLaudoneTheta^[k]) p = p).card

/-- Archer and Laudone, arXiv:2407.06338v1, Conjecture 5.10. -/
def wishpool_target_prop : Prop :=
  ∀ i n : ℕ, 1 ≤ i → 1 ≤ n → ∀ σ : Equiv.Perm (Fin 3),
    archerLaudoneFixedAvoiderCount n i σ = archerLaudoneFixedAvoiderCount n 1 σ ↔
    archerLaudoneFixedAvoiderCount n (3 * i) σ = archerLaudoneFixedAvoiderCount n 3 σ
