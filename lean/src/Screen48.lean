import Raw48
import Lists48
import ScreenPart48_0000
import ScreenPart48_0001
import ScreenPart48_0002
import ScreenPart48_0003
import ScreenPart48_0004
import ScreenPart48_0005
import ScreenPart48_0006
import ScreenPart48_0007
import ScreenPart48_0008
import ScreenPart48_0009
import ScreenPart48_0010
import ScreenPart48_0011
import ScreenPart48_0012
import ScreenPart48_0013
import ScreenPart48_0014
import ScreenPart48_0015
import ScreenPart48_0016
import ScreenPart48_0017
import ScreenPart48_0018
import ScreenPart48_0019
import ScreenPart48_0020
import ScreenPart48_0021
import ScreenPart48_0022
import ScreenPart48_0023
import ScreenPart48_0024
import ScreenPart48_0025
import ScreenPart48_0026
import ScreenPart48_0027
import ScreenPart48_0028
import ScreenPart48_0029
import ScreenPart48_0030
import ScreenPart48_0031
import ScreenPart48_0032
import ScreenPart48_0033
import ScreenPart48_0034
import ScreenPart48_0035
import ScreenPart48_0036
import ScreenPart48_0037
import ScreenPart48_0038
import ScreenPart48_0039
import ScreenPart48_0040
import ScreenPart48_0041
import ScreenPart48_0042
import ScreenPart48_0043
import ScreenPart48_0044
import ScreenPart48_0045
import ScreenPart48_0046
import ScreenPart48_0047
import ScreenPart48_0048
import ScreenPart48_0049
import ScreenPart48_0050
import ScreenPart48_0051
import ScreenPart48_0052
import ScreenPart48_0053
import ScreenPart48_0054
import ScreenPart48_0055
import ScreenPart48_0056
import ScreenPart48_0057
import ScreenPart48_0058
import ScreenPart48_0059
import ScreenPart48_0060
import ScreenPart48_0061
import ScreenPart48_0062
import ScreenPart48_0063
import ScreenPart48_0064
import ScreenPart48_0065
import ScreenPart48_0066
import ScreenPart48_0067
import ScreenPart48_0068
import ScreenPart48_0069
import ScreenPart48_0070
import ScreenPart48_0071
import ScreenPart48_0072
import ScreenPart48_0073
import ScreenPart48_0074
import ScreenPart48_0075
import ScreenPart48_0076
import ScreenPart48_0077
import ScreenPart48_0078
import ScreenPart48_0079
import ScreenPart48_0080
import ScreenPart48_0081
import ScreenPart48_0082
import ScreenPart48_0083
import ScreenPart48_0084
import ScreenPart48_0085
import ScreenPart48_0086
import ScreenPart48_0087
import ScreenPart48_0088
import ScreenPart48_0089
import ScreenPart48_0090
import ScreenPart48_0091
import ScreenPart48_0092
import ScreenPart48_0093
import ScreenPart48_0094
import ScreenPart48_0095
import ScreenPart48_0096
import ScreenPart48_0097
import ScreenPart48_0098
import ScreenPart48_0099
import ScreenPart48_0100
import ScreenPart48_0101
import ScreenPart48_0102
import ScreenPart48_0103
import ScreenPart48_0104
import ScreenPart48_0105
import ScreenPart48_0106
import ScreenPart48_0107
import ScreenPart48_0108
import ScreenPart48_0109
import ScreenPart48_0110
import ScreenPart48_0111
import ScreenPart48_0112
import ScreenPart48_0113
import ScreenPart48_0114
namespace Review75
open Phase75
noncomputable section
set_option maxRecDepth 80000
set_option maxHeartbeats 30000000

open Phase72 Phase73 Review72 Z15Review71

noncomputable def bundles48 : List (ScreenGroup24 target48) := [
  bundle48Group0000,
  bundle48Group0001,
  bundle48Group0002,
  bundle48Group0003,
  bundle48Group0004,
  bundle48Group0005,
  bundle48Group0006,
  bundle48Group0007,
  bundle48Group0008,
  bundle48Group0009,
  bundle48Group0010,
  bundle48Group0011,
  bundle48Group0012,
  bundle48Group0013,
  bundle48Group0014,
  bundle48Group0015,
  bundle48Group0016,
  bundle48Group0017,
  bundle48Group0018,
  bundle48Group0019,
  bundle48Group0020,
  bundle48Group0021,
  bundle48Group0022,
  bundle48Group0023,
  bundle48Group0024,
  bundle48Group0025,
  bundle48Group0026,
  bundle48Group0027,
  bundle48Group0028,
  bundle48Group0029,
  bundle48Group0030,
  bundle48Group0031,
  bundle48Group0032,
  bundle48Group0033,
  bundle48Group0034,
  bundle48Group0035,
  bundle48Group0036,
  bundle48Group0037,
  bundle48Group0038,
  bundle48Group0039,
  bundle48Group0040,
  bundle48Group0041,
  bundle48Group0042,
  bundle48Group0043,
  bundle48Group0044,
  bundle48Group0045,
  bundle48Group0046,
  bundle48Group0047,
  bundle48Group0048,
  bundle48Group0049,
  bundle48Group0050,
  bundle48Group0051,
  bundle48Group0052,
  bundle48Group0053,
  bundle48Group0054,
  bundle48Group0055,
  bundle48Group0056,
  bundle48Group0057,
  bundle48Group0058,
  bundle48Group0059,
  bundle48Group0060,
  bundle48Group0061,
  bundle48Group0062,
  bundle48Group0063,
  bundle48Group0064,
  bundle48Group0065,
  bundle48Group0066,
  bundle48Group0067,
  bundle48Group0068,
  bundle48Group0069,
  bundle48Group0070,
  bundle48Group0071,
  bundle48Group0072,
  bundle48Group0073,
  bundle48Group0074,
  bundle48Group0075,
  bundle48Group0076,
  bundle48Group0077,
  bundle48Group0078,
  bundle48Group0079,
  bundle48Group0080,
  bundle48Group0081,
  bundle48Group0082,
  bundle48Group0083,
  bundle48Group0084,
  bundle48Group0085,
  bundle48Group0086,
  bundle48Group0087,
  bundle48Group0088,
  bundle48Group0089,
  bundle48Group0090,
  bundle48Group0091,
  bundle48Group0092,
  bundle48Group0093,
  bundle48Group0094,
  bundle48Group0095,
  bundle48Group0096,
  bundle48Group0097,
  bundle48Group0098,
  bundle48Group0099,
  bundle48Group0100,
  bundle48Group0101,
  bundle48Group0102,
  bundle48Group0103,
  bundle48Group0104,
  bundle48Group0105,
  bundle48Group0106,
  bundle48Group0107,
  bundle48Group0108,
  bundle48Group0109,
  bundle48Group0110,
  bundle48Group0111,
  bundle48Group0112,
  bundle48Group0113,
  bundle48Group0114
]

theorem table48_exact : target48.flat [] = Exterior48.least48 := by rfl

theorem screen48 (U : List Nat) (mem : U ∈ raw48) (tr : Triple U) (opt : Optimal U) :
    U ∈ Exterior48.least48 := by
  have eq : bundles48.map ScreenGroup24.inputs = raw48s := by rfl
  rw [raw48, ← eq] at mem
  rw [← table48_exact]
  exact screened24 target48 bundles48 U mem tr opt

#print axioms Review75.screen48

end
end Review75
