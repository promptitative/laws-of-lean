module

public import LawsOfLean.Core

public section

/-! # A following -/

namespace LawsOfLean.Law27

theorem joint_reversal :
    ∀ n more : Nat, (n + more) + (n + more) - (n + n) = 2 * more := by intros; omega

def claims : List Claim := [
  { id := "law27.judgment", chapter := .ch 27, section_ := "Judgment",
    text := "Greene recommends building a following around a shared promise.",
    kind := .normative, reading := "Advice whose value depends on the goal and circumstances.",
    verdict := .premise },
  { id := "law27.scope", chapter := .ch 27, section_ := "Reversal",
    text := "The whole group may turn on the leader together if the promise fails.",
    kind := .empirical, reading := "A prediction or qualification offered by Greene. Its frequency would need evidence.",
    verdict := .premise },
  { id := "law27.joint-reversal", chapter := .ch 27, section_ := "Reversal",
    text := "The same growth in a following increases the size of a collective reversal.",
    kind := .argument, reading := "Give each person one unit of support before the reversal and one of opposition after it. New followers add twice their number to the swing.",
    prop := some (∀ n more : Nat, (n + more) + (n + more) - (n + n) = 2 * more),
    verdict := .proved joint_reversal }
]

end LawsOfLean.Law27
