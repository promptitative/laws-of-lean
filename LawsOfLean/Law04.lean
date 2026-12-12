module

public import LawsOfLean.Core

public section

/-! # Saying less -/

namespace LawsOfLean.Law04

def consul : Prop :=
  ∀ lead entrance speech : Nat,
    0 < lead → 0 < entrance → 0 < speech →
    lead < entrance + speech → entrance < lead

theorem counterexample : ¬consul := by
  intro h
  have := h 2 3 1 (by decide) (by decide) (by decide) (by decide)
  omega

def qualified : Prop :=
  ∀ lead entrance speech : Nat,
    lead < entrance + speech →
    (entrance < lead ↔ entrance + speech - lead < speech)

theorem repaired : qualified := by
  unfold qualified
  intros
  omega

theorem same_defeat :
    ∃ a b c d : Nat, 0 < a ∧ 0 < b ∧ 0 < c ∧ 0 < d ∧
      a + b = 4 ∧ c + d = 4 ∧ a < 2 ∧ 2 < c := ⟨1, 3, 3, 1, by decide⟩

theorem new_errors :
    ∀ old extra overlap : Nat, overlap ≤ old → overlap ≤ extra →
      (old < old + extra - overlap ↔ overlap < extra) := by intros; omega

def claims : List Claim := [
  { id := "law04.judgment", chapter := .ch 4, section_ := "Judgment",
    text := "Use restraint in speech when trying to make an impression.",
    kind := .normative, reading := "Advice whose value depends on the goal and circumstances.",
    verdict := .premise },
  { id := "law04.scope", chapter := .ch 4, section_ := "Reversal",
    text := "Silence can provoke suspicion, especially in a superior.",
    kind := .empirical, reading := "A prediction or qualification offered by Greene. Its frequency would need evidence.",
    verdict := .premise },
  { id := "law04.procession", chapter := .ch 4, section_ := "Transgression of the law",
    text := "The crowd initially admired Coriolanus, disliked his grand entrance and heard a boastful speech before his defeat.",
    kind := .empirical, reading := "These are events in the narrative. No vote totals are supplied.",
    verdict := .premise },
  { id := "law04.consul", chapter := .ch 4, section_ := "Interpretation",
    text := "Greene says Coriolanus would certainly have won the election had he said less.",
    kind := .argument, reading := "Grant a positive initial lead, a cost for the procession and further damage from the speech. Hold the procession fixed and remove all speech damage. These margins are hypothetical, and ties are excluded from the example.",
    prop := some consul,
    verdict := .repaired qualified counterexample repaired,
    flaw := some .nonSequitur,
    note := "The crowd was already disturbed by the procession. The speech can hurt him even if he was losing by then. In this model, silence wins exactly when the votes recovered exceed the final deficit." },
  { id := "law04.same-defeat", chapter := .ch 4, section_ := "Interpretation",
    text := "The same starting lead and final deficit can support opposite verdicts on silence.",
    kind := .framework, reading := "Start two ahead and finish two behind in both histories. Swap the costs of the entrance and the speech. Only the allocation changes.",
    prop := some (∃ a b c d : Nat, 0 < a ∧ 0 < b ∧ 0 < c ∧ 0 < d ∧
      a + b = 4 ∧ c + d = 4 ∧ a < 2 ∧ 2 < c),
    verdict := .witnessed same_defeat },
  { id := "law04.new-errors", chapter := .ch 4, section_ := "Judgment",
    text := "A longer version raises the error rate strictly only when it adds first mistakes.",
    kind := .argument, reading := "Compare the same set of deliveries. Old mistakes persist. Count each extra slip once per delivery and subtract those on deliveries already spoiled.",
    prop := some (∀ old extra overlap : Nat, overlap ≤ old → overlap ≤ extra →
      (old < old + extra - overlap ↔ overlap < extra)),
    verdict := .proved new_errors }
]

end LawsOfLean.Law04
