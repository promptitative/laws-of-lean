module

public import LawsOfLean.Core

public section

/-! # Planning for the end -/

namespace LawsOfLean.Law29

theorem branching_plan :
    ∀ (Route : Type) (reaches : Bool → Route → Prop),
      (∀ s, ∃ r, reaches s r) → ∃ plan : Bool → Route, ∀ s, reaches s (plan s) := by
  intro Route reaches possible
  obtain ⟨left, hl⟩ := possible false
  obtain ⟨right, hr⟩ := possible true
  exact ⟨fun s => if s then right else left, fun s => by cases s; exact hl; exact hr⟩

def claims : List Claim := [
  { id := "law29.judgment", chapter := .ch 29, section_ := "Judgment",
    text := "Choose an end point and consider the obstacles before starting.",
    kind := .normative, reading := "Advice whose value depends on the goal and circumstances.",
    verdict := .premise },
  { id := "law29.scope", chapter := .ch 29, section_ := "Reversal",
    text := "A plan should include alternatives that preserve a goal as circumstances change.",
    kind := .empirical, reading := "A prediction or qualification offered by Greene. Its frequency would need evidence.",
    verdict := .premise },
  { id := "law29.branching-plan", chapter := .ch 29, section_ := "Reversal",
    text := "A route for each of two circumstances gives one complete conditional plan.",
    kind := .argument, reading := "Both branches are feasible, the situation is observable before choosing, and both routes serve the same goal. This is a change in quantifier order for a policy.",
    prop := some (∀ (Route : Type) (reaches : Bool → Route → Prop),
      (∀ s, ∃ r, reaches s r) → ∃ plan : Bool → Route, ∀ s, reaches s (plan s)),
    verdict := .proved branching_plan }
]

end LawsOfLean.Law29
