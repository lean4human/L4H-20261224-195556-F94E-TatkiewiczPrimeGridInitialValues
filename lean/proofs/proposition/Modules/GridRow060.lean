import GridCore

theorem Grid.cert060 (row : ℕ) (lo : 60 ≤ row) (hi : row < 70) :
    Grid.certificate row := by
  have cases : row = 60 ∨ row = 61 ∨ row = 62 ∨ row = 63 ∨ row = 64 ∨
    row = 65 ∨ row = 66 ∨ row = 67 ∨ row = 68 ∨ row = 69 := by omega
  rcases cases with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl <;>
    exact Grid.certificate_of_check (by decide +kernel)
