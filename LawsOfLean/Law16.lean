module

public import LawsOfLean.Core

public section

/-! # Absence and scarcity -/

namespace LawsOfLean.Law16

theorem scarcity :
    ∀ audience interest newInterest : Nat, 0 < audience →
      (2 * audience * interest < audience * newInterest ↔ 2 * interest < newInterest) := by
  intro n x y hn
  rw [Nat.mul_comm 2 n, Nat.mul_assoc]
  exact Nat.mul_lt_mul_left hn

theorem duveen :
    5 * 50000 = (250000 : Nat) := by decide

def claims : List Claim := [
  { id := "law16.judgment", chapter := .ch 16, section_ := "Judgment",
    text := "Withdraw occasionally once your presence has value.",
    kind := .normative, reading := "Advice whose value depends on the goal and circumstances.",
    verdict := .premise },
  { id := "law16.scope", chapter := .ch 16, section_ := "Reversal",
    text := "Leave too early and you may be forgotten.",
    kind := .empirical, reading := "A prediction or qualification offered by Greene. Its frequency would need evidence.",
    verdict := .premise },
  { id := "law16.scarcity", chapter := .ch 16, section_ := "Reversal",
    text := "A rise in value per admirer can be outweighed by losing the audience.",
    kind := .argument, reading := "Total attention is audience times interest per person. If half the audience remains, interest must more than double to increase the total.",
    prop := some (∀ audience interest newInterest : Nat, 0 < audience →
      (2 * audience * interest < audience * newInterest ↔ 2 * interest < newInterest)),
    verdict := .proved scarcity },
  { id := "law16.duveen", chapter := .ch 16, section_ := "Keys to power",
    text := "The two prices in the Duveen quotation differ by a factor of five.",
    kind := .numeric, reading := "These are two price points from a comparison. They do not track a sale of the same work before and after withdrawal.",
    prop := some (5 * 50000 = (250000 : Nat)),
    verdict := .computed duveen }
]

end LawsOfLean.Law16
