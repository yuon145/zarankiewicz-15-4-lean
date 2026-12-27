import Official10
import Propagation

namespace Z15Propagation
open LeapsInBounds.Zarankiewicz

theorem upper15x16 : rectangleUpper 15 16 4 154 :=
  bound15x16 Zarankiewicz15.official_upper145

theorem upper16 : UpperBound 16 4 164 :=
  bound16 Zarankiewicz15.official_upper145

theorem upper16x17 : rectangleUpper 16 17 4 174 :=
  bound16x17 Zarankiewicz15.official_upper145

theorem upper17 : UpperBound 17 4 184 :=
  bound17 Zarankiewicz15.official_upper145

end Z15Propagation
set_option pp.notation false
#check @Z15Propagation.upper15x16
#check @Z15Propagation.upper16
#check @Z15Propagation.upper16x17
#check @Z15Propagation.upper17
#print axioms Z15Propagation.upper15x16
#print axioms Z15Propagation.upper16
#print axioms Z15Propagation.upper16x17
#print axioms Z15Propagation.upper17
