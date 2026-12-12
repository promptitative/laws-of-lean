module

public import LawsOfLean.Core

public section

/-! # Apparent ease -/

namespace LawsOfLean.Law30

theorem partial_disclosure :
    ∀ steps : Nat, (∃ showCount : Nat, 0 < showCount ∧ showCount < steps) ↔ 2 ≤ steps := by
  intro steps
  constructor
  · rintro ⟨n, hn, hs⟩
    omega
  · intro h
    exact ⟨1, by omega⟩

def claims : List Claim := [
  { id := "law30.judgment", chapter := .ch 30, section_ := "Judgment",
    text := "Keep preparation out of sight to make a performance seem effortless.",
    kind := .normative, reading := "Advice whose value depends on the goal and circumstances.",
    verdict := .premise },
  { id := "law30.scope", chapter := .ch 30, section_ := "Reversal",
    text := "For an audience that enjoys the mechanics, disclosing one part of the trick can add to the show.",
    kind := .empirical, reading := "A prediction or qualification offered by Greene. Its frequency would need evidence.",
    verdict := .premise },
  { id := "law30.partial-disclosure", chapter := .ch 30, section_ := "Reversal",
    text := "A demonstration can reveal something and still leave something undisclosed.",
    kind := .argument, reading := "Each unit is an independently explainable step. At least two steps are needed for a proper, nonempty disclosure.",
    prop := some (∀ steps : Nat, (∃ showCount : Nat, 0 < showCount ∧ showCount < steps) ↔ 2 ≤ steps),
    verdict := .proved partial_disclosure }
]

end LawsOfLean.Law30
