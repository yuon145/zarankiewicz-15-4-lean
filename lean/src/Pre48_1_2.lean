import Words48
import Repack48
namespace Review75
open Phase75
set_option maxRecDepth 120000
set_option maxHeartbeats 140000000
noncomputable def pSet1_2 : Tagged := []
theorem pre1_2 : packY 4 2 Y1 = pSet1_2 := by
  apply beq_iff_eq.mp
  decide +kernel
end Review75
