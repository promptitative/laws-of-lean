module

public import LawsOfLean.Core

public section

/-! # Work and credit -/

namespace LawsOfLean.Law07

theorem delegation :
    ∀ kept displaced handoff review : Nat,
      (kept + handoff + review < kept + displaced ↔ handoff + review < displaced) := by intros; omega

theorem three_ranks :
    ∃ base up down : Nat, 0 < up ∧ up ≤ base ∧ up < down ∧ down ≤ base + up ∧
      (base - up) + (base + up - down) + (base + down) = 3 * base := ⟨3, 1, 2, by decide⟩

def claims : List Claim := [
  { id := "law07.judgment", chapter := .ch 7, section_ := "Judgment",
    text := "Use the work of others to save time and build a reputation for speed.",
    kind := .normative, reading := "Advice whose value depends on the goal and circumstances.",
    verdict := .premise },
  { id := "law07.scope", chapter := .ch 7, section_ := "Reversal",
    text := "Sharing credit with someone above you may protect your position.",
    kind := .empirical, reading := "A prediction or qualification offered by Greene. Its frequency would need evidence.",
    verdict := .premise },
  { id := "law07.delegation", chapter := .ch 7, section_ := "Judgment",
    text := "Delegation saves personal time when the handoff and review fit inside the time displaced.",
    kind := .argument, reading := "Keep the work retained by the delegator the same in both schedules. Include coordination and review.",
    prop := some (∀ kept displaced handoff review : Nat,
      (kept + handoff + review < kept + displaced ↔ handoff + review < displaced)),
    verdict := .proved delegation },
  { id := "law07.three-ranks", chapter := .ch 7, section_ := "Reversal",
    text := "Someone can take credit from below and yield credit above in the same hierarchy.",
    kind := .framework, reading := "Start three people at equal credit. Transfer some from junior to middle, then more from middle to senior. Each transfer is feasible and total credit stays fixed.",
    prop := some (∃ base up down : Nat, 0 < up ∧ up ≤ base ∧ up < down ∧ down ≤ base + up ∧
      (base - up) + (base + up - down) + (base + down) = 3 * base),
    verdict := .witnessed three_ranks }
]

end LawsOfLean.Law07
