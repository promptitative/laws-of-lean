module

public import LawsOfLean.Core

public section

/-! # Reasons to help -/

namespace LawsOfLean.Law13

theorem appeals :
    ∃ profit prestige cost : Nat, 0 < prestige ∧ prestige < profit ∧
      cost ≤ profit ∧ profit - cost < prestige := ⟨6, 4, 3, by decide⟩

def claims : List Claim := [
  { id := "law13.judgment", chapter := .ch 13, section_ := "Judgment",
    text := "Show a prospective ally what they stand to gain.",
    kind := .normative, reading := "Advice whose value depends on the goal and circumstances.",
    verdict := .premise },
  { id := "law13.scope", chapter := .ch 13, section_ := "Reversal",
    text := "Some people prefer a chance to display generosity and dislike appeals to greed.",
    kind := .empirical, reading := "A prediction or qualification offered by Greene. Its frequency would need evidence.",
    verdict := .premise },
  { id := "law13.appeals", chapter := .ch 13, section_ := "Reversal",
    text := "The two appeals can work on different people even if both care about their own interests.",
    kind := .framework, reading := "Let helping carry both a material reward and a prestige effect. A public appeal to profit can carry a status cost for one listener.",
    prop := some (∃ profit prestige cost : Nat, 0 < prestige ∧ prestige < profit ∧
      cost ≤ profit ∧ profit - cost < prestige),
    verdict := .witnessed appeals }
]

end LawsOfLean.Law13
