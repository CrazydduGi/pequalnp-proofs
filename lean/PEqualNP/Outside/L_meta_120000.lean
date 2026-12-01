import Mathlib
import PEqualNP.Defs

theorem PEqualNP.Outside.L_meta_120000 : (∃ C : PEqualNP.CircuitLowerBounds.Circuit,
  PEqualNP.MetaComplexity.FanInTwo C ∧
  PEqualNP.MetaComplexity.NestedCover.ReadsBack 10 C ∧
  C.size ≤ 11 ∧
  PEqualNP.Represents.Represents (fun (i : Fin 5) (j : Fin 5) => Nat.testBit 18162886 (5 * i.val + j.val)) C) := by
  refine ⟨⟨[⟨.or, [2, 6]⟩, ⟨.or, [3, 5]⟩, ⟨.or, [4, 8]⟩, ⟨.or, [2, 11]⟩, ⟨.or, [9, 13]⟩, ⟨.and, [10, 11]⟩, ⟨.or, [12, 15]⟩, ⟨.and, [14, 16]⟩, ⟨.or, [14, 16]⟩, ⟨.not, [18]⟩, ⟨.or, [17, 19]⟩], 20⟩, ?_, ?_, ?_, ?_⟩
  · intro g hg
    simp only [List.mem_cons, List.not_mem_nil, or_false] at hg
    rcases hg with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl <;> simp
  · decide
  · decide
  · decide
