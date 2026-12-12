module

public import LawsOfLean.Core

public section

/-! # Looking less clever -/

namespace LawsOfLean.Law21

theorem room_between :
    ∀ peer boss : Nat, (∃ me : Nat, peer < me ∧ me < boss) ↔ peer + 2 ≤ boss := by
  intro peer boss
  constructor
  · rintro ⟨me, h, k⟩
    omega
  · intro h
    exact ⟨peer + 1, by omega⟩

def claims : List Claim := [
  { id := "law21.judgment", chapter := .ch 21, section_ := "Judgment",
    text := "Let someone else feel intellectually superior.",
    kind := .normative, reading := "Advice whose value depends on the goal and circumstances.",
    verdict := .premise },
  { id := "law21.scope", chapter := .ch 21, section_ := "Reversal",
    text := "Early in a career the boss may still need evidence that you outperform competitors.",
    kind := .empirical, reading := "A prediction or qualification offered by Greene. Its frequency would need evidence.",
    verdict := .premise },
  { id := "law21.room-between", chapter := .ch 21, section_ := "Reversal",
    text := "A person can appear sharper than their peers while appearing less sharp than their superior.",
    kind := .argument, reading := "On a whole-number scale with strict rankings, exactly when is there room for a middle position?",
    prop := some (∀ peer boss : Nat, (∃ me : Nat, peer < me ∧ me < boss) ↔ peer + 2 ≤ boss),
    verdict := .proved room_between }
]

end LawsOfLean.Law21
