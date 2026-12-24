import GridCore

theorem Grid.cert090 (row : ℕ) (lo : 90 ≤ row) (hi : row < 100) :
    Grid.certificate row := by
  have cases : row = 90 ∨ row = 91 ∨ row = 92 ∨ row = 93 ∨ row = 94 ∨
    row = 95 ∨ row = 96 ∨ row = 97 ∨ row = 98 ∨ row = 99 := by omega
  rcases cases with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl <;>
    exact Grid.certificate_of_check (by decide +kernel)
