import Dataterminal8s0
import TailCert8
namespace EightB.Tail
set_option maxRecDepth 100000
set_option maxHeartbeats 100000000
set_option exponentiation.threshold 1024
def cert8s0 : List Cert :=
 [.node [(852, .node []), (850, .node []), (722, .node []), (598, .node []), (468, .node []), (342, .node [])]]
theorem verified8s0 : batch terminal8s0 cert8s0 = true := by decide +kernel
end EightB.Tail
