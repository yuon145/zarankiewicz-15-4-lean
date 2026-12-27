import Expected10
import ApplyPropagation
set_option pp.notation false
namespace Z15BridgeAudit
-- No tactic, conversion lemma, typeclass search, or extra argument on either right side.
theorem checkedUpper : LeapsInBounds.Zarankiewicz.UpperBound 15 4 145 :=
  @Zarankiewicz15.official_upper145
theorem checkedLower : LeapsInBounds.Zarankiewicz.LowerBound 15 4 145 :=
  @Zarankiewicz15.official_lower145
end Z15BridgeAudit

#check @Zarankiewicz15.official_upper145
#check @Zarankiewicz15.official_lower145
#print axioms Zarankiewicz15.official_upper145
#print axioms Zarankiewicz15.official_lower145
#print Z15BridgeAudit.checkedUpper
#print Z15BridgeAudit.checkedLower
#print axioms Z15BridgeAudit.checkedUpper
#print axioms Z15BridgeAudit.checkedLower
#print axioms Deletion.bound_iff
