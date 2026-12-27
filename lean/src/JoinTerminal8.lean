import TailJoin8
import DataTerminal8
import Checkterminal8s0

namespace EightB.Tail
theorem validTerminal8
    (table : ∀ (a b : Nat), a < 1024 → b < 1024 →
      ((ok7 a).testBit b = true ↔ 7 ≤ pc (a ||| b)))
    (mapOk : ∀ W ∈ finalists, EndOK W (cost W - 50)) :
    ∀ S ∈ terminal8, DoneAt S :=
  cat (batch_ok table mapOk verified8s0) (
    empty)
end EightB.Tail
