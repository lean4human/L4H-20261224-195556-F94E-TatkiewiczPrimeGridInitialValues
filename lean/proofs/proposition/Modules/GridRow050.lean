import GridCore

theorem Grid.cert050 (row : ℕ) (lo : 50 ≤ row) (hi : row < 60) :
    Grid.certificate row := by
  have cases : row = 50 ∨ row = 51 ∨ row = 52 ∨ row = 53 ∨ row = 54 ∨
    row = 55 ∨ row = 56 ∨ row = 57 ∨ row = 58 ∨ row = 59 := by omega
  rcases cases with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl <;>
    exact Grid.certificate_of_check (by decide +kernel)
