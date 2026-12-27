import Lists24
import Batch24000
import Batch24001
import Batch24002
import Batch24003
import Batch24004
import Batch24005
import Batch24006
import Batch24007
import Batch24008
import Batch24009
import Batch24010
import Batch24011
import Batch24012
import Batch24013
import Batch24014
import Batch24015
import Batch24016
import Batch24017
import Batch24018
import Batch24019
import Batch24020
import Batch24021
import Batch24022
import Batch24023
import Batch24024
import Batch24025
import Batch24026
import Batch24027
import Batch24028
import Batch24029
import Batch24030
import Batch24031
import Batch24032
import Batch24033
import Batch24034
import Batch24035
import Batch24036
import Batch24037
import Batch24038
import Batch24039
import Batch24040
import Batch24041
import Batch24042
import Batch24043
import Batch24044
import Batch24045
import Batch24046
import Batch24047
import Batch24048
import Batch24049
import Batch24050
import Batch24051
import Batch24052
import Batch24053
import Batch24054
import Batch24055
import Batch24056
import Batch24057
import Batch24058
import Batch24059
import Batch24060
import Batch24061
import Batch24062
import Batch24063
import Batch24064
import Batch24065
import Batch24066
import Batch24067
import Batch24068
import Batch24069
import Batch24070
import Batch24071
import Batch24072
import Batch24073
import Batch24074
import Batch24075
import Batch24076
import Batch24077
import Batch24078
import Batch24079
import Batch24080
import Batch24081
import Batch24082
import Batch24083
import Batch24084
import Batch24085
import Batch24086
import Batch24087
import Batch24088
import Batch24089
import Batch24090
import Batch24091
import Batch24092
import Batch24093
import Batch24094
import Batch24095
import Batch24096
import Batch24097
import Batch24098
import Batch24099
import Batch24100
import Batch24101
import Batch24102
import Batch24103
import Batch24104
import Batch24105
import Batch24106
import Batch24107
import Batch24108
import Batch24109
import Batch24110
import Batch24111
import Batch24112
import Batch24113
import Batch24114
import Batch24115
import Batch24116
import Batch24117
import Batch24118
import Batch24119
import Batch24120
import Batch24121
import Batch24122
import Batch24123
import Batch24124
import Batch24125
import Batch24126
import Batch24127
import Batch24128
import Batch24129
import Batch24130
import Batch24131
import Batch24132
import Batch24133
import Batch24134
import Batch24135
import Batch24136
import Batch24137
import Batch24138
import Batch24139
import Batch24140
import Batch24141
import Batch24142
import Batch24143
import Batch24144

