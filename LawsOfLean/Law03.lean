module

public import LawsOfLean.Core

public section

/-! # Hidden intentions -/

namespace LawsOfLean.Law03

/-- Each Boolean denotes one of two possible aims. A plan fixes an answer
before the aim is known. The type of plans includes all feasible bundles. -/
def covered {Plan : Type} (works : Plan → Bool → Prop) : Prop :=
  ∃ p, ∀ aim, works p aim

def ignorance : Prop :=
  ∀ (Plan : Type) (works : Plan → Bool → Prop), ¬covered works

theorem counterexample : ¬ignorance := by
  intro h
  exact h Bool (fun reserve _ => reserve = true) ⟨true, fun _ => rfl⟩

def qualified : Prop :=
  ∀ (Plan : Type) (works : Plan → Bool → Prop),
    (∀ p, works p false → ¬works p true) → ¬covered works

theorem repaired : qualified := by
  rintro Plan works disjoint ⟨p, hp⟩
  exact disjoint p (hp false) (hp true)

theorem two_aims :
    (∀ aim : Bool, ∃ place : Bool, place = aim) ∧ ¬covered (fun place aim => place = aim) := by
  refine ⟨fun a => ⟨a, rfl⟩, ?_⟩
  apply repaired
  intro p hp
  simp [hp]

def claims : List Claim := [
  { id := "law03.judgment", chapter := .ch 3, section_ := "Judgment",
    text := "Conceal the purpose of a move to make advance preparation harder.",
    kind := .normative, reading := "Advice whose value depends on the goal and circumstances.",
    verdict := .premise },
  { id := "law03.scope", chapter := .ch 3, section_ := "Reversal",
    text := "An established reputation for deceit can make an attempted diversion conspicuous.",
    kind := .empirical, reading := "A prediction or qualification offered by Greene. Its frequency would need evidence.",
    verdict := .premise },
  { id := "law03.ignorance", chapter := .ch 3, section_ := "Judgment",
    text := "Does uncertainty about the aim by itself rule out advance preparation?",
    kind := .argument, reading := "Give the observer two live possibilities with no distinguishing signal. Require a single feasible plan that works in either case. A plan can include a contingency. This tests guaranteed coverage, a stronger demand than a lucky guess.",
    prop := some ignorance,
    verdict := .repaired qualified counterexample repaired,
    flaw := some .nonSequitur,
    note := "Keeping a reserve can cover either of two surprise expenses. If no feasible response can handle both aims, then nobody can guarantee coverage in advance." },
  { id := "law03.two-aims", chapter := .ch 3, section_ := "Judgment",
    text := "Each aim can be manageable on its own even when a single advance plan cannot cover both.",
    kind := .argument, reading := "Two distinct appointments require presence in different places at the same hour. A plan picks one place.",
    prop := some ((∀ aim : Bool, ∃ place : Bool, place = aim) ∧ ¬covered (fun place aim => place = aim)),
    verdict := .proved two_aims }
]

end LawsOfLean.Law03
