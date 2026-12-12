import Bowdraw.EvenDepth
import Bowdraw.OddDepth

namespace BowDraw

theorem small_depth_two : ∀ k ∈ Finset.Icc 1 14,
    k ≤ E 2 k + 2 ∧ (E 2 k + 2 = k ↔ k ∈ ({3, 4, 5, 7, 8, 9} : Finset ℕ)) := by
  decide +kernel

theorem depth_two (k : ℕ) (hk : 1 ≤ k) :
    k ≤ E 2 k + 2 ∧ (E 2 k + 2 = k ↔ k ∈ ({3, 4, 5, 7, 8, 9} : Finset ℕ)) := by
  by_cases h : k ≤ 14
  · exact small_depth_two k (Finset.mem_Icc.mpr ⟨hk, h⟩)
  · have g := above_fifteen k (by omega)
    refine ⟨by omega, ⟨fun e => by omega, fun m => ?_⟩⟩
    simp only [Finset.mem_insert, Finset.mem_singleton] at m
    omega

end BowDraw
