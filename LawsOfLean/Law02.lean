module

public import LawsOfLean.Core

public section

/-! # Friends and former enemies -/

namespace LawsOfLean.Law02

def loyalty : Prop :=
  ∀ rival friend extra ordinary : Nat,
    ordinary < extra → friend + ordinary < rival + extra

theorem counterexample : ¬loyalty := by
  intro h
  have := h 1 4 2 1 (by decide)
  omega

def qualified : Prop :=
  ∀ rival friend extra ordinary : Nat,
    ordinary < extra → friend - rival < extra - ordinary →
    friend + ordinary < rival + extra

theorem repaired : qualified := by
  unfold qualified
  intros
  omega

def claims : List Claim := [
  { id := "law02.judgment", chapter := .ch 2, section_ := "Judgment",
    text := "Look beyond friends when hiring. A former rival may work harder to earn trust.",
    kind := .normative, reading := "Advice whose value depends on the goal and circumstances.",
    verdict := .premise },
  { id := "law02.scope", chapter := .ch 2, section_ := "Reversal",
    text := "A friend may make an unusual effort when affection or discretion matters.",
    kind := .empirical, reading := "A prediction or qualification offered by Greene. Its frequency would need evidence.",
    verdict := .premise },
  { id := "law02.loyalty", chapter := .ch 2, section_ := "Judgment",
    text := "Does having more to prove put a former enemy ahead of a friend in loyalty?",
    kind := .argument, reading := "Isolate this one reason. Grant a larger loyalty gain from the extra incentive. Compare starting levels plus gains on an illustrative additive scale. Other reasons in the chapter could affect both terms.",
    prop := some loyalty,
    verdict := .repaired qualified counterexample repaired,
    flaw := some .nonSequitur,
    note := "A rival improving from 1 to 3 still trails a friend improving from 4 to 5. The extra gain has to cover the initial gap and leave something over." }
]

end LawsOfLean.Law02
