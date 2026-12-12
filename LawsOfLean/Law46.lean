module

public import LawsOfLean.Core

public section

/-! # Envy -/

namespace LawsOfLean.Law46

theorem relative_gain :
    ∀ initial loss : Nat, 0 < loss → 2 * loss ≤ initial →
      initial - 2 * loss < initial - loss ∧ initial - loss < initial := by intros; omega

def claims : List Claim := [
  { id := "law46.judgment", chapter := .ch 46, section_ := "Judgment",
    text := "Make a harmless imperfection visible if success attracts envy.",
    kind := .normative, reading := "Advice whose value depends on the goal and circumstances.",
    verdict := .premise },
  { id := "law46.scope", chapter := .ch 46, section_ := "Reversal",
    text := "Once envy is entrenched, conspicuous efforts to placate someone may make matters worse.",
    kind := .empirical, reading := "A prediction or qualification offered by Greene. Its frequency would need evidence.",
    verdict := .premise },
  { id := "law46.relative-gain", chapter := .ch 46, section_ := "Parable of the two petitioners",
    text := "In the parable, an envious person can improve their relative position while personally losing.",
    kind := .argument, reading := "Both start equal. If one incurs a positive loss and the other incurs twice as much, the first finishes ahead. This explains the incentive without endorsing it.",
    prop := some (∀ initial loss : Nat, 0 < loss → 2 * loss ≤ initial →
      initial - 2 * loss < initial - loss ∧ initial - loss < initial),
    verdict := .proved relative_gain }
]

end LawsOfLean.Law46
