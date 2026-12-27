import TailJoin8
import DataTerminal3

namespace EightB.Tail
theorem validTerminal3
    (_table : ∀ (a b : Nat), a < 1024 → b < 1024 →
      ((ok7 a).testBit b = true ↔ 7 ≤ pc (a ||| b)))
    (_mapOk : ∀ W ∈ finalists, EndOK W (cost W - 50)) :
    ∀ S ∈ terminal3, DoneAt S :=
  empty
end EightB.Tail
