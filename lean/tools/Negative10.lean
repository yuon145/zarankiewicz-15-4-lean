import W10Tree0000
import EL0008
import EL1304

namespace Negative10
open Nine.Wide Nine.Wide.Leaves Nine.Wide.Walks
set_option maxHeartbeats 0
set_option maxRecDepth 100000

def dropFirst : Walk → Walk
  | .node m kids => .node m kids.tail
  | t => t

theorem parent_valid : checkWalk deps0000 [1536] 0x100010117000101170117177e000101170117177e0117177e177e7ee8000101170117177e0117177e177e7ee80117177e177e7ee8177e7ee87ee8e880000101170117177f0117177f177f7ffe0117177f177f7ffe177f7ffe7ffefee80117177f177f7ffe177f7ffe7ffefee8177f7ffe7ffefee87ffefee8fee8e880000101170117177f0117177f177f7ffe0117177f177f7ffe177f7ffe7ffefee80117177f177f7ffe177f7ffe7ffefee8177f7ffe7ffefee87ffefee8fee8e8800117177f177f7fff177f7fff7ffffffe177f7fff7ffffffe7ffffffefffefee8177f7fff7ffffffe7ffffffefffefee87ffffffefffefee8fffefee8fee8e880 15 walk0000 = true := valid0000
theorem missing_child : checkWalk deps0000 [1536] 0x100010117000101170117177e000101170117177e0117177e177e7ee8000101170117177e0117177e177e7ee80117177e177e7ee8177e7ee87ee8e880000101170117177f0117177f177f7ffe0117177f177f7ffe177f7ffe7ffefee80117177f177f7ffe177f7ffe7ffefee8177f7ffe7ffefee87ffefee8fee8e880000101170117177f0117177f177f7ffe0117177f177f7ffe177f7ffe7ffefee80117177f177f7ffe177f7ffe7ffefee8177f7ffe7ffefee87ffefee8fee8e8800117177f177f7fff177f7fff7ffffffe177f7fff7ffffffe7ffffffefffefee8177f7fff7ffffffe7ffffffefffefee87ffffffefffefee8fffefee8fee8e880 15 (dropFirst walk0000) = false := by decide +kernel
theorem wrong_link : checkWalk [([1], 5)] [1] 7 2 (.link 0) = false := by decide +kernel
theorem wrong_leaf : checkWalk [] (terminal 0) 0 1 (.done 1) = false := by decide +kernel
theorem short_leaf : checkWalk [] [1, 2] 0 1 (.done 0) = false := by decide +kernel

def sp : Cert := data8[1]'(by decide)
def ex : Cert := data1304[0]'(by decide)
theorem extra_valid : testsOne (terminal 9) sp = true := by decide +kernel
theorem ordinary_valid : testsOne (terminal 1304) ex = true := by decide +kernel
theorem missing_pair : testsOne (terminal 9) {sp with pairs := []} = false := by decide +kernel
theorem swapped_support : testsOne (terminal 9) {sp with allow := 16131} = false := by decide +kernel
theorem no_inner : testsOne (terminal 1304) {ex with cuts := []} = false := by decide +kernel
theorem bad_cut : testsOne (terminal 1304) {ex with cuts := 0::ex.cuts} = false := by decide +kernel
theorem missing_plan : testsOne (terminal 1304) {ex with plans := ex.plans.tail} = false := by decide +kernel
theorem impossible_empty : testsOne (terminal 1304)
    {ex with plans := ex.plans.map (fun p => (p.1, .mk [] []))} = false := by decide +kernel
end Negative10
#print axioms Negative10.parent_valid
#print axioms Negative10.missing_child
#print axioms Negative10.wrong_link
#print axioms Negative10.wrong_leaf
#print axioms Negative10.short_leaf
#print axioms Negative10.extra_valid
#print axioms Negative10.ordinary_valid
#print axioms Negative10.missing_pair
#print axioms Negative10.swapped_support
#print axioms Negative10.no_inner
#print axioms Negative10.bad_cut
#print axioms Negative10.missing_plan
#print axioms Negative10.impossible_empty
