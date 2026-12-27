import Exact15

/- Suppress the custom notation of the earlier 14 by 14 proof. -/
set_option pp.notation false
set_option pp.fullNames true
#print Deletion.HasRect
#print Deletion.rawWeight
#print Deletion.Bound
#print Zarankiewicz15.Attained
#print Zarankiewicz15.weights
#print Zarankiewicz15.z44
#print Zarankiewicz15.box
#print Zarankiewicz15.total
#check @Zarankiewicz15.exact145
#check @Zarankiewicz15.rectangle
#check @Zarankiewicz15.by_injections
#check @Zarankiewicz15.z15_4_4
#print axioms Zarankiewicz15.z15_4_4
