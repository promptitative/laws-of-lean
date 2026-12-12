module

public import LawsOfLean.Core

public section

/-! # Court etiquette -/

namespace LawsOfLean.Law24

theorem notice :
    ∀ seen excessive : Nat, (∃ v, seen ≤ v ∧ v < excessive) ↔ seen < excessive := by
  intro a b
  constructor
  · rintro ⟨v, hv, he⟩
    omega
  · intro h
    exact ⟨a, by omega⟩

def claims : List Claim := [
  { id := "law24.judgment", chapter := .ch 24, section_ := "Judgment",
    text := "Cultivate influence without conspicuous self-promotion.",
    kind := .normative, reading := "Advice whose value depends on the goal and circumstances.",
    verdict := .premise },
  { id := "law24.scope", chapter := .ch 24, section_ := "The laws of court politics",
    text := "A courtier must get noticed while avoiding a display that provokes others.",
    kind := .empirical, reading := "A prediction or qualification offered by Greene. Its frequency would need evidence.",
    verdict := .premise },
  { id := "law24.trust", chapter := .ch 24, section_ := "A warning",
    text := "In the closing story, Napoleon loses trust in Talleyrand after discovering the staged entertainment.",
    kind := .empirical, reading := "Record the outcome of the story separately from the general recommendation.",
    verdict := .premise },
  { id := "law24.notice", chapter := .ch 24, section_ := "The laws of court politics",
    text := "The courtier can be visible and restrained only if the audience leaves room between its thresholds.",
    kind := .argument, reading := "Use a minimum for recognition and an exclusive ceiling for embarrassment on the same visibility scale.",
    prop := some (∀ seen excessive : Nat, (∃ v, seen ≤ v ∧ v < excessive) ↔ seen < excessive),
    verdict := .proved notice }
]

end LawsOfLean.Law24
