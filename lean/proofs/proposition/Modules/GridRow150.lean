import GridCore

theorem Grid.cert150 (row : ℕ) (lo : 150 ≤ row) (hi : row < 151) :
    Grid.certificate row := by
  have eq : row = 150 := by omega
  subst row
  exact Grid.certificate_of_check (by decide +kernel)
