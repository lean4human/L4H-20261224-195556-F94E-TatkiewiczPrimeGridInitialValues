import Target
import GridCertificates

private theorem Grid.rowCount : mazeTableText.length = 151 := by
  decide +kernel

private theorem Grid.rowWidth (s : String) (hs : s ∈ mazeTableText) :
    (Grid.decode s).length = 75 := by
  obtain ⟨row, hr, rfl⟩ := List.mem_iff_getElem.mp hs
  have h := Grid.cert row (by simpa only [Grid.rowCount] using hr)
  have lengths := congrArg List.length h.2
  simpa only [Grid.data, Grid.coordinates, Grid.tableRow, List.length_map, List.length_range',
    List.getElem?_eq_getElem hr, Option.getD_some] using lengths.symm

private theorem Grid.joinedLength (rows : List String)
    (width : ∀ s ∈ rows, (Grid.decode s).length = 75) :
    (rows.flatMap Grid.decode).length = 75 * rows.length := by
  induction rows with
  | nil => simp
  | cons s rest ih =>
    have hs := width s (by simp)
    have ht := ih (fun t ht => width t (by simp [ht]))
    simp only [List.flatMap_cons, List.length_append, List.length_cons, hs, ht]
    omega

private theorem Grid.fullEntry (n : ℕ) (hn : 1 ≤ n) (hn' : n ≤ 11325) :
    ∃ r c, mazeLabel r c = n ∧ mazeFullTable[n-1]? = some (mazeValue r c) := by
  let row := (n - 1) / 75
  let col := (n - 1) % 75
  have hr : row < 151 := by dsimp [row]; omega
  have hc : col < 75 := Nat.mod_lt _ (by decide)
  have index : 75 * row + col = n - 1 := Nat.div_add_mod (n - 1) 75
  obtain ⟨r, c, hl, hv⟩ := Grid.entry (Grid.cert row hr).1 (Grid.cert row hr).2 hc
  refine ⟨r, c, by omega, ?_⟩
  change (mazeTableText.flatMap Grid.decode)[n - 1]? = some (mazeValue r c)
  rw [← index]
  exact (Grid.get_flatMap Grid.rowWidth row col hc).trans hv

private theorem Grid.prefixEntry (n : ℕ) (hn : 1 ≤ n) (hn' : n ≤ 78) :
    ∃ r c, mazeLabel r c = n ∧ mazeTerms[n-1]? = some (mazeValue r c) := by
  have hl : Grid.labels (Grid.block 0 12) = List.range' 1 78 := by decide +kernel
  have hv : Grid.data (Grid.block 0 12) = mazeTerms := by decide +kernel
  obtain ⟨r, c, ho, he⟩ := Grid.entry hl hv (col := n-1) (by omega)
  exact ⟨r, c, by omega, he⟩

theorem wishpool_solution : wishpool_target_prop := by
  refine ⟨?_, Grid.fullEntry, Grid.prefixEntry, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_⟩
  · change (mazeTableText.flatMap Grid.decode).length = 11325
    rw [Grid.joinedLength _ Grid.rowWidth, Grid.rowCount]
  · decide +kernel
  · have h : mazeValue = Grid.value := funext fun r => funext fun c => (Grid.value_eq r c).symm
    rw [h]
    decide +kernel
  · decide +kernel
  · decide +kernel
  · decide +kernel
  · decide +kernel
  · decide +kernel
  · decide +kernel
