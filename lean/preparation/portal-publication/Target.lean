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

def ferudunAct (σ : Equiv.Perm (Fin 3)) (u : Finset (Finset (Fin 3 → ℤ))) :
    Finset (Finset (Fin 3 → ℤ)) :=
  u.image (fun s => s.image (fun x i => x (σ i)))

def ferudunOrbits (n m : ℕ) : Prop :=
  ∃ r : Finset (Finset (Finset (Fin 3 → ℤ))), r.card = m ∧
    (∀ u ∈ r, ferudunTiling n u) ∧
    (∀ u ∈ r, ∀ v ∈ r, ∀ σ, ferudunAct σ u = v → u = v) ∧
    (∀ u, ferudunTiling n u → ∃ v ∈ r, ∃ σ, ferudunAct σ v = u)

def wishpool_target_prop : Prop :=
  ∀ i : ℕ, i < 32 →
    ferudunOrbits (i + 1)
      (([1,0,1,1,0,0,0,0,1,0,0,128,0,0,0,1,0,0,0,0,0,0,0,141,1,0,476239,0,0,0,0,0] : List ℕ).getD i 0)
