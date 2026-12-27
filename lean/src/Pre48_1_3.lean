import Words48
import Repack48
namespace Review75
open Phase75
set_option maxRecDepth 120000
set_option maxHeartbeats 140000000
noncomputable def pSet1_3 : Tagged := []
theorem pre1_3 : packY 4 3 Y1 = pSet1_3 := by
  apply beq_iff_eq.mp
  decide +kernel
end Review75
