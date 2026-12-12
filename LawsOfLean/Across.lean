module

public import LawsOfLean.Core

public section

/-! # Across laws -/

namespace LawsOfLean.Across

theorem aretino :
    ∃ serves supports : Bool → Prop, (∃ p, serves p ∧ ∀ q, serves q → q = p) ∧
      (∀ p, serves p → supports p) ∧ supports true ∧ supports false := by
  refine ⟨fun p => p = true, fun _ => True, ?_, fun _ _ => trivial, trivial, trivial⟩
  exact ⟨true, rfl, fun _ h => h⟩

theorem same_patrons :
    ∀ patron : Nat → Prop, (∃ p, patron p ∧ ∀ q, patron q → q = p) →
      ¬∃ a b, patron a ∧ patron b ∧ a ≠ b := by
  rintro patron ⟨p, _, only⟩ ⟨a, b, ha, hb, different⟩
  exact different ((only a ha).trans (only b hb).symm)

theorem attention :
    ∀ established : Nat, 0 < established → ∃ visible : Nat → Prop,
      visible 0 ∧ (∀ t, t < established → visible t) ∧ ¬visible established ∧
      visible (established + 1) := by
  intro e he
  refine ⟨fun t => t ≠ e, ?_⟩
  exact ⟨by omega, fun t ht => by omega, by simp, by omega⟩

theorem goal_and_route :
    ∃ arrives : Bool → Bool → Bool,
      (∃ plan : Bool → Bool, ∀ s, arrives s (plan s) = true) ∧
      ¬∃ route, ∀ s, arrives s route = true := by
  refine ⟨fun s route => s == route, ⟨id, by simp⟩, ?_⟩
  rintro ⟨route, h⟩
  have hf := h false
  have ht := h true
  cases route <;> simp_all

def claims : List Claim := [
  { id := "x.aretino", chapter := .cross, section_ := "Laws 23 and 40",
    text := "Aretino can have one main engagement and multiple sources of support.",
    kind := .framework, reading := "Read Law 23 as concentrated service and Law 40 as access to patrons. One person receives the work. That person and at least one other supply support. This is a possible reconciliation, not a timeline.",
    prop := some (∃ serves supports : Bool → Prop, (∃ p, serves p ∧ ∀ q, serves q → q = p) ∧
      (∀ p, serves p → supports p) ∧ supports true ∧ supports false),
    verdict := .witnessed aretino },
  { id := "x.same-patrons", chapter := .cross, section_ := "Laws 23 and 40",
    text := "If both accounts count exactly the same kind of patron at the same time, one and many are incompatible.",
    kind := .argument, reading := "Assume a single relation at one date. Two distinct patrons cannot both be its unique member. Greene does not specify those matching conditions.",
    prop := some (∀ patron : Nat → Prop, (∃ p, patron p ∧ ∀ q, patron q → q = p) →
      ¬∃ a b, patron a ∧ patron b ∧ a ≠ b),
    verdict := .proved same_patrons },
  { id := "x.attention", chapter := .cross, section_ := "Laws 6 and 16",
    text := "Seeking attention early and leaving later can follow the very same rule.",
    kind := .framework, reading := "Model establishment as a date strictly after entry. Be visible before that date and absent for one period at it, with visibility resuming later.",
    prop := some (∀ established : Nat, 0 < established → ∃ visible : Nat → Prop,
      visible 0 ∧ (∀ t, t < established → visible t) ∧ ¬visible established ∧
      visible (established + 1)),
    verdict := .witnessed attention },
  { id := "x.goal-and-route", chapter := .cross, section_ := "Laws 29 and 48",
    text := "Planning through to a goal and adapting on the way can both be essential.",
    kind := .framework, reading := "For each observed state a different route reaches the same destination. Exhibit a contingent plan and rule out a fixed route. The destination is the Boolean true.",
    prop := some (∃ arrives : Bool → Bool → Bool,
      (∃ plan : Bool → Bool, ∀ s, arrives s (plan s) = true) ∧
      ¬∃ route, ∀ s, arrives s route = true),
    verdict := .witnessed goal_and_route }
]

end LawsOfLean.Across
