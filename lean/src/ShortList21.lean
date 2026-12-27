import Raw21
import Least21
import Short21Part00
import Short21Part01
import Short21Part02
import Short21Part03
import Short21Part04
import Short21Part05
import Short21Part06
import Short21Part07
import Short21Part08
import Short21Part09
import Short21Part10
import Short21Part11
import Short21Part12
import Short21Part13
import Short21Part14
import Short21Part15
import Short21Part16
import Short21Part17
import Short21Part18
import Short21Part19
import Short21Part20
import Short21Part21
import Short21Part22
import Short21Part23
import Short21Part24
import Short21Part25
import Short21Part26
import Short21Part27
import Short21Part28
import Short21Part29
import Short21Part30
import Short21Part31
import Short21Part32
import Short21Part33
import Short21Part34
import Short21Part35
import Short21Part36
import Short21Part37
import Short21Part38
import Short21Part39
import Short21Part40
import Short21Part41
import Short21Part42
import Short21Part43
import Short21Part44
import Short21Part45
import Short21Part46
import Short21Part47
namespace Review74
open Phase72 Review72
set_option maxHeartbeats 14000000
set_option maxRecDepth 30000

def bundles21 : List Bundle21 := [bundle21_00,bundle21_01,bundle21_02,bundle21_03,bundle21_04,bundle21_05,bundle21_06,bundle21_07,bundle21_08,bundle21_09,bundle21_10,bundle21_11,bundle21_12,bundle21_13,bundle21_14,bundle21_15,bundle21_16,bundle21_17,bundle21_18,bundle21_19,bundle21_20,bundle21_21,bundle21_22,bundle21_23,bundle21_24,bundle21_25,bundle21_26,bundle21_27,bundle21_28,bundle21_29,bundle21_30,bundle21_31,bundle21_32,bundle21_33,bundle21_34,bundle21_35,bundle21_36,bundle21_37,bundle21_38,bundle21_39,bundle21_40,bundle21_41,bundle21_42,bundle21_43,bundle21_44,bundle21_45,bundle21_46,bundle21_47]

theorem cover21 : bundles21.map Bundle21.inputs = raw21s := by rfl
theorem kept21 : bundles21.flatMap Bundle21.outputs = Exterior21.least21 := by rfl

theorem shortlist21 (U : List Nat) (mem : U ∈ raw21) (tr : Triple U) (opt : Optimal U) :
    U ∈ Exterior21.least21 := by
  rw [raw21,← cover21,List.mem_flatten] at mem
  obtain ⟨L,hm,h⟩ := mem
  obtain ⟨b,hb,rfl⟩ := List.mem_map.mp hm
  rw [← kept21]
  exact List.mem_flatMap.mpr ⟨b,hb,screen21_sound _ _ _ b.checked U h tr opt⟩

end Review74
#check @Review74.shortlist21
#print axioms Review74.shortlist21
