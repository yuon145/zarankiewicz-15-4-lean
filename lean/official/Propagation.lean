import LeapsInBounds.Statements.Zarankiewicz
import Mathlib.Data.Fintype.BigOperators

/- Row deletion on rectangular boards. This module is independent of the Z15 proof. -/
namespace Z15Propagation
open LeapsInBounds.Zarankiewicz

def forbidden {r c : ℕ} (t : ℕ) (M : Fin r → Fin c → Bool) : Prop :=
  ∃ A : Finset (Fin r), ∃ B : Finset (Fin c), A.card = t ∧ B.card = t ∧
    ∀ i ∈ A, ∀ j ∈ B, M i j = true

def weight {r c : ℕ} (M : Fin r → Fin c → Bool) : ℕ :=
  ∑ i, ∑ j, if M i j = true then 1 else 0

def rectangleUpper (r c t k : ℕ) : Prop :=
  ∀ M : Fin r → Fin c → Bool, ¬ forbidden t M → weight M ≤ k

theorem square (n t k : ℕ) : rectangleUpper n n t k ↔ UpperBound n t k := by
  have eq (M : Fin n → Fin n → Bool) : weight M = ones M := by
    unfold weight ones
    rw [Finset.card_filter, Fintype.sum_prod_type]
  unfold rectangleUpper UpperBound
  simp only [eq]
  rfl

theorem transpose {r c t k : ℕ} (h : rectangleUpper r c t k) :
    rectangleUpper c r t k := by
  intro M safe
  have ht := h (fun i j => M j i) (by
    rintro ⟨A,B,a,b,f⟩
    exact safe ⟨B,A,b,a,fun j hj i hi => f i hi j hj⟩)
  unfold weight at *
  rw [Finset.sum_comm]
  exact ht

private theorem mono {n : ℕ} (f g : Fin n → ℕ) (pointwise : ∀ i, f i ≤ g i) :
    ∀ s : Finset (Fin n), (∑ i ∈ s, f i) ≤ ∑ i ∈ s, g i := by
  intro s
  induction s using Finset.induction_on with
  | empty => simp
  | @insert i s hi ih =>
    rw [Finset.sum_insert hi, Finset.sum_insert hi]
    exact Nat.add_le_add (pointwise i) ih

private theorem finConst (n x : ℕ) : (∑ _i : Fin n, x) = n * x := by
  rw [Finset.sum_const, Finset.card_univ, Fintype.card_fin]
  rfl

/-- Sum the inequalities from deleting each row. Each entry survives r deletions. -/
theorem grow {r c t k l : ℕ} (h : rectangleUpper r c t k)
    (arith : (r + 1) * k < r * (l + 1)) : rectangleUpper (r + 1) c t l := by
  intro M safe
  let f : Fin (r + 1) → ℕ := fun i => ∑ j, if M i j = true then 1 else 0
  have pointwise (i : Fin (r + 1)) : weight M ≤ f i + k := by
    let e := Fin.succAboveEmb i
    have hs : ¬ forbidden t (fun a b => M (e a) b) := by
      rintro ⟨A,B,hA,hB,hm⟩
      refine safe ⟨A.map e, B, (Finset.card_map e).trans hA, hB, ?_⟩
      intro x hx
      obtain ⟨a,ha,rfl⟩ := Finset.mem_map.mp hx
      exact hm a ha
    change (∑ a, f a) ≤ f i + k
    rw [Fin.univ_succAbove r i, Finset.sum_cons, Finset.sum_map]
    exact Nat.add_le_add_left (h _ hs) (f i)
  have tot := mono (fun _ => weight M) (fun i => f i + k) pointwise Finset.univ
  rw [finConst, Finset.sum_add_distrib, finConst] at tot
  change (r + 1) * weight M ≤ weight M + (r + 1) * k at tot
  rw [Nat.succ_mul, Nat.add_comm (weight M)] at tot
  have lim : r * weight M ≤ (r + 1) * k := Nat.le_of_add_le_add_right tot
  apply Nat.le_of_not_gt
  intro bad
  exact Nat.not_lt_of_ge ((Nat.mul_le_mul_left r bad).trans lim) arith

theorem bound15x16 (h : UpperBound 15 4 145) : rectangleUpper 15 16 4 154 :=
  transpose (grow ((square 15 4 145).mpr h) (by decide))

theorem bound16 (h : UpperBound 15 4 145) : UpperBound 16 4 164 :=
  (square 16 4 164).mp (grow (bound15x16 h) (by decide))

theorem bound16x17 (h : UpperBound 15 4 145) : rectangleUpper 16 17 4 174 :=
  transpose (grow ((square 16 4 164).mpr (bound16 h)) (by decide))

theorem bound17 (h : UpperBound 15 4 145) : UpperBound 17 4 184 :=
  (square 17 4 184).mp (grow (bound16x17 h) (by decide))

end Z15Propagation
#check @Z15Propagation.bound16
#check @Z15Propagation.bound17
#print axioms Z15Propagation.bound16
#print axioms Z15Propagation.bound17
