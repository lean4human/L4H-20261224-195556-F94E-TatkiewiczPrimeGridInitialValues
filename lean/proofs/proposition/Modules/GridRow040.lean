import GridCore

theorem Grid.cert040 (row : ℕ) (lo : 40 ≤ row) (hi : row < 50) :
    Grid.certificate row := by
  have cases : row = 40 ∨ row = 41 ∨ row = 42 ∨ row = 43 ∨ row = 44 ∨
    row = 45 ∨ row = 46 ∨ row = 47 ∨ row = 48 ∨ row = 49 := by omega
  rcases cases with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl <;>
    exact Grid.certificate_of_check (by decide +kernel)
