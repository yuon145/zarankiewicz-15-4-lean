import TailJoin8
import DataTerminal9
import Checkterminal9s0
import Checkterminal9s1
import Checkterminal9s2
import Checkterminal9s3
import Checkterminal9s4
import Checkterminal9s5
import Checkterminal9s6
import Checkterminal9s7
import Checkterminal9s8
import Checkterminal9s9
import Checkterminal9s10
import Checkterminal9s11
import Checkterminal9s12

namespace EightB.Tail
theorem validTerminal9
    (table : ∀ (a b : Nat), a < 1024 → b < 1024 →
      ((ok7 a).testBit b = true ↔ 7 ≤ pc (a ||| b)))
    (mapOk : ∀ W ∈ finalists, EndOK W (cost W - 50)) :
    ∀ S ∈ terminal9, DoneAt S :=
  cat (batch_ok table mapOk verified9s0) (
    cat (batch_ok table mapOk verified9s1) (
    cat (batch_ok table mapOk verified9s2) (
    cat (batch_ok table mapOk verified9s3) (
    cat (batch_ok table mapOk verified9s4) (
    cat (batch_ok table mapOk verified9s5) (
    cat (batch_ok table mapOk verified9s6) (
    cat (batch_ok table mapOk verified9s7) (
    cat (batch_ok table mapOk verified9s8) (
    cat (batch_ok table mapOk verified9s9) (
    cat (batch_ok table mapOk verified9s10) (
    cat (batch_ok table mapOk verified9s11) (
    cat (batch_ok table mapOk verified9s12) (
    empty)))))))))))))
end EightB.Tail
