import Leaf00
import Leaf01
import Leaf02
import Leaf03
import Leaf04
import Leaf05
import Leaf06
import Leaf07
import Leaf08
import Leaf09
import Leaf10
import Leaf11
import Leaf12
import Leaf13
import Leaf14
import Leaf15
import Leaf16
import Leaf17
import Leaf18
import Leaf19
import Leaf20
import Leaf21
import Leaf22
import Leaf23
import Leaf24
namespace MasksTail
def listed : List (Nat × List Nat) := (data00 ++ data01 ++ data02 ++ data03 ++ data04 ++ data05 ++ data06 ++ data07 ++ data08 ++ data09 ++ data10 ++ data11 ++ data12 ++ data13 ++ data14 ++ data15 ++ data16 ++ data17 ++ data18 ++ data19 ++ data20 ++ data21 ++ data22 ++ data23 ++ data24)
theorem count50 : listed.length = 50 := by decide +kernel
theorem closed : (listed.all fun t => !(accepts t.1 t.2)) = true := by
  unfold listed
  simp only [List.all_append,check00,check01,check02,check03,check04,check05,check06,check07,check08,check09,check10,check11,check12,check13,check14,check15,check16,check17,check18,check19,check20,check21,check22,check23,check24,Bool.and_self]
theorem each_false (k : Nat) (D : List Nat) (mem : (k,D) ∈ listed) : accepts k D = false := by
  have h := List.all_eq_true.mp closed (k,D) mem
  simpa using h
end MasksTail
#print axioms MasksTail.each_false
