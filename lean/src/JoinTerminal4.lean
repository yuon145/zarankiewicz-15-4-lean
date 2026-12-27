import TailJoin8
import DataTerminal4
import Checkterminal4s0
import Checkterminal4s1
import Checkterminal4s2

namespace EightB.Tail
theorem validTerminal4
    (table : ∀ (a b : Nat), a < 1024 → b < 1024 →
      ((ok7 a).testBit b = true ↔ 7 ≤ pc (a ||| b)))
    (mapOk : ∀ W ∈ finalists, EndOK W (cost W - 50)) :
    ∀ S ∈ terminal4, DoneAt S :=
  cat (batch_ok table mapOk verified4s0) (
    cat (batch_ok table mapOk verified4s1) (
    cat (batch_ok table mapOk verified4s2) (
    empty)))
end EightB.Tail
