module

public import LawsOfLean.Core

public section

/-! # Predictability -/

namespace LawsOfLean.Law17

theorem finite_history :
    ∀ n : Nat, ∃ a b : Nat → Bool, (∀ i, i < n → a i = b i) ∧ a n ≠ b n := by
  intro n
  refine ⟨fun _ => false, fun i => decide (i = n), ?_, ?_⟩
  · intro i hi
    simp [Nat.ne_of_lt hi]
  · simp

def claims : List Claim := [
  { id := "law17.judgment", chapter := .ch 17, section_ := "Judgment",
    text := "Depart from familiar routines to unsettle expectations.",
    kind := .normative, reading := "Advice whose value depends on the goal and circumstances.",
    verdict := .premise },
  { id := "law17.scope", chapter := .ch 17, section_ := "Reversal",
    text := "A regular pattern can set up a surprise. Erratic behavior can also undermine trust.",
    kind := .empirical, reading := "A prediction or qualification offered by Greene. Its frequency would need evidence.",
    verdict := .premise },
  { id := "law17.finite-history", chapter := .ch 17, section_ := "Reversal",
    text := "No finite run of a pattern forces the next move.",
    kind := .argument, reading := "For any length of past observation, construct two schedules that agree throughout the past and disagree at the next step.",
    prop := some (∀ n : Nat, ∃ a b : Nat → Bool, (∀ i, i < n → a i = b i) ∧ a n ≠ b n),
    verdict := .proved finite_history }
]

end LawsOfLean.Law17
