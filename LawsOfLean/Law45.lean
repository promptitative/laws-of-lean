module

public import LawsOfLean.Core

public section

/-! # Pace of change -/

namespace LawsOfLean.Law45

theorem stages :
    ∀ total cap : Nat, (∃ a b : Nat, a + b = total ∧ a ≤ cap ∧ b ≤ cap) ↔ total ≤ 2 * cap := by
  intro total cap
  constructor
  · rintro ⟨a, b, h, ha, hb⟩
    omega
  · intro h
    exact ⟨min total cap, total - cap, by omega⟩

def claims : List Claim := [
  { id := "law45.judgment", chapter := .ch 45, section_ := "Judgment",
    text := "Introduce innovations gradually where familiar ways still hold value.",
    kind := .normative, reading := "Advice whose value depends on the goal and circumstances.",
    verdict := .premise },
  { id := "law45.scope", chapter := .ch 45, section_ := "Reversal",
    text := "After a painful past, a conspicuous break may be welcome.",
    kind := .empirical, reading := "A prediction or qualification offered by Greene. Its frequency would need evidence.",
    verdict := .premise },
  { id := "law45.stages", chapter := .ch 45, section_ := "Judgment",
    text := "A reform too large to be accepted in one step may be feasible in two.",
    kind := .argument, reading := "Assume the same acceptance limit applies afresh to each step. Split the total into two bounded amounts. The theorem also gives the exact limit of this strategy.",
    prop := some (∀ total cap : Nat, (∃ a b : Nat, a + b = total ∧ a ≤ cap ∧ b ≤ cap) ↔ total ≤ 2 * cap),
    verdict := .proved stages }
]

end LawsOfLean.Law45
