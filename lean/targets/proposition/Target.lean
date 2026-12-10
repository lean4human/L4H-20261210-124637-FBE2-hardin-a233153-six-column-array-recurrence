import Mathlib

/-- Adjacent entries are tested using their values as natural numbers. -/
def hardinA233153RowLegal (r : Fin 6 → Fin 3) : Prop :=
  ∀ (j : Fin 6) (hj : j.val + 1 < 6),
    (r j).val + (r ⟨j.val + 1, hj⟩).val ≠ 2

def hardinA233153Compatible (r s : Fin 6 → Fin 3) : Prop :=
  ∀ (j : Fin 6) (hj : j.val + 1 < 6),
    (r ⟨j.val + 1, hj⟩).val + (s j).val ≠ 2

noncomputable def hardinA233153Count (n : ℕ) : ℕ :=
  Nat.card {f : Fin n × Fin 6 → Fin 3 //
    (∀ i, hardinA233153RowLegal (fun j => f (i, j))) ∧
    (∀ (i : Fin n) (hi : i.val + 1 < n),
      hardinA233153Compatible (fun j => f (i, j)) (fun j => f (⟨i.val + 1, hi⟩, j)))}

/-- The source recurrence applies at heights m = n + 4. -/
def wishpool_target_prop : Prop :=
  ∀ n : ℕ,
    (hardinA233153Count (n + 4) : ℤ) =
      25 * (hardinA233153Count (n + 3) : ℤ) -
      90 * (hardinA233153Count (n + 2) : ℤ) +
      81 * (hardinA233153Count (n + 1) : ℤ)
