import TailJoin8
import DataTerminal1
import Checkterminal1s0
import Checkterminal1s1
import Checkterminal1s2
import Checkterminal1s3
import Checkterminal1s4
import Checkterminal1s5
import Checkterminal1s6
import Checkterminal1s7
import Checkterminal1s8
import Checkterminal1s9
import Checkterminal1s10
import Checkterminal1s11
import Checkterminal1s12
import Checkterminal1s13
import Checkterminal1s14
import Checkterminal1s15
import Checkterminal1s16
import Checkterminal1s17
import Checkterminal1s18
import Checkterminal1s19
import Checkterminal1s20
import Checkterminal1s21
import Checkterminal1s22
import Checkterminal1s23
import Checkterminal1s24
import Checkterminal1s25
import Checkterminal1s26
import Checkterminal1s27
import Checkterminal1s28

namespace EightB.Tail
theorem validTerminal1
    (table : ∀ (a b : Nat), a < 1024 → b < 1024 →
      ((ok7 a).testBit b = true ↔ 7 ≤ pc (a ||| b)))
    (mapOk : ∀ W ∈ finalists, EndOK W (cost W - 50)) :
    ∀ S ∈ terminal1, DoneAt S :=
  cat (batch_ok table mapOk verified1s0) (
    cat (batch_ok table mapOk verified1s1) (
    cat (batch_ok table mapOk verified1s2) (
    cat (batch_ok table mapOk verified1s3) (
    cat (batch_ok table mapOk verified1s4) (
    cat (batch_ok table mapOk verified1s5) (
    cat (batch_ok table mapOk verified1s6) (
    cat (batch_ok table mapOk verified1s7) (
    cat (batch_ok table mapOk verified1s8) (
    cat (batch_ok table mapOk verified1s9) (
    cat (batch_ok table mapOk verified1s10) (
    cat (batch_ok table mapOk verified1s11) (
    cat (batch_ok table mapOk verified1s12) (
    cat (batch_ok table mapOk verified1s13) (
    cat (batch_ok table mapOk verified1s14) (
    cat (batch_ok table mapOk verified1s15) (
    cat (batch_ok table mapOk verified1s16) (
    cat (batch_ok table mapOk verified1s17) (
    cat (batch_ok table mapOk verified1s18) (
    cat (batch_ok table mapOk verified1s19) (
    cat (batch_ok table mapOk verified1s20) (
    cat (batch_ok table mapOk verified1s21) (
    cat (batch_ok table mapOk verified1s22) (
    cat (batch_ok table mapOk verified1s23) (
    cat (batch_ok table mapOk verified1s24) (
    cat (batch_ok table mapOk verified1s25) (
    cat (batch_ok table mapOk verified1s26) (
    cat (batch_ok table mapOk verified1s27) (
    cat (batch_ok table mapOk verified1s28) (
    empty)))))))))))))))))))))))))))))
end EightB.Tail
