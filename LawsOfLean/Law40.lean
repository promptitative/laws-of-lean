module

public import LawsOfLean.Core

public section

/-! # The price of a gift -/

namespace LawsOfLean.Law40

theorem tea_bowl :
    (100 : Nat) - 95 = 5 := by decide

theorem priority :
    ∀ full discounted : Nat, discounted < full →
      ∀ saving : Nat, ¬(full < discounted ∨ (full = discounted ∧ 0 < saving)) := by intros; omega

def claims : List Claim := [
  { id := "law40.judgment", chapter := .ch 40, section_ := "Judgment",
    text := "Count obligations and other hidden costs when comparing an offer with a purchase.",
    kind := .normative, reading := "Advice whose value depends on the goal and circumstances.",
    verdict := .premise },
  { id := "law40.scope", chapter := .ch 40, section_ := "Reversal",
    text := "A free offer may lure a person who wants a bargain into an expensive commitment.",
    kind := .empirical, reading := "A prediction or qualification offered by Greene. Its frequency would need evidence.",
    verdict := .premise },
  { id := "law40.network", chapter := .ch 40, section_ := "Observance · Aretino",
    text := "Aretino’s many patrons, including Charles V, are credited with his ability to avoid submission to any one of them.",
    kind := .empirical, reading := "Compare the description of his service to Charles V in Law 23. The two passages do not fix identical dates or define patronage identically.",
    verdict := .premise },
  { id := "law40.tea-bowl", chapter := .ch 40, section_ := "Observance VI",
    text := "The page saved five ryo on the tea bowl.",
    kind := .numeric, reading := "The buyer also locks away the bowl. The five measures the cash saving alone.",
    prop := some ((100 : Nat) - 95 = 5),
    verdict := .computed tea_bowl },
  { id := "law40.priority", chapter := .ch 40, section_ := "Observance VI",
    text := "When reputation takes strict priority, the cheaper bowl can be the worse bargain.",
    kind := .argument, reading := "Compare a pair of rankings in order. Price breaks ties in reputation. A strict loss of standing cannot be offset by savings in that ordering.",
    prop := some (∀ full discounted : Nat, discounted < full →
      ∀ saving : Nat, ¬(full < discounted ∨ (full = discounted ∧ 0 < saving))),
    verdict := .proved priority }
]

end LawsOfLean.Law40
