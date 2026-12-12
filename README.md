# Laws of Lean

[![The 48 Laws of Power in Lean. Each mark represents one ledger entry.](site/img/card.png)](https://promptitative.github.io/laws-of-lean/)

Robert Greene says Coriolanus would have won the election had he said less. A few paragraphs earlier, the crowd is already uneasy. He has just walked into the forum flanked by the aristocracy.

Was he still ahead when he began to speak?

[Try the election example](https://promptitative.github.io/laws-of-lean/#f=law04.consul) · [Read the full ledger](REPORT.md) · [Inspect the proof](LawsOfLean/Law04.lean)

This is a Lean 4 audit of selected arguments in the preface and all 48 laws of *The 48 Laws of Power*. Of 170 entries, 67 have formal checks and 103 record advice, history or empirical assumptions. Six inferences have counterexamples under the stated readings. Each has a proved alternative.

## One election, two possible histories

Grant that Coriolanus starts two votes ahead, loses ground on his entrance, loses more when he speaks and finishes two votes behind. The numbers are illustrative. Greene gives no vote totals.

| Change in margin from the entrance | Change from the speech | Final margin | Margin without the speech |
| ---: | ---: | ---: | ---: |
| −1 | −3 | −2 | +1 |
| −3 | −1 | −2 | −1 |

In both histories the speech hurts him. Only in the first does it cost him the election. [Law 4](LawsOfLean/Law04.lean) proves the exact condition in this model. Removing the speech wins him the election if and only if it restores more than his final deficit.

## Six inferences to inspect

| Passage | What the check adds |
| --- | --- |
| [Preface](LawsOfLean/Preface.lean) | Even if almost every act seeks power, the rare exceptions could include every public claim to be above the game. |
| [Law 2](LawsOfLean/Law02.lean) | Having more to prove may increase loyalty more. The extra gain still has to overcome any starting disadvantage. |
| [Law 3](LawsOfLean/Law03.lean) | Someone who cannot tell two aims apart can still prepare if one precaution covers both. |
| [Law 4](LawsOfLean/Law04.lean) | A damaging speech may come after a decisive loss of support. |
| [Law 10](LawsOfLean/Law10.lean) | Napoleon’s improvement in Talleyrand’s company leaves his progress without that company unknown. |
| [Law 23](LawsOfLean/Law23.lean) | Two patrons can fall together. Keeping old support fixed, a new patron reduces risk strictly when they cover some previously uncovered case of positive probability. The proof uses equally weighted scenarios. |

The five major gaps concern a central prediction or a reason given for it. The minor one concerns the attribution in an example from Law 10. These are judgments about the readings. None establishes that an entire law fails in practice.

## The writer with one patron and many

Law 23 describes Pietro Aretino finding freedom in service to Charles V. In Law 40 he owes his freedom to having several patrons. Charles V is among them.

[Across.lean](LawsOfLean/Across.lean) checks both readings. Count the same relationship at the same time and a single patron excludes several. Distinguish the person receiving Aretino’s work from those he can turn to and both accounts fit. The example establishes a possibility. A historical timeline would take other evidence.

We also checked the timing of attention and absence in Laws 6 and 16, and the compatibility of planning and flexibility in Laws 29 and 48.

## Verdicts

| Verdict | Entries | Evidence |
| --- | ---: | --- |
| Proved | 38 | A deduction under explicit assumptions |
| Witnessed | 18 | A model exhibiting a possibility |
| Computed | 5 | Arithmetic using numbers from the book |
| Repaired | 6 | A counterexample and a proof of a qualified claim |
| Refuted | 0 | A counterexample without a repair |
| Premise | 103 | A statement recorded in words with no proof |
| **Total** | **170** | **73 named theorems across 67 checked entries** |

[Core.lean](LawsOfLean/Core.lean) ties each verdict to its evidence. A premise has no Lean proposition. Each repair takes two proofs, one for the failure and one for the alternative. [Report.lean](Report.lean) checks coverage, duplicate IDs and consistency between verdicts and flaw labels.

## Reading the results

We read each opening judgment with the chapter’s qualifications. There are 46 sections headed *Reversal*, including some that expressly deny an exception. Laws 24 and 44 use closing warnings instead. The preface generally describes tendencies. A single exception to a tendency earns no flaw label.

Two independent AI referees checked each proposed criticism against the text. One rejected reading, for example, would have treated the five ryo saved on a tea bowl as the whole bargain. In Law 40 the buyer cares about reputation and locks the bowl away. We kept the arithmetic and modeled his priorities.

The ledger includes our own conditional tests alongside Greene’s claims. The readings explain the assumptions, including illustrative numbers. Lean checks the formal statements. It cannot decide authorial intent, verify the stories or estimate how often a tactic works. This is a selection of arguments across the book, not a sentence-by-sentence inventory.

## Reproduce the audit

Lean and Mathlib are pinned to 4.36.0. Run from the repository root.

```sh
lake exe cache get
lake build
./tools/audit.sh
lake exe report
python3 tools/site_data.py
git diff --exit-code REPORT.md site/data
```

The audit checks the ledger’s dependencies against `propext`, `Classical.choice` and `Quot.sound`. The [site](site/index.html) opens locally. Rebuild the 1600 × 900 images with `./tools/render_images.sh` and Chrome. Set `CHROME` to the executable path if needed.

The [MIT license](LICENSE) covers the code and site. The book and its source text are excluded.

[Book 1 · Zero to Lean](https://github.com/promptitative/zero-to-lean) · [promptitative](https://github.com/promptitative)
