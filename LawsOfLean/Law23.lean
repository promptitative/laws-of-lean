module

public import LawsOfLean.Core
public import Mathlib.Data.Finset.Card

public section

/-! # Concentration -/

namespace LawsOfLean.Law23

/-- Consider equally likely scenarios conditional on a particular patron falling.
Each set lists the scenarios where someone can still provide protection. -/
abbrev Coverage := Finset Nat

def patrons : Prop :=
  ∀ old backup : Coverage, backup.Nonempty → old.card < (old ∪ backup).card

theorem counterexample : ¬patrons := by
  intro h
  have bad := h {1} {1} ⟨1, by simp⟩
  simp at bad

def qualified : Prop :=
  ∀ old backup : Coverage,
    old.card < (old ∪ backup).card ↔ ∃ s ∈ backup, s ∉ old

theorem repaired : qualified := by
  intro old backup
  constructor
  · intro growth
    by_contra none
    have sub : backup ⊆ old := by
      intro s hb
      by_contra missed
      exact none ⟨s, hb, missed⟩
    rw [Finset.union_eq_left.mpr sub] at growth
    exact Nat.lt_irrefl _ growth
  · rintro ⟨s, hb, missed⟩
    apply Finset.card_lt_card
    exact ⟨Finset.subset_union_left, fun rev => missed (rev (Finset.mem_union_right old hb))⟩

theorem weak_protection :
    ∀ old backup : Coverage, old.card ≤ (old ∪ backup).card := fun _ _ => Finset.card_le_card Finset.subset_union_left

theorem lost_support :
    ∀ kept gained lost : Nat, (kept + lost < kept + gained ↔ lost < gained) := by intros; omega

def claims : List Claim := [
  { id := "law23.judgment", chapter := .ch 23, section_ := "Judgment",
    text := "Concentrate effort on one especially productive source of support.",
    kind := .normative, reading := "Advice whose value depends on the goal and circumstances.",
    verdict := .premise },
  { id := "law23.scope", chapter := .ch 23, section_ := "Reversal",
    text := "When a patron could fall, several supporters may provide more protection.",
    kind := .empirical, reading := "A prediction or qualification offered by Greene. Its frequency would need evidence.",
    verdict := .premise },
  { id := "law23.aretino", chapter := .ch 23, section_ := "Keys to power",
    text := "Greene describes Aretino finding freedom in his attachment to Charles V.",
    kind := .empirical, reading := "The account emphasizes the single focus of his service. Compare the network of patrons in Law 40.",
    verdict := .premise },
  { id := "law23.patrons", chapter := .ch 23, section_ := "Reversal",
    text := "Does each additional patron strictly reduce the risk of being left without protection if a particular patron falls?",
    kind := .argument, reading := "Fix a finite, equally weighted set of scenarios after that fall. Compare how many are covered. Keep prior support intact and even grant the new patron some effective coverage. Patrons are people, so two may cover the same cases.",
    prop := some patrons,
    verdict := .repaired qualified counterexample repaired,
    flaw := some .nonSequitur,
    note := "Two patrons can depend on the same court. If they cover the same cases, the second adds no protection. Strict improvement requires at least one previously uncovered case. Independence is unnecessary." },
  { id := "law23.weak-protection", chapter := .ch 23, section_ := "Reversal",
    text := "Extra support cannot reduce coverage when existing help stays available.",
    kind := .argument, reading := "Union keeps all previously covered cases. The strict comparison needs more.",
    prop := some (∀ old backup : Coverage, old.card ≤ (old ∪ backup).card),
    verdict := .proved weak_protection },
  { id := "law23.lost-support", chapter := .ch 23, section_ := "Reversal",
    text := "If gaining a patron can cost old support, new coverage has to exceed lost coverage.",
    kind := .argument, reading := "Split the scenarios into those covered both times, those gained and those lost. Each scenario has equal weight.",
    prop := some (∀ kept gained lost : Nat, (kept + lost < kept + gained ↔ lost < gained)),
    verdict := .proved lost_support }
]

end LawsOfLean.Law23
