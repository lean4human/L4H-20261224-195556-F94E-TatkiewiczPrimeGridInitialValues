import GridCore

theorem Grid.cert100 (row : ℕ) (lo : 100 ≤ row) (hi : row < 110) :
    Grid.certificate row := by
  have cases : row = 100 ∨ row = 101 ∨ row = 102 ∨ row = 103 ∨ row = 104 ∨
    row = 105 ∨ row = 106 ∨ row = 107 ∨ row = 108 ∨ row = 109 := by omega
  rcases cases with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl <;>
    exact Grid.certificate_of_check (by decide +kernel)
