module

public import LawsOfLean.Core

public section

/-! # Selective honesty -/

namespace LawsOfLean.Law12

theorem principal :
    (50000 : Nat) + 5000 - 50000 = 5000 := by decide

theorem reverse_inference :
    ¬(∀ official asks : Bool, (official = true → asks = true) →
      asks = true → official = true) := by
  intro h
  have := h false true (fun _ => rfl) rfl
  contradiction

def claims : List Claim := [
  { id := "law12.judgment", chapter := .ch 12, section_ := "Judgment",
    text := "Greene recommends a conspicuously honest gesture to win trust.",
    kind := .normative, reading := "Advice whose value depends on the goal and circumstances.",
    verdict := .premise },
  { id := "law12.scope", chapter := .ch 12, section_ := "Reversal",
    text := "An unexpected show of honesty can deepen suspicion once deceit is expected.",
    kind := .empirical, reading := "A prediction or qualification offered by Greene. Its frequency would need evidence.",
    verdict := .premise },
  { id := "law12.principal", chapter := .ch 12, section_ := "Observance of the law",
    text := "Lustig returns the principal and leaves with $5,000.",
    kind := .numeric, reading := "Count only the transfers described in the Capone anecdote. Ignore interest and expenses.",
    prop := some ((50000 : Nat) + 5000 - 50000 = 5000),
    verdict := .computed principal },
  { id := "law12.reverse-inference", chapter := .ch 12, section_ := "Reversal",
    text := "The industrialist’s test for an official can also accept an impostor.",
    kind := .argument, reading := "In the anecdote a request for a bribe suggests official status. Grant that every official makes the request. Include an imitator who asks too. The mistaken inference belongs to the character.",
    prop := some (¬(∀ official asks : Bool, (official = true → asks = true) →
      asks = true → official = true)),
    verdict := .proved reverse_inference }
]

end LawsOfLean.Law12
