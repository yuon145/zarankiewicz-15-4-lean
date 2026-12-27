import JoinPart0
import JoinPart1
import JoinPart2
import JoinPart3
import JoinPart4
import JoinPart5
import JoinPart6
import JoinPart7
import JoinPart8
namespace Phase74
set_option maxRecDepth 40000
set_option maxHeartbeats 30000000
theorem seen19 : generated19 = live444 := by
  have split : side6 = group0 ++ group1 ++ group2 ++ group3 ++ group4 ++ group5 ++ group6 ++ group7 ++ group8 := by rfl
  unfold generated19 tagged19
  rw [split,List.map_append,List.map_append,List.map_append,List.map_append,List.map_append,List.map_append,List.map_append,List.map_append,List.flatMap_append,List.flatMap_append,List.flatMap_append,List.flatMap_append,List.flatMap_append,List.flatMap_append,List.flatMap_append,List.flatMap_append,shard0,shard1,shard2,shard3,shard4,shard5,shard6,shard7,shard8]
  rfl
theorem card19 : side6.length = 54 ∧ side7.length = 54 ∧ side67.length = 21 := by decide +kernel
end Phase74
#print axioms Phase74.seen19
