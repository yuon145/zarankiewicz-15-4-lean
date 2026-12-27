import Exact15
import OfficialDefs
namespace Zarankiewicz15
open Deletion LeapsInBounds.Zarankiewicz

/-- Optional bridge for the original Finset formulation. -/
theorem official_upper145 : UpperBound 15 4 145 := by
  intro M h
  rw [← raw_eq_ones]
  exact upper M (fun bad => h ((rect_iff M).mp bad))

theorem official_lower145 : LowerBound 15 4 145 := by
  obtain ⟨M,h,w⟩ := lower
  refine ⟨M,fun bad => h ((rect_iff M).mpr bad),?_⟩
  rw [← raw_eq_ones,w]

end Zarankiewicz15
#print axioms Zarankiewicz15.official_upper145
#print axioms Zarankiewicz15.official_lower145