namespace Phase75
open Phase72
set_option maxRecDepth 80000
set_option maxHeartbeats 50000000
def parts24 : List (List (List Nat)) := [part24_000,part24_001,part24_002,part24_003,part24_004,part24_005,part24_006,part24_007,part24_008,part24_009,part24_010,part24_011,part24_012,part24_013,part24_014,part24_015,part24_016,part24_017,part24_018,part24_019,part24_020,part24_021,part24_022,part24_023,part24_024,part24_025,part24_026,part24_027,part24_028,part24_029,part24_030,part24_031,part24_032,part24_033,part24_034,part24_035,part24_036,part24_037,part24_038,part24_039,part24_040,part24_041,part24_042,part24_043,part24_044,part24_045,part24_046,part24_047,part24_048,part24_049,part24_050,part24_051,part24_052,part24_053,part24_054,part24_055,part24_056,part24_057,part24_058,part24_059,part24_060,part24_061,part24_062,part24_063,part24_064,part24_065,part24_066,part24_067,part24_068,part24_069,part24_070,part24_071,part24_072,part24_073,part24_074,part24_075,part24_076,part24_077,part24_078,part24_079,part24_080,part24_081,part24_082,part24_083,part24_084,part24_085,part24_086,part24_087,part24_088,part24_089,part24_090,part24_091,part24_092,part24_093,part24_094,part24_095,part24_096,part24_097,part24_098,part24_099,part24_100,part24_101,part24_102,part24_103,part24_104,part24_105,part24_106,part24_107,part24_108,part24_109,part24_110,part24_111,part24_112,part24_113,part24_114,part24_115,part24_116,part24_117,part24_118,part24_119,part24_120,part24_121,part24_122,part24_123,part24_124,part24_125,part24_126,part24_127,part24_128,part24_129,part24_130,part24_131,part24_132,part24_133,part24_134,part24_135,part24_136,part24_137,part24_138,part24_139,part24_140,part24_141,part24_142,part24_143,part24_144]
theorem parts24_eq : parts24.flatten = listed24 := by rfl
theorem parts24_done (w : List (List Nat)) (h : w ∈ parts24) :
    ∀ U ∈ w, fastFinish U = false := by
  simp only [parts24,List.mem_cons,List.not_mem_nil,or_false] at h
  rcases h with rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl
  · exact done24_000
  · exact done24_001
  · exact done24_002
  · exact done24_003
  · exact done24_004
  · exact done24_005
  · exact done24_006
  · exact done24_007
  · exact done24_008
  · exact done24_009
  · exact done24_010
  · exact done24_011
  · exact done24_012
  · exact done24_013
  · exact done24_014
  · exact done24_015
  · exact done24_016
  · exact done24_017
  · exact done24_018
  · exact done24_019
  · exact done24_020
  · exact done24_021
  · exact done24_022
  · exact done24_023
  · exact done24_024
  · exact done24_025
  · exact done24_026
  · exact done24_027
  · exact done24_028
  · exact done24_029
  · exact done24_030
  · exact done24_031
  · exact done24_032
  · exact done24_033
  · exact done24_034
  · exact done24_035
  · exact done24_036
  · exact done24_037
  · exact done24_038
  · exact done24_039
  · exact done24_040
  · exact done24_041
  · exact done24_042
  · exact done24_043
  · exact done24_044
  · exact done24_045
  · exact done24_046
  · exact done24_047
  · exact done24_048
  · exact done24_049
  · exact done24_050
  · exact done24_051
  · exact done24_052
  · exact done24_053
  · exact done24_054
  · exact done24_055
  · exact done24_056
  · exact done24_057
  · exact done24_058
  · exact done24_059
  · exact done24_060
  · exact done24_061
  · exact done24_062
  · exact done24_063
  · exact done24_064
  · exact done24_065
  · exact done24_066
  · exact done24_067
  · exact done24_068
  · exact done24_069
  · exact done24_070
  · exact done24_071
  · exact done24_072
  · exact done24_073
  · exact done24_074
  · exact done24_075
  · exact done24_076
  · exact done24_077
  · exact done24_078
  · exact done24_079
  · exact done24_080
  · exact done24_081
  · exact done24_082
  · exact done24_083
  · exact done24_084
  · exact done24_085
  · exact done24_086
  · exact done24_087
  · exact done24_088
  · exact done24_089
  · exact done24_090
  · exact done24_091
  · exact done24_092
  · exact done24_093
  · exact done24_094
  · exact done24_095
  · exact done24_096
  · exact done24_097
  · exact done24_098
  · exact done24_099
  · exact done24_100
  · exact done24_101
  · exact done24_102
  · exact done24_103
  · exact done24_104
  · exact done24_105
  · exact done24_106
  · exact done24_107
  · exact done24_108
  · exact done24_109
  · exact done24_110
  · exact done24_111
  · exact done24_112
  · exact done24_113
  · exact done24_114
  · exact done24_115
  · exact done24_116
  · exact done24_117
  · exact done24_118
  · exact done24_119
  · exact done24_120
  · exact done24_121
  · exact done24_122
  · exact done24_123
  · exact done24_124
  · exact done24_125
  · exact done24_126
  · exact done24_127
  · exact done24_128
  · exact done24_129
  · exact done24_130
  · exact done24_131
  · exact done24_132
  · exact done24_133
  · exact done24_134
  · exact done24_135
  · exact done24_136
  · exact done24_137
  · exact done24_138
  · exact done24_139
  · exact done24_140
  · exact done24_141
  · exact done24_142
  · exact done24_143
  · exact done24_144

theorem outside24 (U : List Nat) (h : U ∈ listed24) : fastFinish U = false := by
  rw [← parts24_eq,List.mem_flatten] at h
  obtain ⟨w,hw,hu⟩ := h
  exact parts24_done w hw U hu
end Phase75
#check @Phase75.outside24
#print axioms Phase75.outside24
