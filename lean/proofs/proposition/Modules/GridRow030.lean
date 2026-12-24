import GridCore

theorem Grid.cert030 (row : ℕ) (lo : 30 ≤ row) (hi : row < 40) :
    Grid.certificate row := by
  have cases : row = 30 ∨ row = 31 ∨ row = 32 ∨ row = 33 ∨ row = 34 ∨
    row = 35 ∨ row = 36 ∨ row = 37 ∨ row = 38 ∨ row = 39 := by omega
  rcases cases with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl <;>
    exact Grid.certificate_of_check (by decide +kernel)
