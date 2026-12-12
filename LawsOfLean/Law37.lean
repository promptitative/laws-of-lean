module

public import LawsOfLean.Core

public section

/-! # Spectacle -/

namespace LawsOfLean.Law37

theorem attention_budget :
    ∀ budget showCost scrutiny minimum : Nat, showCost + scrutiny ≤ budget →
      budget < showCost + minimum → scrutiny < minimum := by intros; omega

def claims : List Claim := [
  { id := "law37.judgment", chapter := .ch 37, section_ := "Judgment",
    text := "Use striking imagery to command an audience’s attention.",
    kind := .normative, reading := "Advice whose value depends on the goal and circumstances.",
    verdict := .premise },
  { id := "law37.scope", chapter := .ch 37, section_ := "Reversal",
    text := "The closing section rejects the idea that imagery can simply be ignored.",
    kind := .empirical, reading := "A prediction or qualification offered by Greene. Its frequency would need evidence.",
    verdict := .premise },
  { id := "law37.attention-budget", chapter := .ch 37, section_ := "Keys to power",
    text := "A spectacle can leave too little attention for scrutiny if both activities draw on a shared limit.",
    kind := .argument, reading := "Grant the psychological premise that attention to the show crowds out reflection. Scrutiny requires a minimum allocation.",
    prop := some (∀ budget showCost scrutiny minimum : Nat, showCost + scrutiny ≤ budget →
      budget < showCost + minimum → scrutiny < minimum),
    verdict := .proved attention_budget }
]

end LawsOfLean.Law37
