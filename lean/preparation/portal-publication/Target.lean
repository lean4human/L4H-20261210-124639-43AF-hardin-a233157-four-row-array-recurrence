import Mathlib

abbrev hardin233157Row (k : ℕ) := Fin k → Fin 3

def hardin233157RowLegal {k : ℕ} (r : hardin233157Row k) : Prop :=
  ∀ (j : Fin k) (h : j.val + 1 < k),
    (r j).val + (r ⟨j.val + 1, h⟩).val ≠ 2

def hardin233157Compatible {k : ℕ} (r s : hardin233157Row k) : Prop :=
  ∀ (j : Fin k) (h : j.val + 1 < k),
    (r ⟨j.val + 1, h⟩).val + (s j).val ≠ 2

private instance hardin233157DecidableRowLegal {k : ℕ} (r : hardin233157Row k) :
    Decidable (hardin233157RowLegal r) := inferInstanceAs (Decidable (∀ _ _, _))

private instance hardin233157DecidableCompatible {k : ℕ} (r s : hardin233157Row k) :
    Decidable (hardin233157Compatible r s) := inferInstanceAs (Decidable (∀ _ _, _))

def hardin233157Legal {k n : ℕ} (f : Fin n × Fin k → Fin 3) : Prop :=
  (∀ i, hardin233157RowLegal (fun j => f (i, j))) ∧
  (∀ (i : Fin n) (h : i.val + 1 < n),
    hardin233157Compatible (fun j => f (i, j)) (fun j => f (⟨i.val + 1, h⟩, j)))

private instance hardin233157DecidableLegal {k n : ℕ} (f : Fin n × Fin k → Fin 3) :
    Decidable (hardin233157Legal f) := inferInstanceAs (Decidable (_ ∧ _))

def hardin233157Table (k n : ℕ) : ℕ :=
  (Finset.univ.filter (fun f : Fin n × Fin k → Fin 3 => hardin233157Legal f)).card

def hardin233157Count (n : ℕ) : ℕ := hardin233157Table n 4

/-- The empirical recurrence for every width `t + 8`. -/
def wishpool_target_prop : Prop :=
  ∀ t : ℕ, (hardin233157Count (t + 8) : ℤ) =
    9 * (hardin233157Count (t + 7) : ℤ) -
    15 * (hardin233157Count (t + 6) : ℤ) +
    6 * (hardin233157Count (t + 5) : ℤ)
