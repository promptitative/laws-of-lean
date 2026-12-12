module

public import LawsOfLean.Core

public section

/-! # Information quality -/

namespace LawsOfLean.Law14

theorem ambiguous_report :
    ¬∃ read : Bool → Bool, ∀ fact : Bool,
      read fact = fact ∧ read (!fact) = fact := by
  rintro ⟨read, h⟩
  have a : read true = false := (h false).2
  have b := (h true).1
  simp [a] at b

def claims : List Claim := [
  { id := "law14.judgment", chapter := .ch 14, section_ := "Judgment",
    text := "Learn about other people through ordinary conversation.",
    kind := .normative, reading := "Advice whose value depends on the goal and circumstances.",
    verdict := .premise },
  { id := "law14.scope", chapter := .ch 14, section_ := "Reversal",
    text := "A source can deliberately supply a false report.",
    kind := .empirical, reading := "A prediction or qualification offered by Greene. Its frequency would need evidence.",
    verdict := .premise },
  { id := "law14.ambiguous-report", chapter := .ch 14, section_ := "Reversal",
    text := "A true report and a false one can sound identical.",
    kind := .argument, reading := "A Boolean report either matches the fact or reverses it. No decoder of the report alone can always recover the fact without knowing which relation holds.",
    prop := some (¬∃ read : Bool → Bool, ∀ fact : Bool,
      read fact = fact ∧ read (!fact) = fact),
    verdict := .proved ambiguous_report }
]

end LawsOfLean.Law14
