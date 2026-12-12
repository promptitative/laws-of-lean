module

public import LawsOfLean.Core

public section

/-! # Public convention -/

namespace LawsOfLean.Law38

theorem two_audiences :
    ∃ belief : Bool, ∃ says : Bool → Bool, says true = belief ∧ says false ≠ belief := ⟨true, id, rfl, by decide⟩

def claims : List Claim := [
  { id := "law38.judgment", chapter := .ch 38, section_ := "Judgment",
    text := "Be selective about where you express unconventional opinions.",
    kind := .normative, reading := "Advice whose value depends on the goal and circumstances.",
    verdict := .premise },
  { id := "law38.scope", chapter := .ch 38, section_ := "Reversal",
    text := "An established public figure or a successful satirist may profit from standing out.",
    kind := .empirical, reading := "A prediction or qualification offered by Greene. Its frequency would need evidence.",
    verdict := .premise },
  { id := "law38.two-audiences", chapter := .ch 38, section_ := "Judgment",
    text := "Someone can blend into one audience and stand out before another without changing their beliefs.",
    kind := .framework, reading := "Hold one opinion fixed. Switch whether the speaker shares it when the audience changes.",
    prop := some (∃ belief : Bool, ∃ says : Bool → Bool, says true = belief ∧ says false ≠ belief),
    verdict := .witnessed two_audiences }
]

end LawsOfLean.Law38
