module

public import LawsOfLean.Core

public section

/-! # Mirroring -/

namespace LawsOfLean.Law44

theorem surface :
    ∀ (classify : Nat → Bool) (a b : Nat),
      a = b → ¬(classify a = true ∧ classify b = false) := by
  rintro classify a b rfl ⟨ha, hb⟩
  simp [ha] at hb

def claims : List Claim := [
  { id := "law44.judgment", chapter := .ch 44, section_ := "Judgment",
    text := "Greene describes imitation as a way to unsettle a rival or create a sense of affinity.",
    kind := .normative, reading := "Advice whose value depends on the goal and circumstances.",
    verdict := .premise },
  { id := "law44.scope", chapter := .ch 44, section_ := "Warning on mirrored situations",
    text := "A resemblance to an earlier public figure can trigger unwanted associations.",
    kind := .empirical, reading := "A prediction or qualification offered by Greene. Its frequency would need evidence.",
    verdict := .premise },
  { id := "law44.surface", chapter := .ch 44, section_ := "Warning on mirrored situations",
    text := "A shared outward feature need not identify what lies behind it.",
    kind := .argument, reading := "A classifier that sees only the shared feature must give the two people the same answer. It cannot correctly assign distinct histories to both.",
    prop := some (∀ (classify : Nat → Bool) (a b : Nat),
      a = b → ¬(classify a = true ∧ classify b = false)),
    verdict := .proved surface }
]

end LawsOfLean.Law44
