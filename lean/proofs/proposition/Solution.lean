-- trureturing-ref: 1161e97e2525bf5f234321685d4420c8c52f30a4
import Target
import D5.S3.Combinatorics.TraceAvoidingArrays.HardinA233153Column

open D5.S3.Combinatorics.TraceAvoidingArrays

private theorem hardinA233153Count_eq (n : ℕ) :
    hardinA233153Count n = HardinA233153Column.T6 n := by
  calc
    hardinA233153Count n =
        Nat.card {f : Fin n × Fin 6 → Fin 3 // HardinA233155RowTransfer.Legal f} := rfl
    _ = HardinA233153Column.T6 n := by
      rw [HardinA233153Column.T6, ← Fintype.card_subtype, ← Nat.card_eq_fintype_card]

theorem wishpool_solution : wishpool_target_prop := by
  unfold wishpool_target_prop
  intro n
  simpa only [hardinA233153Count_eq] using HardinA233153Column.result n
