module

public import LawsOfLean.Core

public section

/-! # Outshining a superior -/

namespace LawsOfLean.Law01

theorem visible_margin :
    ∀ junior senior gift : Nat, gift ≤ junior →
      (junior - gift < senior + gift ↔ junior < senior + 2 * gift) := by intros; omega

def claims : List Claim := [
  { id := "law01.judgment", chapter := .ch 1, section_ := "Judgment",
    text := "Give a superior room to feel more accomplished than you.",
    kind := .normative, reading := "Advice whose value depends on the goal and circumstances.",
    verdict := .premise },
  { id := "law01.scope", chapter := .ch 1, section_ := "Reversal",
    text := "Greene relaxes this advice when the superior is losing power.",
    kind := .empirical, reading := "A prediction or qualification offered by Greene. Its frequency would need evidence.",
    verdict := .premise },
  { id := "law01.visible-margin", chapter := .ch 1, section_ := "Judgment",
    text := "Passing credit upward can reverse a visible lead.",
    kind := .argument, reading := "A point transferred costs the junior one and adds one to the superior. This models perceived credit on a shared scale.",
    prop := some (∀ junior senior gift : Nat, gift ≤ junior →
      (junior - gift < senior + gift ↔ junior < senior + 2 * gift)),
    verdict := .proved visible_margin }
]

end LawsOfLean.Law01
