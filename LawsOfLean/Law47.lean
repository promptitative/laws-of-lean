module

public import LawsOfLean.Core

public section

/-! # Stopping after success -/

namespace LawsOfLean.Law47

theorem stop :
    ∀ goal done : Nat → Prop, (∀ i, goal i → done i) →
      (∀ i, done i → goal i) → goal = done := by
  intro goal done complete bounded
  funext i
  exact propext ⟨complete i, bounded i⟩

def claims : List Claim := [
  { id := "law47.judgment", chapter := .ch 47, section_ := "Judgment",
    text := "Set the goal in advance so success does not tempt you to go beyond it.",
    kind := .normative, reading := "Advice whose value depends on the goal and circumstances.",
    verdict := .premise },
  { id := "law47.scope", chapter := .ch 47, section_ := "Reversal",
    text := "The reversal distinguishes finishing the original contest from entering new ones.",
    kind := .empirical, reading := "A prediction or qualification offered by Greene. Its frequency would need evidence.",
    verdict := .premise },
  { id := "law47.stop", chapter := .ch 47, section_ := "Reversal",
    text := "Completing every original task and taking on no additional tasks fixes the stopping point.",
    kind := .argument, reading := "Let the goal and the completed set be predicates. The two directions of inclusion rule out both omissions and expansion.",
    prop := some (∀ goal done : Nat → Prop, (∀ i, goal i → done i) →
      (∀ i, done i → goal i) → goal = done),
    verdict := .proved stop }
]

end LawsOfLean.Law47
