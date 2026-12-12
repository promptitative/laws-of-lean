module

public import LawsOfLean.Core

public section

/-! # Timing -/

namespace LawsOfLean.Law35

theorem finish_in_time :
    ∀ start duration deadline : Nat,
      (start + duration ≤ deadline ↔ duration ≤ deadline ∧ start ≤ deadline - duration) := by intros; omega

def claims : List Claim := [
  { id := "law35.judgment", chapter := .ch 35, section_ := "Judgment",
    text := "Learn when to wait and when to act quickly.",
    kind := .normative, reading := "Advice whose value depends on the goal and circumstances.",
    verdict := .premise },
  { id := "law35.scope", chapter := .ch 35, section_ := "Reversal",
    text := "Greene insists that even adaptation requires some control over timing.",
    kind := .empirical, reading := "A prediction or qualification offered by Greene. Its frequency would need evidence.",
    verdict := .premise },
  { id := "law35.finish-in-time", chapter := .ch 35, section_ := "End time",
    text := "Patient preparation leaves a fast finish possible only while enough time remains.",
    kind := .argument, reading := "With a fixed duration for the final step, characterize all admissible starting times, including immediate completion.",
    prop := some (∀ start duration deadline : Nat,
      (start + duration ≤ deadline ↔ duration ≤ deadline ∧ start ≤ deadline - duration)),
    verdict := .proved finish_in_time }
]

end LawsOfLean.Law35
