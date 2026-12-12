module

public import LawsOfLean.Core

public section

/-! # Demonstration and debate -/

namespace LawsOfLean.Law09

theorem lasting_cost :
    ∀ gain first later : Nat, first < gain → gain - first < later → gain < first + later := by intros; omega

theorem face_value :
    100 * 100 = (10000 : Nat) := by decide

def claims : List Claim := [
  { id := "law09.judgment", chapter := .ch 9, section_ := "Judgment",
    text := "Prefer a demonstration to winning an argument that leaves a grudge.",
    kind := .normative, reading := "Advice whose value depends on the goal and circumstances.",
    verdict := .premise },
  { id := "law09.scope", chapter := .ch 9, section_ := "Reversal",
    text := "The reversal gives argument a different purpose, buying time or deflecting attention.",
    kind := .empirical, reading := "A prediction or qualification offered by Greene. Its frequency would need evidence.",
    verdict := .premise },
  { id := "law09.lasting-cost", chapter := .ch 9, section_ := "Judgment",
    text := "A brief gain in agreement can be outweighed by lingering resentment.",
    kind := .argument, reading := "Use cumulative benefits and costs on a common scale. Even a larger immediate gain loses if the later cost exceeds the initial surplus.",
    prop := some (∀ gain first later : Nat, first < gain → gain - first < later → gain < first + later),
    verdict := .proved lasting_cost },
  { id := "law09.face-value", chapter := .ch 9, section_ := "Reversal",
    text := "The hundred bills in the sheriff story total the promised $10,000 at face value.",
    kind := .numeric, reading := "The notes turn out to be counterfeit. This checks their denominations alone.",
    prop := some (100 * 100 = (10000 : Nat)),
    verdict := .computed face_value }
]

end LawsOfLean.Law09
