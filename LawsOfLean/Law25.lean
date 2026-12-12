module

public import LawsOfLean.Core

public section

/-! # A public identity -/

namespace LawsOfLean.Law25

theorem natural :
    ∃ initial rehearsals : Nat, 0 < initial ∧ 0 < rehearsals ∧
      initial - rehearsals = (0 : Nat) - 0 := ⟨4, 4, by decide⟩

def claims : List Claim := [
  { id := "law25.judgment", chapter := .ch 25, section_ := "Judgment",
    text := "Shape how others see you instead of accepting an assigned role.",
    kind := .normative, reading := "Advice whose value depends on the goal and circumstances.",
    verdict := .premise },
  { id := "law25.scope", chapter := .ch 25, section_ := "Reversal",
    text := "A natural appearance can itself take rehearsal. Overacting can spoil the effect.",
    kind := .empirical, reading := "A prediction or qualification offered by Greene. Its frequency would need evidence.",
    verdict := .premise },
  { id := "law25.natural", chapter := .ch 25, section_ := "Reversal",
    text := "A polished performance can look as spontaneous as an unrehearsed one.",
    kind := .framework, reading := "The audience observes pauses in a delivery. A speaker who needs practice can eliminate as many pauses as practice removes.",
    prop := some (∃ initial rehearsals : Nat, 0 < initial ∧ 0 < rehearsals ∧
      initial - rehearsals = (0 : Nat) - 0),
    verdict := .witnessed natural }
]

end LawsOfLean.Law25
