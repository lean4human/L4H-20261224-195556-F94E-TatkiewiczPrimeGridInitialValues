import GridCore

theorem Grid.cert110 (row : ℕ) (lo : 110 ≤ row) (hi : row < 120) :
    Grid.certificate row := by
  have cases : row = 110 ∨ row = 111 ∨ row = 112 ∨ row = 113 ∨ row = 114 ∨
    row = 115 ∨ row = 116 ∨ row = 117 ∨ row = 118 ∨ row = 119 := by omega
  rcases cases with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl <;>
    exact Grid.certificate_of_check (by decide +kernel)
