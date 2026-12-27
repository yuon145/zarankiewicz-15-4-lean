import Listed
import QuickProof
import Fast25Cert00
import Fast25Cert01
import Fast25Cert02
import Fast25Cert03
import Fast25Cert04
import Fast25Cert05
import Fast25Cert06
import Fast25Cert07
import Fast25Cert08
import Fast25Cert09
import Fast25Cert10
import Fast25Cert11
import Fast25Cert12
import Fast25Cert13
import Fast25Cert14
import Fast25Cert15
import Fast25Cert16
import Fast25Cert17
import Fast25Cert18
import Fast25Cert19
import Fast25Cert20
import Fast25Cert21
import Fast25Cert22
import Fast25Cert23
import Fast25Cert24
import Fast25Cert25
import Fast25Cert26
import Fast25Cert27
import Fast25Cert28
import Fast25Cert29
import Fast25Cert30
import Fast25Cert31
import Fast25Cert32
import Fast25Cert33
import Fast25Cert34
import Fast25Cert35
import Fast25Cert36
import Fast25Cert37
import Fast25Cert38
import Fast25Cert39
import Fast25Cert40
import Fast25Cert41
import Fast25Cert42
import Fast25Cert43
import Fast25Cert44
import Fast25Cert45
import Fast25Cert46
import Fast25Cert47

namespace Review73
open Phase72
set_option maxHeartbeats 4000000
set_option maxRecDepth 4000

theorem listed_size : listed.length = 48 ∧ listed.Nodup := by decide +kernel

theorem listed_finish (U : List Nat) (h : U ∈ listed) : fastFinish U = false := by
  change U ∈ [word00,word01,word02,word03,word04,word05,word06,word07,word08,word09,word10,word11,word12,word13,word14,word15,word16,word17,word18,word19,word20,word21,word22,word23,word24,word25,word26,word27,word28,word29,word30,word31,word32,word33,word34,word35,word36,word37,word38,word39,word40,word41,word42,word43,word44,word45,word46,word47] at h
  simp only [List.mem_cons,List.not_mem_nil,or_false] at h
  rcases h with rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl
  · exact Quick74.sound _ _ _ _ cert00
  · exact Quick74.sound _ _ _ _ cert01
  · exact Quick74.sound _ _ _ _ cert02
  · exact Quick74.sound _ _ _ _ cert03
  · exact Quick74.sound _ _ _ _ cert04
  · exact Quick74.sound _ _ _ _ cert05
  · exact Quick74.sound _ _ _ _ cert06
  · exact Quick74.sound _ _ _ _ cert07
  · exact Quick74.sound _ _ _ _ cert08
  · exact Quick74.sound _ _ _ _ cert09
  · exact Quick74.sound _ _ _ _ cert10
  · exact Quick74.sound _ _ _ _ cert11
  · exact Quick74.sound _ _ _ _ cert12
  · exact Quick74.sound _ _ _ _ cert13
  · exact Quick74.sound _ _ _ _ cert14
  · exact Quick74.sound _ _ _ _ cert15
  · exact Quick74.sound _ _ _ _ cert16
  · exact Quick74.sound _ _ _ _ cert17
  · exact Quick74.sound _ _ _ _ cert18
  · exact Quick74.sound _ _ _ _ cert19
  · exact Quick74.sound _ _ _ _ cert20
  · exact Quick74.sound _ _ _ _ cert21
  · exact Quick74.sound _ _ _ _ cert22
  · exact Quick74.sound _ _ _ _ cert23
  · exact Quick74.sound _ _ _ _ cert24
  · exact Quick74.sound _ _ _ _ cert25
  · exact Quick74.sound _ _ _ _ cert26
  · exact Quick74.sound _ _ _ _ cert27
  · exact Quick74.sound _ _ _ _ cert28
  · exact Quick74.sound _ _ _ _ cert29
  · exact Quick74.sound _ _ _ _ cert30
  · exact Quick74.sound _ _ _ _ cert31
  · exact Quick74.sound _ _ _ _ cert32
  · exact Quick74.sound _ _ _ _ cert33
  · exact Quick74.sound _ _ _ _ cert34
  · exact Quick74.sound _ _ _ _ cert35
  · exact Quick74.sound _ _ _ _ cert36
  · exact Quick74.sound _ _ _ _ cert37
  · exact Quick74.sound _ _ _ _ cert38
  · exact Quick74.sound _ _ _ _ cert39
  · exact Quick74.sound _ _ _ _ cert40
  · exact Quick74.sound _ _ _ _ cert41
  · exact Quick74.sound _ _ _ _ cert42
  · exact Quick74.sound _ _ _ _ cert43
  · exact Quick74.sound _ _ _ _ cert44
  · exact Quick74.sound _ _ _ _ cert45
  · exact Quick74.sound _ _ _ _ cert46
  · exact Quick74.sound _ _ _ _ cert47

end Review73
#print axioms Review73.listed_finish
#print axioms Review73.listed_size
