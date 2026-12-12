module

public import LawsOfLean.Core

public section

/-! # Confidence and rank -/

namespace LawsOfLean.Law34

theorem audience_values :
    ∃ benefit costA costB : Nat, 0 < costA ∧ costA < benefit ∧ benefit < costB := ⟨3, 1, 5, by decide⟩

def claims : List Claim := [
  { id := "law34.judgment", chapter := .ch 34, section_ := "Judgment",
    text := "Carry yourself with confidence if you want to be treated with respect.",
    kind := .normative, reading := "Advice whose value depends on the goal and circumstances.",
    verdict := .premise },
  { id := "law34.scope", chapter := .ch 34, section_ := "Reversal",
    text := "Displays of rank can have the opposite effect where monarchy is resented.",
    kind := .empirical, reading := "A prediction or qualification offered by Greene. Its frequency would need evidence.",
    verdict := .premise },
  { id := "law34.audience-values", chapter := .ch 34, section_ := "Reversal",
    text := "The same public gesture can raise esteem in one audience and lower it in another.",
    kind := .framework, reading := "Compare the same benefit of confidence against audience-specific costs of perceived arrogance.",
    prop := some (∃ benefit costA costB : Nat, 0 < costA ∧ costA < benefit ∧ benefit < costB),
    verdict := .witnessed audience_values }
]

end LawsOfLean.Law34
