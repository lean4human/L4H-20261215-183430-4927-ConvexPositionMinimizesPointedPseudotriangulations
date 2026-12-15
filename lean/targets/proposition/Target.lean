import Mathlib.Basic.Real.Basic
import Mathlib.SetTheory.Cardinal.Finite

abbrev Planar40 := ℝ × ℝ

def det40 (a b c : Planar40) : ℝ :=
  (b.1 - a.1) * (c.2 - a.2) - (b.2 - a.2) * (c.1 - a.1)

def general40 {n : ℕ} (p : Fin n → Planar40) : Prop :=
  Function.Injective p ∧ ∀ i j k, i ≠ j → j ≠ k → k ≠ i →
    det40 (p i) (p j) (p k) ≠ 0

abbrev Graph40 (n : ℕ) := Fin n → Fin n → Prop

def plane40 {n : ℕ} (p : Fin n → Planar40) (e : Graph40 n) : Prop :=
  (∀ i, ¬ e i i) ∧ (∀ i j, e i j → e j i) ∧
  ∀ i j k l, e i j → e k l →
    ¬ (det40 (p i) (p j) (p k) * det40 (p i) (p j) (p l) < 0 ∧
       det40 (p k) (p l) (p i) * det40 (p k) (p l) (p j) < 0)

def pointed40 {n : ℕ} (p : Fin n → Planar40) (e : Graph40 n) : Prop :=
  plane40 p e ∧ ∀ i, ∃ u v : ℝ, ∀ j, e i j →
    u * (p j).1 + v * (p j).2 < u * (p i).1 + v * (p i).2

def maximal40 {n : ℕ} (r : Graph40 n → Prop) (e : Graph40 n) : Prop :=
  r e ∧ ∀ f, r f → (∀ i j, e i j → f i j) → f = e

noncomputable def count40 {n : ℕ} (r : Graph40 n → Prop) : ℕ :=
  Nat.card {e : Graph40 n // maximal40 r e}

def convex40 {n : ℕ} (p : Fin n → Planar40) : Prop :=
  ∀ i, ∃ u v : ℝ, ∀ j, j ≠ i →
    u * (p j).1 + v * (p j).2 < u * (p i).1 + v * (p i).2

def wishpool_target_prop : Prop :=
  ∀ (n : ℕ) (p q : Fin n → Planar40), 3 ≤ n →
    general40 p → general40 q → convex40 p →
      count40 (pointed40 p) ≤ count40 (pointed40 q)
