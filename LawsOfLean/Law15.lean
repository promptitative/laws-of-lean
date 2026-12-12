module

public import LawsOfLean.Core

public section

/-! # The end of a rivalry -/

namespace LawsOfLean.Law15

theorem resentment :
    ∃ capacity : Nat → Nat, ∃ grudge : Nat → Bool,
      capacity 0 = 0 ∧ 0 < capacity 1 ∧ grudge 0 = true ∧ grudge 1 = true := ⟨id, fun _ => true, rfl, by decide, rfl, rfl⟩

def claims : List Claim := [
  { id := "law15.judgment", chapter := .ch 15, section_ := "Judgment",
    text := "Treat the possibility of a rival’s return as an unresolved risk.",
    kind := .normative, reading := "Advice whose value depends on the goal and circumstances.",
    verdict := .premise },
  { id := "law15.scope", chapter := .ch 15, section_ := "Reversal",
    text := "The text also describes bitterness persisting after a decisive defeat.",
    kind := .empirical, reading := "A prediction or qualification offered by Greene. Its frequency would need evidence.",
    verdict := .premise },
  { id := "law15.resentment", chapter := .ch 15, section_ := "Reversal",
    text := "Loss of influence today can coexist with a continuing grievance and a later return.",
    kind := .framework, reading := "Separate present capacity, later capacity and motivation. The example only establishes that the three conditions can coexist.",
    prop := some (∃ capacity : Nat → Nat, ∃ grudge : Nat → Bool,
      capacity 0 = 0 ∧ 0 < capacity 1 ∧ grudge 0 = true ∧ grudge 1 = true),
    verdict := .witnessed resentment }
]

end LawsOfLean.Law15
