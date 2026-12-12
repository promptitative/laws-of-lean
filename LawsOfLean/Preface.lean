module

public import LawsOfLean.Core

public section

/-! # Preface -/

namespace LawsOfLean.Preface

/-- A single person's acts. Count public professions of disengagement
separately. A strategic act may be conscious or unconscious. -/
structure Record where
  wantsPower : Bool
  strategicDisplays : Nat
  sincereDisplays : Nat
  otherStrategic : Nat
  otherSincere : Nat

def exceptions (r : Record) := r.sincereDisplays + r.otherSincere
def displays (r : Record) := r.strategicDisplays + r.sincereDisplays
def total (r : Record) := displays r + r.otherStrategic + r.otherSincere

/-- The fraction of exceptions is strictly below 1/d. -/
def frequent (r : Record) (d : Nat) := exceptions r * d < total r

def camouflage : Prop :=
  ∃ d : Nat, 0 < d ∧ ∀ r : Record, r.wantsPower = true →
    frequent r d → 0 < displays r → 0 < r.strategicDisplays

theorem counterexample : ¬camouflage := by
  rintro ⟨d, _, forces⟩
  let r : Record := ⟨true, 0, 1, d, 0⟩
  have often : frequent r d := by
    simp [frequent, exceptions, total, displays, r]
    <;> omega
  exact Nat.lt_irrefl 0 (forces r rfl often (by simp [displays, r]))

def qualified : Prop :=
  ∀ r : Record, exceptions r < displays r → 0 < r.strategicDisplays

theorem repaired : qualified := by
  intro r h
  unfold displays exceptions at h
  omega

def claims : List Claim := [
  { id := "pre.frequency", chapter := .preface, section_ := "How to read the laws",
    text := "Greene presents the laws as highly reliable tendencies illustrated by cases.",
    kind := .empirical, reading := "The preface allows exceptions. A case can illustrate a tendency without measuring how common it is.",
    verdict := .premise },
  { id := "pre.motive", chapter := .preface, section_ := "The supposed nonplayer",
    text := "Everyone wants power and most human actions pursue it.",
    kind := .empirical, reading := "A desire and a claim about how often it guides action. No numerical cutoff is supplied.",
    verdict := .premise },
  { id := "pre.camouflage", chapter := .preface, section_ := "The supposed nonplayer",
    text := "Does a common desire for power and frequent pursuit of it establish a hidden agenda in public claims to be above power games?",
    kind := .argument, reading := "Test the frequency argument alone for one person. Count even unconscious maneuvers as strategic. Allow any positive bound 1/d on the fraction of exceptions. The book names no cutoff.",
    prop := some camouflage,
    verdict := .repaired qualified counterexample repaired,
    flaw := some .nonSequitur,
    note := "One sincere display can be the only exception among arbitrarily many strategic acts. When displays outnumber all exceptions, at least one must be strategic. Specific evidence about the person can also support suspicion." }
]

end LawsOfLean.Preface
