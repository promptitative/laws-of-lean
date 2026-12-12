module

public import LawsOfLean.Core

public section

/-! # Reputation -/

namespace LawsOfLean.Law05

theorem backfire :
    ∀ a b own other : Int, other < own → (a - own) - (b - other) < a - b := by intros; omega

def claims : List Claim := [
  { id := "law05.judgment", chapter := .ch 5, section_ := "Judgment",
    text := "Protect your reputation as a source of influence.",
    kind := .normative, reading := "Advice whose value depends on the goal and circumstances.",
    verdict := .premise },
  { id := "law05.scope", chapter := .ch 5, section_ := "Reversal",
    text := "Even a cultivated reputation for insolence can be valuable.",
    kind := .empirical, reading := "A prediction or qualification offered by Greene. Its frequency would need evidence.",
    verdict := .premise },
  { id := "law05.backfire", chapter := .ch 5, section_ := "Keys to power",
    text := "An attack that costs the attacker more standing than the target worsens their relative position.",
    kind := .argument, reading := "Compare reputation differences before and after the Edison example. The assumed losses do the empirical work.",
    prop := some (∀ a b own other : Int, other < own → (a - own) - (b - other) < a - b),
    verdict := .proved backfire }
]

end LawsOfLean.Law05
