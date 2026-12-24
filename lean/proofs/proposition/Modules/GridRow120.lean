import GridCore

theorem Grid.cert120 (row : ℕ) (lo : 120 ≤ row) (hi : row < 130) :
    Grid.certificate row := by
  have cases : row = 120 ∨ row = 121 ∨ row = 122 ∨ row = 123 ∨ row = 124 ∨
    row = 125 ∨ row = 126 ∨ row = 127 ∨ row = 128 ∨ row = 129 := by omega
  rcases cases with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl <;>
    exact Grid.certificate_of_check (by decide +kernel)
