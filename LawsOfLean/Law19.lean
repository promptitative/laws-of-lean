module

public import LawsOfLean.Core

public section

/-! # Different responses -/

namespace LawsOfLean.Law19

theorem one_policy :
    (∀ t : Bool, ∃ choice, choice = t) ∧ ¬∃ choice : Bool, ∀ t, choice = t := by
  refine ⟨fun t => ⟨t, rfl⟩, ?_⟩
  rintro ⟨c, h⟩
  exact Bool.false_ne_true ((h false).symm.trans (h true))

def claims : List Claim := [
  { id := "law19.judgment", chapter := .ch 19, section_ := "Judgment",
    text := "Find out how a particular person reacts before relying on a general rule.",
    kind := .normative, reading := "Advice whose value depends on the goal and circumstances.",
    verdict := .premise },
  { id := "law19.scope", chapter := .ch 19, section_ := "Reversal",
    text := "The closing argument treats knowledge of differences as useful throughout.",
    kind := .empirical, reading := "A prediction or qualification offered by Greene. Its frequency would need evidence.",
    verdict := .premise },
  { id := "law19.one-policy", chapter := .ch 19, section_ := "Judgment",
    text := "When two responses require opposite choices, no fixed choice can satisfy both.",
    kind := .argument, reading := "A Boolean trait determines which of two options is acceptable. Learning the trait permits a matching choice.",
    prop := some ((∀ t : Bool, ∃ choice, choice = t) ∧ ¬∃ choice : Bool, ∀ t, choice = t),
    verdict := .proved one_policy }
]

end LawsOfLean.Law19
