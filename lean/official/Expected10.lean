import Official10

set_option pp.notation false

#check @Zarankiewicz15.official_upper145
#check @Zarankiewicz15.official_lower145
#print axioms Zarankiewicz15.official_upper145
#print axioms Zarankiewicz15.official_lower145

namespace Z15BridgeAudit
theorem certified :
    LeapsInBounds.Zarankiewicz.LowerBound 15 4 145 ∧
    LeapsInBounds.Zarankiewicz.UpperBound 15 4 145 :=
  ⟨Zarankiewicz15.official_lower145, Zarankiewicz15.official_upper145⟩
end Z15BridgeAudit

#check @Z15BridgeAudit.certified
#print axioms Z15BridgeAudit.certified
