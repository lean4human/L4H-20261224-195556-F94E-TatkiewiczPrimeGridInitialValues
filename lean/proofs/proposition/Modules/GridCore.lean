import Target
import Mathlib.Order.Interval.Finset.Nat
import Mathlib.Data.List.Basic

namespace Grid

def primeFlag (n : ℕ) : Bool :=
  decide (2 ≤ n) && (List.range' 2 (Nat.sqrt n - 1)).all (fun d => n % d != 0)

theorem primeFlag_spec (n : ℕ) : primeFlag n = true ↔ n.Prime := by
  rw [Nat.prime_def_le_sqrt]
  simp only [primeFlag, Bool.and_eq_true, decide_eq_true_eq, List.all_eq_true,
    List.mem_range'_1, bne_iff_ne, Nat.dvd_iff_mod_eq_zero]
  constructor
  · rintro ⟨hn, h⟩
    exact ⟨hn, fun d hlo hhi => h d ⟨hlo, by omega⟩⟩
  · rintro ⟨hn, h⟩
    exact ⟨hn, fun d ⟨hlo, hhi⟩ => h d hlo (by omega)⟩

def mines (r c : ℕ) : Finset (ℕ × ℕ) :=
  ((Finset.Icc (r - 1) (r + 1)).product (Finset.Icc (c - 1) (c + 1))).filter fun p =>
    p ≠ (r, c) ∧ primeFlag (mazeLabel p.1 p.2) = true

theorem mines_eq (r c : ℕ) : mines r c = mazeMines r c := by
  apply Finset.ext
  rintro ⟨i, j⟩
  rw [mines, mazeMines, Finset.mem_filter, Finset.mem_filter]
  simp only [Finset.product_eq_sprod, Finset.mem_product, primeFlag_spec,
    Finset.mem_Icc, Finset.mem_range]
  constructor
  · rintro ⟨⟨⟨a, b⟩, ⟨c, d⟩⟩, e, f⟩
    exact ⟨⟨by omega, by omega⟩, by omega, by omega, e, f⟩
  · rintro ⟨⟨a, b⟩, c, d, e, f⟩
    exact ⟨⟨⟨by omega, by omega⟩, ⟨by omega, by omega⟩⟩, e, f⟩

def value (r c : ℕ) : ℤ :=
  if primeFlag (mazeLabel r c) then -1 else ((mines r c).card : ℤ)

theorem value_eq (r c : ℕ) : value r c = mazeValue r c := by
  simp only [value, mazeValue, mines_eq, primeFlag_spec]

def diag (d : ℕ) : List (ℕ × ℕ) :=
  (List.range (d + 1)).map fun a => if d % 2 = 0 then (d - a, a) else (a, d - a)

def block (start count : ℕ) : List (ℕ × ℕ) :=
  (List.range' start count).flatMap diag

def labels (coords : List (ℕ × ℕ)) : List ℕ :=
  coords.map fun p => mazeLabel p.1 p.2

def data (coords : List (ℕ × ℕ)) : List ℤ :=
  coords.map fun p => value p.1 p.2

def tri (n : ℕ) : ℕ := n * (n + 1) / 2

def coordinate (n : ℕ) : ℕ × ℕ :=
  let d := (Nat.sqrt (8*n+1)-1)/2
  let a := n - tri d
  if d % 2 = 0 then (d-a,a) else (a,d-a)

def coordinates (row : ℕ) : List (ℕ × ℕ) :=
  (List.range' (75 * row) 75).map coordinate

def decode (row : String) : List ℤ :=
  row.toList.map fun ch => if ch = '*' then (-1 : ℤ) else (ch.toNat : ℤ) - 48

def tableRow (row : ℕ) : List ℤ :=
  decode (mazeTableText[row]?.getD "")

def certificate (row : ℕ) : Prop :=
  labels (coordinates row) = List.range' (75 * row + 1) 75 ∧
    data (coordinates row) = tableRow row

def certificateCheck (row : ℕ) : Bool :=
  (labels (coordinates row) == List.range' (75 * row + 1) 75) &&
    (data (coordinates row) == tableRow row)

theorem certificate_of_check {row : ℕ} (h : certificateCheck row = true) :
    certificate row := by
  simpa [certificateCheck, certificate, beq_iff_eq] using h

theorem get_flatMap {rows : List String}
    (width : ∀ s ∈ rows, (decode s).length = 75)
    (row col : ℕ) (hcol : col < 75) :
    (rows.flatMap decode)[75 * row + col]? =
      (decode (rows[row]?.getD ""))[col]? := by
  induction row generalizing rows with
  | zero =>
    cases rows with
    | nil => simp [decode]
    | cons s rest =>
      have hs : (decode s).length = 75 := width s (by simp)
      simp only [List.flatMap_cons, Nat.mul_zero, Nat.zero_add, List.getElem?_cons_zero,
        Option.getD_some, List.getElem?_append_left (show col < (decode s).length by omega)]
  | succ row ih =>
    cases rows with
    | nil => simp [decode]
    | cons s rest =>
      have hs : (decode s).length = 75 := width s (by simp)
      have hle : (decode s).length ≤ 75 * (row + 1) + col := by omega
      rw [List.flatMap_cons, List.getElem?_append_right hle, List.getElem?_cons_succ]
      simpa only [hs, show 75 * (row + 1) + col - 75 = 75 * row + col by omega] using
        ih (fun t ht => width t (by simp [ht]))

theorem entry {coords : List (ℕ × ℕ)} {table : List ℤ} {start count col : ℕ}
    (hl : labels coords = List.range' start count) (hv : data coords = table)
    (hcol : col < count) :
    ∃ r c, mazeLabel r c = start + col ∧ table[col]? = some (mazeValue r c) := by
  have hs : coords.length = count := by simpa [labels] using congrArg List.length hl
  have hi : col < coords.length := by omega
  let p := coords[col]'hi
  refine ⟨p.1, p.2, ?_, ?_⟩
  · have eq := congrArg (fun l : List ℕ => l[col]?) hl
    simp only [labels, List.getElem?_map, List.getElem?_eq_getElem hi, Option.map_some] at eq
    have ht : col < (List.range' start count).length := by simpa using hcol
    rw [List.getElem?_eq_getElem ht, List.getElem_range'] at eq
    simpa [p] using eq
  · rw [← hv, data, List.getElem?_map, List.getElem?_eq_getElem hi, Option.map_some]
    simp [p, value_eq]

end Grid
