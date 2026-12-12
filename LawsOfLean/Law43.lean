module

public import LawsOfLean.Core

public section

/-! # Persuasion -/

namespace LawsOfLean.Law43

theorem durable_support :
    ∀ stake cost : Nat, (∀ enthusiasm : Nat, cost ≤ stake + enthusiasm) ↔ cost ≤ stake := by
  intro stake cost
  constructor
  · exact fun h => h 0
  · intros
    omega

def claims : List Claim := [
  { id := "law43.judgment", chapter := .ch 43, section_ := "Judgment",
    text := "Build willing support by understanding what matters to people.",
    kind := .normative, reading := "Advice whose value depends on the goal and circumstances.",
    verdict := .premise },
  { id := "law43.scope", chapter := .ch 43, section_ := "Reversal",
    text := "The closing section offers no reversal of the recommendation.",
    kind := .empirical, reading := "A prediction or qualification offered by Greene. Its frequency would need evidence.",
    verdict := .premise },
  { id := "law43.durable-support", chapter := .ch 43, section_ := "Keys to power",
    text := "A personal stake can sustain participation after initial enthusiasm fades.",
    kind := .argument, reading := "In a simple threshold model, any remaining enthusiasm is nonnegative. A stake covering the cost suffices for continued participation even when excitement drops to zero.",
    prop := some (∀ stake cost : Nat, (∀ enthusiasm : Nat, cost ≤ stake + enthusiasm) ↔ cost ≤ stake),
    verdict := .proved durable_support }
]

end LawsOfLean.Law43
