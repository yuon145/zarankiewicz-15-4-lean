import Buckets21
import TailsList21
namespace Review74
set_option maxRecDepth 60000
set_option maxHeartbeats 30000000
theorem chkJoin5 : (tail6 ++ tail7).all holds21 = true := by decide +kernel
end Review74
#print axioms Review74.chkJoin5
