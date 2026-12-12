module

public import LawsOfLean.Core

public section

/-! # Fantasy and patience -/

namespace LawsOfLean.Law32

theorem two_audiences :
    ∃ patient impatient delay : Nat, 0 < impatient ∧ impatient < delay ∧ delay ≤ patient := ⟨5, 2, 3, by decide⟩

def claims : List Claim := [
  { id := "law32.judgment", chapter := .ch 32, section_ := "Judgment",
    text := "Take seriously the attraction of a hopeful story.",
    kind := .normative, reading := "Advice whose value depends on the goal and circumstances.",
    verdict := .premise },
  { id := "law32.scope", chapter := .ch 32, section_ := "Reversal",
    text := "Delaying delivery can exhaust an audience’s patience. Different audiences may give the same storyteller different deadlines.",
    kind := .empirical, reading := "A prediction or qualification offered by Greene. Its frequency would need evidence.",
    verdict := .premise },
  { id := "law32.two-audiences", chapter := .ch 32, section_ := "Reversal",
    text := "A delay one audience accepts can be too long for another.",
    kind := .framework, reading := "The alchemist tells the same story, with the same delay, to groups with different tolerances. The values stand for durations in a common unit.",
    prop := some (∃ patient impatient delay : Nat, 0 < impatient ∧ impatient < delay ∧ delay ≤ patient),
    verdict := .witnessed two_audiences }
]

end LawsOfLean.Law32
