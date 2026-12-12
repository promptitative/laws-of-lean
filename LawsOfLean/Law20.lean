module

public import LawsOfLean.Core

public section

/-! # Commitment -/

namespace LawsOfLean.Law20

theorem expiring_options :
    ∀ deadline today : Nat, (today + 1 ≤ deadline → today ≤ deadline) ∧
      (today ≤ deadline ∧ ¬today + 1 ≤ deadline ↔ deadline = today) := by intros; omega

def claims : List Claim := [
  { id := "law20.judgment", chapter := .ch 20, section_ := "Judgment",
    text := "Keep room to choose among competing alliances.",
    kind := .normative, reading := "Advice whose value depends on the goal and circumstances.",
    verdict := .premise },
  { id := "law20.scope", chapter := .ch 20, section_ := "Reversal",
    text := "Waiting too long can turn eager suitors into skeptics who walk away.",
    kind := .empirical, reading := "A prediction or qualification offered by Greene. Its frequency would need evidence.",
    verdict := .premise },
  { id := "law20.expiring-options", chapter := .ch 20, section_ := "Reversal",
    text := "A day of delay can shrink the available set of alliances.",
    kind := .argument, reading := "Each offer has a last valid day. Later acceptance implies earlier availability. An offer at its deadline is lost the next day.",
    prop := some (∀ deadline today : Nat, (today + 1 ≤ deadline → today ≤ deadline) ∧
      (today ≤ deadline ∧ ¬today + 1 ≤ deadline ↔ deadline = today)),
    verdict := .proved expiring_options }
]

end LawsOfLean.Law20
