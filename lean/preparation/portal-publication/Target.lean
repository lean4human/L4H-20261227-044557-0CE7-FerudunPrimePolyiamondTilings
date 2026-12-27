import Mathlib.Data.Nat.Prime.Defs
import Mathlib.Data.Finset.Card
import Mathlib.Data.Finset.Image
import Mathlib.Data.Fintype.Pi

def ferudunCell (n : ℕ) (x : Fin 3 → ℤ) : Prop :=
  x 0 + x 1 + x 2 = 3 * (n : ℤ) ∧
  (∃ r : ℤ, (r = 1 ∨ r = 2) ∧ ∀ i, 0 < x i ∧ x i % 3 = r)

def ferudunAdjacent (x y : Fin 3 → ℤ) : Prop :=
  (x 0 - y 0)^2 + (x 1 - y 1)^2 + (x 2 - y 2)^2 = 6

def ferudunConnected (s : Finset (Fin 3 → ℤ)) : Prop :=
  s.Nonempty ∧ ∀ t : Finset (Fin 3 → ℤ), t ⊆ s → t.Nonempty → t ≠ s →
    ∃ x ∈ t, ∃ y ∈ s, y ∉ t ∧ ferudunAdjacent x y

def ferudunCongruent (s t : Finset (Fin 3 → ℤ)) : Prop :=
  ∃ (σ : Equiv.Perm (Fin 3)) (e : ℤ) (b : Fin 3 → ℤ),
    (e = 1 ∨ e = -1) ∧
    s.image (fun x i => e * x (σ i) + 3 * b i) = t

def ferudunTiling (n : ℕ) (u : Finset (Finset (Fin 3 → ℤ))) : Prop :=
  u.card = n ∧
  (∀ s ∈ u, s.card = n ∧ ferudunConnected s) ∧
  (∀ s ∈ u, ∀ t ∈ u, ferudunCongruent s t) ∧
  (∀ x, ferudunCell n x ↔ ∃ s ∈ u, x ∈ s) ∧
  (∀ s ∈ u, ∀ t ∈ u, ∀ x ∈ s, x ∈ t → s = t)

def wishpool_target_prop : Prop :=
  ∀ p : ℕ, p.Prime → 3 < p →
    ¬ ∃ u : Finset (Finset (Fin 3 → ℤ)), ferudunTiling p u
