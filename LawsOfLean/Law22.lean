module

public import LawsOfLean.Core

public section

/-! # Yielding and recovery -/

namespace LawsOfLean.Law22

theorem later_option :
    ∀ recovery closure : Nat,
      (∃ t, recovery ≤ t ∧ t < closure) ↔ recovery < closure := by
  intro r c
  exact ⟨fun ⟨_, h, k⟩ => Nat.lt_of_le_of_lt h k, fun h => ⟨r, Nat.le_refl _, h⟩⟩

def claims : List Claim := [
  { id := "law22.judgment", chapter := .ch 22, section_ := "Judgment",
    text := "When outmatched, preserve the possibility of acting later.",
    kind := .normative, reading := "Advice whose value depends on the goal and circumstances.",
    verdict := .premise },
  { id := "law22.scope", chapter := .ch 22, section_ := "Reversal",
    text := "The other party may refuse to relent. Someone else may benefit from a sacrifice.",
    kind := .empirical, reading := "A prediction or qualification offered by Greene. Its frequency would need evidence.",
    verdict := .premise },
  { id := "law22.later-option", chapter := .ch 22, section_ := "Judgment",
    text := "Recovery must happen while the chance to use it still exists.",
    kind := .argument, reading := "Recovery time is the first usable date, closure is the first unusable one. Include the first and exclude the second.",
    prop := some (∀ recovery closure : Nat,
      (∃ t, recovery ≤ t ∧ t < closure) ↔ recovery < closure),
    verdict := .proved later_option }
]

end LawsOfLean.Law22
