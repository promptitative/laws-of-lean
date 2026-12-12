module

public import LawsOfLean.Core

public section

/-! # The menu of choices -/

namespace LawsOfLean.Law31

theorem closed_menu :
    ∀ (Item : Type) (menu good : Item → Prop) (choose : Item),
      (∀ i, menu i → good i) → menu choose → good choose := fun _ _ _ choice every chosen => every choice chosen

theorem outside_option :
    ∃ serves : Option Bool → Bool, (∀ b, serves (some b) = true) ∧ serves none = false := ⟨Option.isSome, fun _ => rfl, rfl⟩

theorem pearl_pin :
    (5000 : Nat) - 4000 = 1000 := by decide

def claims : List Claim := [
  { id := "law31.judgment", chapter := .ch 31, section_ := "Judgment",
    text := "Offer alternatives that all lead to a favorable outcome.",
    kind := .normative, reading := "Advice whose value depends on the goal and circumstances.",
    verdict := .premise },
  { id := "law31.scope", chapter := .ch 31, section_ := "Reversal",
    text := "Restricting another person’s options can also limit what you learn about them.",
    kind := .empirical, reading := "A prediction or qualification offered by Greene. Its frequency would need evidence.",
    verdict := .premise },
  { id := "law31.closed-menu", chapter := .ch 31, section_ := "Judgment",
    text := "When every possible selection serves the aim, whichever option is taken serves it.",
    kind := .argument, reading := "The selected option must actually be on the menu. Refusal needs separate treatment if it is feasible.",
    prop := some (∀ (Item : Type) (menu good : Item → Prop) (choose : Item),
      (∀ i, menu i → good i) → menu choose → good choose),
    verdict := .proved closed_menu },
  { id := "law31.outside-option", chapter := .ch 31, section_ := "Judgment",
    text := "A favorable pair of choices can coexist with an unfavorable refusal.",
    kind := .framework, reading := "Represent refusal by none and the two listed choices by some false and some true. The model illustrates why the word force matters here.",
    prop := some (∃ serves : Option Bool → Bool, (∀ b, serves (some b) = true) ∧ serves none = false),
    verdict := .witnessed outside_option },
  { id := "law31.pearl-pin", chapter := .ch 31, section_ := "Scarf-pin anecdote",
    text := "The two checks in the Morgan story differ by $1,000.",
    kind := .numeric, reading := "Compare the offer with the check inside the box. They are alternatives.",
    prop := some ((5000 : Nat) - 4000 = 1000),
    verdict := .computed pearl_pin }
]

end LawsOfLean.Law31
