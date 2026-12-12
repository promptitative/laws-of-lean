module

public import LawsOfLean.Core

public section

/-! # Responsibility -/

namespace LawsOfLean.Law26

theorem extra_cost :
    ∀ blame penalty exposed hidden : Nat,
      (exposed + hidden) * blame < exposed * (blame + penalty) ↔
      hidden * blame < exposed * penalty := by
  intros
  rw [Nat.add_mul, Nat.mul_add]
  omega

def claims : List Claim := [
  { id := "law26.judgment", chapter := .ch 26, section_ := "Judgment",
    text := "Greene advises protecting a reputation by separating oneself from blame.",
    kind := .normative, reading := "Advice whose value depends on the goal and circumstances.",
    verdict := .premise },
  { id := "law26.scope", chapter := .ch 26, section_ := "Reversal",
    text := "When an intermediary becomes visible, blame can return to the principal. Sometimes accepting responsibility helps.",
    kind := .empirical, reading := "A prediction or qualification offered by Greene. Its frequency would need evidence.",
    verdict := .premise },
  { id := "law26.extra-cost", chapter := .ch 26, section_ := "Reversal",
    text := "A failed attempt to shift blame can cost more than accepting blame directly.",
    kind := .argument, reading := "On exposed occasions count both the original blame and a positive penalty for concealment. Elsewhere take the cost as zero. Compare total burdens on a fixed sample.",
    prop := some (∀ blame penalty exposed hidden : Nat,
      (exposed + hidden) * blame < exposed * (blame + penalty) ↔
      hidden * blame < exposed * penalty),
    verdict := .proved extra_cost }
]

end LawsOfLean.Law26
