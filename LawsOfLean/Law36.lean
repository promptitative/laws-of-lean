module

public import LawsOfLean.Core

public section

/-! # Attention to small problems -/

namespace LawsOfLean.Law36

theorem watch_quietly :
    ∃ publicSignal privateSignal : Bool → Bool,
      publicSignal false = publicSignal true ∧ privateSignal false ≠ privateSignal true := ⟨fun _ => false, id, rfl, by decide⟩

def claims : List Claim := [
  { id := "law36.judgment", chapter := .ch 36, section_ := "Judgment",
    text := "Consider leaving small irritations alone when a public response would magnify them.",
    kind := .normative, reading := "Advice whose value depends on the goal and circumstances.",
    verdict := .premise },
  { id := "law36.scope", chapter := .ch 36, section_ := "Reversal",
    text := "Watch for problems that grow if left unattended.",
    kind := .empirical, reading := "A prediction or qualification offered by Greene. Its frequency would need evidence.",
    verdict := .premise },
  { id := "law36.watch-quietly", chapter := .ch 36, section_ := "Reversal",
    text := "Private monitoring is compatible with public silence.",
    kind := .framework, reading := "An observer receives a changing signal. Their public output stays constant even though a private assessment tracks the change.",
    prop := some (∃ publicSignal privateSignal : Bool → Bool,
      publicSignal false = publicSignal true ∧ privateSignal false ≠ privateSignal true),
    verdict := .witnessed watch_quietly }
]

end LawsOfLean.Law36
