module

public import LawsOfLean.Core

public section

/-! # Mutual dependence -/

namespace LawsOfLean.Law11

theorem mutual_dependence :
    ∃ value myAlternative theirAlternative : Nat,
      myAlternative < value ∧ theirAlternative < value ∧
      value - myAlternative < value - theirAlternative := ⟨8, 6, 1, by decide⟩

def claims : List Claim := [
  { id := "law11.judgment", chapter := .ch 11, section_ := "Judgment",
    text := "Make yourself difficult to replace in order to gain freedom of action.",
    kind := .normative, reading := "Advice whose value depends on the goal and circumstances.",
    verdict := .premise },
  { id := "law11.scope", chapter := .ch 11, section_ := "Reversal",
    text := "Making someone dependent on you can tie you to that person too.",
    kind := .empirical, reading := "A prediction or qualification offered by Greene. Its frequency would need evidence.",
    verdict := .premise },
  { id := "law11.mutual-dependence", chapter := .ch 11, section_ := "Reversal",
    text := "Both parties can incur a loss from separation even when one has more leverage.",
    kind := .framework, reading := "Use the gap between the value of the relationship and the next best option. Both gaps are positive and one is larger.",
    prop := some (∃ value myAlternative theirAlternative : Nat,
      myAlternative < value ∧ theirAlternative < value ∧
      value - myAlternative < value - theirAlternative),
    verdict := .witnessed mutual_dependence }
]

end LawsOfLean.Law11
