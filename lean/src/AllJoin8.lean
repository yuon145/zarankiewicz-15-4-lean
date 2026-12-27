import FinalData8
import JoinTerminal0
import JoinTerminal1
import JoinTerminal2
import JoinTerminal3
import JoinTerminal4
import JoinTerminal5
import JoinTerminal6
import JoinTerminal7
import JoinTerminal8
import JoinTerminal9
import JoinTerminal10
import JoinTerminal11
import JoinTerminal12
import JoinTerminal13

namespace EightB.Tail
theorem joined
    (table : ∀ (a b : Nat), a < 1024 → b < 1024 →
      ((ok7 a).testBit b = true ↔ 7 ≤ pc (a ||| b)))
    (mapOk : ∀ W ∈ finalists, EndOK W (cost W - 50)) :
    ∀ S ∈ finals, DoneAt S :=
  cat (validTerminal0 table mapOk) (
    cat (validTerminal1 table mapOk) (
    cat (validTerminal2 table mapOk) (
    cat (validTerminal3 table mapOk) (
    cat (validTerminal4 table mapOk) (
    cat (validTerminal5 table mapOk) (
    cat (validTerminal6 table mapOk) (
    cat (validTerminal7 table mapOk) (
    cat (validTerminal8 table mapOk) (
    cat (validTerminal9 table mapOk) (
    cat (validTerminal10 table mapOk) (
    cat (validTerminal11 table mapOk) (
    cat (validTerminal12 table mapOk) (
    cat (validTerminal13 table mapOk) (
    empty))))))))))))))
end EightB.Tail
