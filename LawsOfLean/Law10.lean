module

public import LawsOfLean.Core

public section

/-! # Influence by association -/

namespace LawsOfLean.Law10

/-- Compare two outcomes at the same later date, with and without contact. -/
structure History where
  admired : Bool
  soughtContact : Bool
  before : Nat
  withContact : Nat
  withoutContact : Nat

def observed (h : History) : Prop :=
  h.admired = true ∧ h.soughtContact = true ∧ h.before < h.withContact

def influence : Prop :=
  ∀ h : History, observed h → h.withoutContact < h.withContact

theorem counterexample : ¬influence := by
  intro claim
  exact Nat.lt_irrefl 2 (claim ⟨true, true, 1, 2, 2⟩ ⟨rfl, rfl, by decide⟩)

def qualified : Prop :=
  ∀ h : History, observed h → h.withoutContact ≤ h.before →
    h.withoutContact < h.withContact

theorem repaired : qualified := by
  intro h seen bound
  exact Nat.lt_of_le_of_lt bound seen.2.2

theorem two_histories :
    ∃ a b : History, observed a ∧ observed b ∧ a.before = b.before ∧
      a.withContact = b.withContact ∧ a.withoutContact < a.withContact ∧
      b.withoutContact = b.withContact := ⟨⟨true, true, 1, 2, 1⟩, ⟨true, true, 1, 2, 2⟩,
     ⟨rfl, rfl, by decide⟩, ⟨rfl, rfl, by decide⟩, rfl, rfl, by decide, rfl⟩

def claims : List Claim := [
  { id := "law10.judgment", chapter := .ch 10, section_ := "Judgment",
    text := "Choose companions whose habits and mood you would like to acquire.",
    kind := .normative, reading := "Advice whose value depends on the goal and circumstances.",
    verdict := .premise },
  { id := "law10.scope", chapter := .ch 10, section_ := "Reversal",
    text := "Greene gives the contagion principle universal scope in the closing paragraph.",
    kind := .empirical, reading := "A prediction or qualification offered by Greene. Its frequency would need evidence.",
    verdict := .premise },
  { id := "law10.admiration", chapter := .ch 10, section_ := "Keys to power",
    text := "In the account, Napoleon admired Talleyrand and sought his company to learn from him.",
    kind := .empirical, reading := "Hold this intention and opportunity to learn fixed in both hypothetical histories.",
    verdict := .premise },
  { id := "law10.influence", chapter := .ch 10, section_ := "Keys to power",
    text := "Can the Napoleon story establish how much of his improvement came from Talleyrand?",
    kind := .argument, reading := "Test the positive contribution attributed to the association. Allow admiration, deliberate contact and improvement. The missing comparison is Napoleon at the same later date without that contact.",
    prop := some influence,
    verdict := .repaired qualified counterexample repaired,
    flaw := some .nonSequitur, minor := true,
    note := "He might also have improved with experience alone. If he would otherwise have stayed at his starting level or fallen back, the observed gain establishes a positive effect. The account supplies a plausible mechanism." },
  { id := "law10.two-histories", chapter := .ch 10, section_ := "Keys to power",
    text := "The same observations fit a benefit and no benefit.",
    kind := .framework, reading := "The only difference between the two records is the outcome without contact.",
    prop := some (∃ a b : History, observed a ∧ observed b ∧ a.before = b.before ∧
      a.withContact = b.withContact ∧ a.withoutContact < a.withContact ∧
      b.withoutContact = b.withContact),
    verdict := .witnessed two_histories }
]

end LawsOfLean.Law10
