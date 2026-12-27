import Common
import LeapsInBounds.Statements.Zarankiewicz
import Mathlib.Data.Fintype.BigOperators

/-!
The two bridges are uniform in the size of the square. Neither uses a numerical
upper bound, a degree assumption, or the result of a search.
-/
namespace Deletion

open LeapsInBounds.Zarankiewicz

/-- Selecting four distinct row and column indices by list or by finite set
describes exactly the same forbidden configuration. -/
theorem rect_iff {n : Nat} (M : Fin n → Fin n → Bool) :
    HasRect M ↔ HasAllOnes 4 M := by
  constructor
  · rintro ⟨R, C, hR, hC, lR, lC, h⟩
    refine ⟨R.toFinset, C.toFinset, (List.toFinset_card_of_nodup hR).trans lR,
      (List.toFinset_card_of_nodup hC).trans lC, ?_⟩
    exact fun r hr c hc => h r (List.mem_toFinset.mp hr) c (List.mem_toFinset.mp hc)
  · rintro ⟨R, C, hR, hC, h⟩
    refine ⟨R.toList, C.toList, R.nodup_toList, C.nodup_toList,
      R.length_toList.trans hR, C.length_toList.trans hC, ?_⟩
    exact fun r hr c hc => h r (Finset.mem_toList.mp hr) c (Finset.mem_toList.mp hc)

theorem sum_finRange {n : Nat} (f : Fin n → Nat) :
    ((List.finRange n).map f).sum = ∑ i, f i := by
  rw [← List.sum_toFinset f (List.nodup_finRange n), List.toFinset_finRange]

/-- The row-by-row sum counts exactly the true pairs in the official definition. -/
theorem raw_eq_ones {n : Nat} (M : Fin n → Fin n → Bool) :
    rawWeight M = ones M := by
  unfold rawWeight ones
  rw [Finset.card_filter, Fintype.sum_prod_type]
  simp only [sum_finRange]

theorem bound_iff (n k : Nat) : Bound n k ↔ UpperBound n 4 k := by
  unfold Bound UpperBound
  simp only [rect_iff, raw_eq_ones]

end Deletion
