import OfficialDefs
namespace Z15BridgeAudit
open Deletion LeapsInBounds.Zarankiewicz

theorem conditional_upper145 (upper : Bound 15 145) : UpperBound 15 4 145 := by
  intro M h
  rw [← raw_eq_ones]
  exact upper M (fun bad => h ((rect_iff M).mp bad))

theorem conditional_lower145 (lower :
    ∃ M : Fin 15 → Fin 15 → Bool, ¬ HasRect M ∧ rawWeight M = 145) :
    LowerBound 15 4 145 := by
  obtain ⟨M,h,w⟩ := lower
  refine ⟨M,fun bad => h ((rect_iff M).mpr bad),?_⟩
  rw [← raw_eq_ones,w]

end Z15BridgeAudit
#check @Z15BridgeAudit.conditional_upper145
#check @Z15BridgeAudit.conditional_lower145
#print axioms Z15BridgeAudit.conditional_upper145
#print axioms Z15BridgeAudit.conditional_lower145
