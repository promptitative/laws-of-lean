module

public import LawsOfLean.Core

public section

/-! # Isolation -/

namespace LawsOfLean.Law18

theorem short_retreat :
    ∀ insight daily : Nat, 0 < daily → daily < insight →
      ∃ days : Nat, 1 < days ∧ insight < days * daily := by
  intro insight daily pos better
  refine ⟨insight + 1, by omega, ?_⟩
  have h := Nat.mul_le_mul_left (insight + 1) pos
  rw [Nat.mul_one] at h
  omega

def claims : List Claim := [
  { id := "law18.judgment", chapter := .ch 18, section_ := "Judgment",
    text := "Stay in circulation to preserve access to information.",
    kind := .normative, reading := "Advice whose value depends on the goal and circumstances.",
    verdict := .premise },
  { id := "law18.scope", chapter := .ch 18, section_ := "Reversal",
    text := "Brief solitude can help reflection if a route back remains open.",
    kind := .empirical, reading := "A prediction or qualification offered by Greene. Its frequency would need evidence.",
    verdict := .premise },
  { id := "law18.short-retreat", chapter := .ch 18, section_ := "Reversal",
    text := "A short retreat can pay even if a long one cannot.",
    kind := .argument, reading := "Assume a fixed insight gain and a positive cost per day of lost contact. At some duration the accumulated cost exceeds the gain.",
    prop := some (∀ insight daily : Nat, 0 < daily → daily < insight →
      ∃ days : Nat, 1 < days ∧ insight < days * daily),
    verdict := .proved short_retreat }
]

end LawsOfLean.Law18
