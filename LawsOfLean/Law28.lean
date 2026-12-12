module

public import LawsOfLean.Core

public section

/-! # Boldness -/

namespace LawsOfLean.Law28

theorem timing :
    ∃ gain penalty : Nat, 0 < gain ∧ gain + gain < penalty := ⟨2, 5, by decide⟩

def claims : List Claim := [
  { id := "law28.judgment", chapter := .ch 28, section_ := "Judgment",
    text := "Once committed to action, avoid hesitation.",
    kind := .normative, reading := "Advice whose value depends on the goal and circumstances.",
    verdict := .premise },
  { id := "law28.scope", chapter := .ch 28, section_ := "Reversal",
    text := "Use boldness selectively. A habit of audacity can destroy gains from a timely gesture.",
    kind := .empirical, reading := "A prediction or qualification offered by Greene. Its frequency would need evidence.",
    verdict := .premise },
  { id := "law28.timing", chapter := .ch 28, section_ := "Reversal",
    text := "One bold move can improve the outcome while a second one makes the pair a net loss.",
    kind := .framework, reading := "The first move earns a gain. The next carries the same gain and a larger social penalty. The values illustrate a possibility.",
    prop := some (∃ gain penalty : Nat, 0 < gain ∧ gain + gain < penalty),
    verdict := .witnessed timing }
]

end LawsOfLean.Law28
