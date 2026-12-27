import Graph8
import LinkSound8

namespace EightB

theorem finish8 {W : List Nat} {D n : Nat} {c : Tree8}
    {tasks : List (List Nat × Nat × Nat)} {ends : List (List Nat)}
    (h : check8 12 W D n c = true)
    (r : tasks8 12 c = tasks) (e : leaves8 12 W n c = ends)
    (hr : Universal8 task8_ok tasks) (he : Universal8 DoneAt ends) :
    Complete W D n := by
  apply tree_sound 12 W D n c h
  · rw [r]
    exact hr
  · rw [e]
    exact he

end EightB
