module

public import LawsOfLean.Core

public section

/-! # Emotion and display -/

namespace LawsOfLean.Law39

theorem display :
    ∃ felt acted : Bool, felt ≠ acted ∧ (felt || acted) = (acted || felt) ∧
      (felt || acted) = true := ⟨false, true, by decide⟩

def claims : List Claim := [
  { id := "law39.judgment", chapter := .ch 39, section_ := "Judgment",
    text := "Keep your own judgment clear when others lose their temper.",
    kind := .normative, reading := "Advice whose value depends on the goal and circumstances.",
    verdict := .premise },
  { id := "law39.scope", chapter := .ch 39, section_ := "Reversal",
    text := "An occasional display of anger can be deliberate, and repeated displays can lose force.",
    kind := .empirical, reading := "A prediction or qualification offered by Greene. Its frequency would need evidence.",
    verdict := .premise },
  { id := "law39.display", chapter := .ch 39, section_ := "Reversal",
    text := "A controlled display and a loss of control need not look different to an observer.",
    kind := .framework, reading := "Model an observer who sees an outburst whenever anger is felt or acted. Choose two different underlying states with the same visible signal.",
    prop := some (∃ felt acted : Bool, felt ≠ acted ∧ (felt || acted) = (acted || felt) ∧
      (felt || acted) = true),
    verdict := .witnessed display }
]

end LawsOfLean.Law39
