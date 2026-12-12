module

public import LawsOfLean.Core

public section

/-! # Taking the initiative -/

namespace LawsOfLean.Law08

theorem cost_of_waiting :
    ∀ host guest effort recovery : Int,
      (host - guest < host - (guest - effort + recovery) ↔ recovery < effort) := by intros; omega

def claims : List Claim := [
  { id := "law08.judgment", chapter := .ch 8, section_ := "Judgment",
    text := "Draw the other party to you when the effort of coming weakens their position.",
    kind := .normative, reading := "Advice whose value depends on the goal and circumstances.",
    verdict := .premise },
  { id := "law08.scope", chapter := .ch 8, section_ := "Reversal",
    text := "The reversal favors speed when delay gives the other side time to recover.",
    kind := .empirical, reading := "A prediction or qualification offered by Greene. Its frequency would need evidence.",
    verdict := .premise },
  { id := "law08.cost-of-waiting", chapter := .ch 8, section_ := "Reversal",
    text := "Waiting can improve or erode a relative advantage.",
    kind := .argument, reading := "The visitor spends effort but can also recover during the delay. Hold the host fixed and compare the two changes.",
    prop := some (∀ host guest effort recovery : Int,
      (host - guest < host - (guest - effort + recovery) ↔ recovery < effort)),
    verdict := .proved cost_of_waiting }
]

end LawsOfLean.Law08
