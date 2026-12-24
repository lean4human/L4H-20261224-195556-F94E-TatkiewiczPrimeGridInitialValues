import GridRow000
import GridRow010
import GridRow020
import GridRow030
import GridRow040
import GridRow050
import GridRow060
import GridRow070
import GridRow080
import GridRow090
import GridRow100
import GridRow110
import GridRow120
import GridRow130
import GridRow140
import GridRow150

theorem Grid.cert (row : ℕ) (h : row < 151) : Grid.certificate row := by
  by_cases h10 : row < 10
  · exact Grid.cert000 row (by omega) h10
  by_cases h20 : row < 20
  · exact Grid.cert010 row (by omega) h20
  by_cases h30 : row < 30
  · exact Grid.cert020 row (by omega) h30
  by_cases h40 : row < 40
  · exact Grid.cert030 row (by omega) h40
  by_cases h50 : row < 50
  · exact Grid.cert040 row (by omega) h50
  by_cases h60 : row < 60
  · exact Grid.cert050 row (by omega) h60
  by_cases h70 : row < 70
  · exact Grid.cert060 row (by omega) h70
  by_cases h80 : row < 80
  · exact Grid.cert070 row (by omega) h80
  by_cases h90 : row < 90
  · exact Grid.cert080 row (by omega) h90
  by_cases h100 : row < 100
  · exact Grid.cert090 row (by omega) h100
  by_cases h110 : row < 110
  · exact Grid.cert100 row (by omega) h110
  by_cases h120 : row < 120
  · exact Grid.cert110 row (by omega) h120
  by_cases h130 : row < 130
  · exact Grid.cert120 row (by omega) h130
  by_cases h140 : row < 140
  · exact Grid.cert130 row (by omega) h140
  by_cases h150 : row < 150
  · exact Grid.cert140 row (by omega) h150
  exact Grid.cert150 row (by omega) h
