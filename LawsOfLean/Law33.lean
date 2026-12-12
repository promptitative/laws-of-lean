module

public import LawsOfLean.Core

public section

/-! # Limits of control -/

namespace LawsOfLean.Law33

theorem overshoot :
    ∀ target capacity response : Nat, target ≤ capacity → capacity < response →
      target ≤ response ∧ ¬(target ≤ response ∧ response ≤ capacity) := by intros; omega

def claims : List Claim := [
  { id := "law33.judgment", chapter := .ch 33, section_ := "Judgment",
    text := "Greene treats a personal vulnerability as a possible source of leverage.",
    kind := .normative, reading := "Advice whose value depends on the goal and circumstances.",
    verdict := .premise },
  { id := "law33.scope", chapter := .ch 33, section_ := "Reversal",
    text := "An emotional reaction can overshoot the intended response.",
    kind := .empirical, reading := "A prediction or qualification offered by Greene. Its frequency would need evidence.",
    verdict := .premise },
  { id := "law33.overshoot", chapter := .ch 33, section_ := "Reversal",
    text := "A reaction can cross a desired threshold and also exceed what the initiator can manage.",
    kind := .argument, reading := "Model a minimum intended response and a maximum manageable one. Exceeding the second also reaches the first when the interval is well ordered.",
    prop := some (∀ target capacity response : Nat, target ≤ capacity → capacity < response →
      target ≤ response ∧ ¬(target ≤ response ∧ response ≤ capacity)),
    verdict := .proved overshoot }
]

end LawsOfLean.Law33
