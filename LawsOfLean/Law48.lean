module

public import LawsOfLean.Core

public section

/-! # Adaptability -/

namespace LawsOfLean.Law48

theorem flexible :
    ∀ (State Action : Type) (_ : State) (best : State → Action),
      (∃ fixed, ∀ s, fixed = best s) ↔ ∀ s t, best s = best t := by
  intro State Action first best
  constructor
  · rintro ⟨fixed, works⟩ s t
    exact (works s).symm.trans (works t)
  · exact fun same => ⟨best first, same first⟩

def claims : List Claim := [
  { id := "law48.judgment", chapter := .ch 48, section_ := "Judgment",
    text := "Keep the ability to change course when circumstances shift.",
    kind := .normative, reading := "Advice whose value depends on the goal and circumstances.",
    verdict := .premise },
  { id := "law48.scope", chapter := .ch 48, section_ := "Reversal",
    text := "Adaptability can include a period of concentration and a stable long-term purpose.",
    kind := .empirical, reading := "A prediction or qualification offered by Greene. Its frequency would need evidence.",
    verdict := .premise },
  { id := "law48.flexible", chapter := .ch 48, section_ := "Judgment",
    text := "A fixed course is sufficient precisely when some action fits all circumstances.",
    kind := .argument, reading := "For any set of circumstances, imagine a unique suitable response in each. A single action works everywhere exactly when those responses never differ. Assume at least one circumstance.",
    prop := some (∀ (State Action : Type) (_ : State) (best : State → Action),
      (∃ fixed, ∀ s, fixed = best s) ↔ ∀ s t, best s = best t),
    verdict := .proved flexible }
]

end LawsOfLean.Law48
