import GridCore

theorem Grid.cert020 (row : ℕ) (lo : 20 ≤ row) (hi : row < 30) :
    Grid.certificate row := by
  have cases : row = 20 ∨ row = 21 ∨ row = 22 ∨ row = 23 ∨ row = 24 ∨
    row = 25 ∨ row = 26 ∨ row = 27 ∨ row = 28 ∨ row = 29 := by omega
  rcases cases with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl <;>
    exact Grid.certificate_of_check (by decide +kernel)
