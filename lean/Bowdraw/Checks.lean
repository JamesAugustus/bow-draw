import Bowdraw.Basic

namespace BowDraw

theorem data_A401893 :
    (List.range 48).map (fun i => a (i + 2)) =
      [12, 33, 82, 144, 256, 378, 582, 787, 1108, 1419, 1882, 2316, 2952, 3533, 4366, 5118,
       6172, 7110, 8418, 9567, 11152, 12537, 14422, 16056, 18276, 20185, 22762, 24972, 27928,
       30450, 33822, 36683, 40492, 43719, 47986, 51588, 56352, 60357, 65638, 70074, 75892,
       80766, 87162, 92503, 99496, 105333, 112942, 119280] := by
  decide +kernel

theorem example_base_two :
    (List.range 14).map (fun i => (E 2 (i + 1) : ℤ) - ((i + 1 : ℕ) : ℤ)) =
      [-1, -1, -2, -2, -2, -1, -2, -2, -2, -1, -1, 0, 1, 3] := by
  decide +kernel

theorem scan_two : (scan 2 27).2 = [a 2] := by
  decide +kernel

theorem base_two : ∀ k, k ≤ 27 → (IsBowDraw 2 k ↔ k = 12) :=
  unique_of_scan scan_two

theorem scan_small : ∀ n ∈ Finset.Icc 2 10, (scan n ((n + 1) ^ 3)).2 = [a n] := by
  decide +kernel

end BowDraw
