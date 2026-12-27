import TailJoin8
import DataTerminal5
import Checkterminal5s0

namespace EightB.Tail
theorem validTerminal5
    (table : ∀ (a b : Nat), a < 1024 → b < 1024 →
      ((ok7 a).testBit b = true ↔ 7 ≤ pc (a ||| b)))
    (mapOk : ∀ W ∈ finalists, EndOK W (cost W - 50)) :
    ∀ S ∈ terminal5, DoneAt S :=
  cat (batch_ok table mapOk verified5s0) (
    empty)
end EightB.Tail
