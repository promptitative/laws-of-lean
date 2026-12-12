module

public import LawsOfLean.Core

public section

/-! # Attention -/

namespace LawsOfLean.Law06

theorem audience_fatigue :
    ∀ reach more bored lost : Nat, bored + lost ≤ reach + more →
      more < lost → reach + more - (bored + lost) < reach - bored := by intros; omega

def claims : List Claim := [
  { id := "law06.judgment", chapter := .ch 6, section_ := "Judgment",
    text := "Seek visibility when obscurity would otherwise keep you out of consideration.",
    kind := .normative, reading := "Advice whose value depends on the goal and circumstances.",
    verdict := .premise },
  { id := "law06.scope", chapter := .ch 6, section_ := "Reversal",
    text := "Repeated performances may exhaust an audience. Competing with a superior for attention can be costly.",
    kind := .empirical, reading := "A prediction or qualification offered by Greene. Its frequency would need evidence.",
    verdict := .premise },
  { id := "law06.audience-fatigue", chapter := .ch 6, section_ := "Reversal",
    text := "A growing audience can coexist with fewer interested listeners.",
    kind := .argument, reading := "Measure interest as reach minus the number who tune out. The loss of attention must outrun the extra reach.",
    prop := some (∀ reach more bored lost : Nat, bored + lost ≤ reach + more →
      more < lost → reach + more - (bored + lost) < reach - bored),
    verdict := .proved audience_fatigue }
]

end LawsOfLean.Law06
