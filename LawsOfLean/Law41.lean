module

public import LawsOfLean.Core

public section

/-! # A famous predecessor -/

namespace LawsOfLean.Law41

theorem first_advantage :
    ∀ predecessor bonus successor : Nat,
      (predecessor + bonus < successor ↔ predecessor + bonus + 1 ≤ successor) := by intros; omega

theorem borrow_then_leave :
    ∃ early late burden : Nat, late < burden ∧ burden < early := ⟨5, 1, 3, by decide⟩

def claims : List Claim := [
  { id := "law41.judgment", chapter := .ch 41, section_ := "Judgment",
    text := "Build an identity distinct from that of a celebrated predecessor.",
    kind := .normative, reading := "Advice whose value depends on the goal and circumstances.",
    verdict := .premise },
  { id := "law41.scope", chapter := .ch 41, section_ := "Reversal",
    text := "Borrowing a famous name can help initially. Some inherited practices are worth keeping.",
    kind := .empirical, reading := "A prediction or qualification offered by Greene. Its frequency would need evidence.",
    verdict := .premise },
  { id := "law41.first-advantage", chapter := .ch 41, section_ := "Judgment",
    text := "A first mover’s advantage sets a hurdle for the successor. Its size determines the hurdle.",
    kind := .argument, reading := "Award a fixed bonus to the predecessor. Whole-number scores give a precise threshold. Greene’s doubling language is treated as emphasis, with no numerical estimate assumed.",
    prop := some (∀ predecessor bonus successor : Nat,
      (predecessor + bonus < successor ↔ predecessor + bonus + 1 ≤ successor)),
    verdict := .proved first_advantage },
  { id := "law41.borrow-then-leave", chapter := .ch 41, section_ := "Reversal",
    text := "Using the name at first and building a separate identity later can be consistent.",
    kind := .framework, reading := "Let the benefit of association decline below the cost of comparison after entry.",
    prop := some (∃ early late burden : Nat, late < burden ∧ burden < early),
    verdict := .witnessed borrow_then_leave }
]

end LawsOfLean.Law41
