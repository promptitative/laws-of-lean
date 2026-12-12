module

public import LawsOfLean.Core

public section

/-! # Group leadership -/

namespace LawsOfLean.Law42

theorem only_link :
    ∀ (routes : List Nat → Prop) (leader : Nat),
      (∀ r, routes r → leader ∈ r) → ¬∃ r, routes r ∧ leader ∉ r := by
  rintro routes leader allThrough ⟨r, hr, avoids⟩
  exact avoids (allThrough r hr)

def claims : List Claim := [
  { id := "law42.judgment", chapter := .ch 42, section_ := "Judgment",
    text := "Look for a central figure behind recurring trouble within a group.",
    kind := .normative, reading := "Advice whose value depends on the goal and circumstances.",
    verdict := .premise },
  { id := "law42.scope", chapter := .ch 42, section_ := "Reversal",
    text := "Exclusion can backfire if that person can rally a new group elsewhere.",
    kind := .empirical, reading := "A prediction or qualification offered by Greene. Its frequency would need evidence.",
    verdict := .premise },
  { id := "law42.only-link", chapter := .ch 42, section_ := "Judgment",
    text := "If every connection between two groups needs a particular intermediary, losing that intermediary disconnects them.",
    kind := .argument, reading := "Represent possible routes as lists of members. The strong assumption is that every viable route contains the same person.",
    prop := some (∀ (routes : List Nat → Prop) (leader : Nat),
      (∀ r, routes r → leader ∈ r) → ¬∃ r, routes r ∧ leader ∉ r),
    verdict := .proved only_link }
]

end LawsOfLean.Law42
