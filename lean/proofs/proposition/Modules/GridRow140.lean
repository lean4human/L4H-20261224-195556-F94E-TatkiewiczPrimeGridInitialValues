import GridCore

theorem Grid.cert140 (row : ℕ) (lo : 140 ≤ row) (hi : row < 150) :
    Grid.certificate row := by
  have cases : row = 140 ∨ row = 141 ∨ row = 142 ∨ row = 143 ∨ row = 144 ∨
    row = 145 ∨ row = 146 ∨ row = 147 ∨ row = 148 ∨ row = 149 := by omega
  rcases cases with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl <;>
    exact Grid.certificate_of_check (by decide +kernel)
