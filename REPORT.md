# The 48 Laws of Power in Lean

Selected arguments, advice and examples from the preface and all 48 laws. Read each result with its stated interpretation. Numbers in hypothetical models are illustrative. The historical accounts and psychological predictions have not been independently verified.

Lean checks conditional deductions (`proved`), possible examples (`witnessed`) and arithmetic (`computed`). A `repaired` inference has a counterexample and a proved alternative. A `refuted` inference has a counterexample alone. A `premise` records a claim in words and carries no proof.

**170 entries** · **6 inference gaps** · 73 theorems · 2250 lines of Lean

## By law

| Part | Entries | Proved | Witnessed | Computed | Repaired | Refuted | Premise | Flaws | of which minor |
|---|---|---|---|---|---|---|---|---|---|
| Preface | 3 | 0 | 0 | 0 | 1 | 0 | 2 | 1 | 0 |
| Law 1 | 3 | 1 | 0 | 0 | 0 | 0 | 2 | 0 | 0 |
| Law 2 | 3 | 0 | 0 | 0 | 1 | 0 | 2 | 1 | 0 |
| Law 3 | 4 | 1 | 0 | 0 | 1 | 0 | 2 | 1 | 0 |
| Law 4 | 6 | 1 | 1 | 0 | 1 | 0 | 3 | 1 | 0 |
| Law 5 | 3 | 1 | 0 | 0 | 0 | 0 | 2 | 0 | 0 |
| Law 6 | 3 | 1 | 0 | 0 | 0 | 0 | 2 | 0 | 0 |
| Law 7 | 4 | 1 | 1 | 0 | 0 | 0 | 2 | 0 | 0 |
| Law 8 | 3 | 1 | 0 | 0 | 0 | 0 | 2 | 0 | 0 |
| Law 9 | 4 | 1 | 0 | 1 | 0 | 0 | 2 | 0 | 0 |
| Law 10 | 5 | 0 | 1 | 0 | 1 | 0 | 3 | 1 | 1 |
| Law 11 | 3 | 0 | 1 | 0 | 0 | 0 | 2 | 0 | 0 |
| Law 12 | 4 | 1 | 0 | 1 | 0 | 0 | 2 | 0 | 0 |
| Law 13 | 3 | 0 | 1 | 0 | 0 | 0 | 2 | 0 | 0 |
| Law 14 | 3 | 1 | 0 | 0 | 0 | 0 | 2 | 0 | 0 |
| Law 15 | 3 | 0 | 1 | 0 | 0 | 0 | 2 | 0 | 0 |
| Law 16 | 4 | 1 | 0 | 1 | 0 | 0 | 2 | 0 | 0 |
| Law 17 | 3 | 1 | 0 | 0 | 0 | 0 | 2 | 0 | 0 |
| Law 18 | 3 | 1 | 0 | 0 | 0 | 0 | 2 | 0 | 0 |
| Law 19 | 3 | 1 | 0 | 0 | 0 | 0 | 2 | 0 | 0 |
| Law 20 | 3 | 1 | 0 | 0 | 0 | 0 | 2 | 0 | 0 |
| Law 21 | 3 | 1 | 0 | 0 | 0 | 0 | 2 | 0 | 0 |
| Law 22 | 3 | 1 | 0 | 0 | 0 | 0 | 2 | 0 | 0 |
| Law 23 | 6 | 2 | 0 | 0 | 1 | 0 | 3 | 1 | 0 |
| Law 24 | 4 | 1 | 0 | 0 | 0 | 0 | 3 | 0 | 0 |
| Law 25 | 3 | 0 | 1 | 0 | 0 | 0 | 2 | 0 | 0 |
| Law 26 | 3 | 1 | 0 | 0 | 0 | 0 | 2 | 0 | 0 |
| Law 27 | 3 | 1 | 0 | 0 | 0 | 0 | 2 | 0 | 0 |
| Law 28 | 3 | 0 | 1 | 0 | 0 | 0 | 2 | 0 | 0 |
| Law 29 | 3 | 1 | 0 | 0 | 0 | 0 | 2 | 0 | 0 |
| Law 30 | 3 | 1 | 0 | 0 | 0 | 0 | 2 | 0 | 0 |
| Law 31 | 5 | 1 | 1 | 1 | 0 | 0 | 2 | 0 | 0 |
| Law 32 | 3 | 0 | 1 | 0 | 0 | 0 | 2 | 0 | 0 |
| Law 33 | 3 | 1 | 0 | 0 | 0 | 0 | 2 | 0 | 0 |
| Law 34 | 3 | 0 | 1 | 0 | 0 | 0 | 2 | 0 | 0 |
| Law 35 | 3 | 1 | 0 | 0 | 0 | 0 | 2 | 0 | 0 |
| Law 36 | 3 | 0 | 1 | 0 | 0 | 0 | 2 | 0 | 0 |
| Law 37 | 3 | 1 | 0 | 0 | 0 | 0 | 2 | 0 | 0 |
| Law 38 | 3 | 0 | 1 | 0 | 0 | 0 | 2 | 0 | 0 |
| Law 39 | 3 | 0 | 1 | 0 | 0 | 0 | 2 | 0 | 0 |
| Law 40 | 5 | 1 | 0 | 1 | 0 | 0 | 3 | 0 | 0 |
| Law 41 | 4 | 1 | 1 | 0 | 0 | 0 | 2 | 0 | 0 |
| Law 42 | 3 | 1 | 0 | 0 | 0 | 0 | 2 | 0 | 0 |
| Law 43 | 3 | 1 | 0 | 0 | 0 | 0 | 2 | 0 | 0 |
| Law 44 | 3 | 1 | 0 | 0 | 0 | 0 | 2 | 0 | 0 |
| Law 45 | 3 | 1 | 0 | 0 | 0 | 0 | 2 | 0 | 0 |
| Law 46 | 3 | 1 | 0 | 0 | 0 | 0 | 2 | 0 | 0 |
| Law 47 | 3 | 1 | 0 | 0 | 0 | 0 | 2 | 0 | 0 |
| Law 48 | 3 | 1 | 0 | 0 | 0 | 0 | 2 | 0 | 0 |
| Across laws | 4 | 1 | 3 | 0 | 0 | 0 | 0 | 0 | 0 |
| **Total** | 170 | 38 | 18 | 5 | 6 | 0 | 103 | 6 | 1 |

## By flaw

| Flaw | Count | of which minor |
|---|---|---|
| non sequitur | 6 | 1 |

## Inferences with counterexamples

`repaired`: a counterexample to the stated inference and a proof of a narrower one. `refuted`: false as stated, with no repair offered.

### Preface

- **`pre.camouflage`** (non sequitur, repaired). *Does a common desire for power and frequent pursuit of it establish a hidden agenda in public claims to be above power games?* One sincere display can be the only exception among arbitrarily many strategic acts. When displays outnumber all exceptions, at least one must be strategic. Specific evidence about the person can also support suspicion.

### Law 2

- **`law02.loyalty`** (non sequitur, repaired). *Does having more to prove put a former enemy ahead of a friend in loyalty?* A rival improving from 1 to 3 still trails a friend improving from 4 to 5. The extra gain has to cover the initial gap and leave something over.

### Law 3

- **`law03.ignorance`** (non sequitur, repaired). *Does uncertainty about the aim by itself rule out advance preparation?* Keeping a reserve can cover either of two surprise expenses. If no feasible response can handle both aims, then nobody can guarantee coverage in advance.

### Law 4

- **`law04.consul`** (non sequitur, repaired). *Greene says Coriolanus would certainly have won the election had he said less.* The crowd was already disturbed by the procession. The speech can hurt him even if he was losing by then. In this model, silence wins exactly when the votes recovered exceed the final deficit.

### Law 10

- **`law10.influence`** (non sequitur, minor, repaired). *Can the Napoleon story establish how much of his improvement came from Talleyrand?* He might also have improved with experience alone. If he would otherwise have stayed at his starting level or fallen back, the observed gain establishes a positive effect. The account supplies a plausible mechanism.

### Law 23

- **`law23.patrons`** (non sequitur, repaired). *Does each additional patron strictly reduce the risk of being left without protection if a particular patron falls?* Two patrons can depend on the same court. If they cover the same cases, the second adds no protection. Strict improvement requires at least one previously uncovered case. Independence is unnecessary.

## The full ledger

### Preface

| Id | Section | Kind | Verdict | Claim | Reading |
|---|---|---|---|---|---|
| `pre.frequency` | How to read the laws | empirical | premise | Greene presents the laws as highly reliable tendencies illustrated by cases. | The preface allows exceptions. A case can illustrate a tendency without measuring how common it is. |
| `pre.motive` | The supposed nonplayer | empirical | premise | Everyone wants power and most human actions pursue it. | A desire and a claim about how often it guides action. No numerical cutoff is supplied. |
| `pre.camouflage` | The supposed nonplayer | argument | repaired | Does a common desire for power and frequent pursuit of it establish a hidden agenda in public claims to be above power games? | Test the frequency argument alone for one person. Count even unconscious maneuvers as strategic. Allow any positive bound 1/d on the fraction of exceptions. The book names no cutoff. |

### Law 1

| Id | Section | Kind | Verdict | Claim | Reading |
|---|---|---|---|---|---|
| `law01.judgment` | Judgment | normative | premise | Give a superior room to feel more accomplished than you. | Advice whose value depends on the goal and circumstances. |
| `law01.scope` | Reversal | empirical | premise | Greene relaxes this advice when the superior is losing power. | A prediction or qualification offered by Greene. Its frequency would need evidence. |
| `law01.visible-margin` | Judgment | argument | proved | Passing credit upward can reverse a visible lead. | A point transferred costs the junior one and adds one to the superior. This models perceived credit on a shared scale. |

### Law 2

| Id | Section | Kind | Verdict | Claim | Reading |
|---|---|---|---|---|---|
| `law02.judgment` | Judgment | normative | premise | Look beyond friends when hiring. A former rival may work harder to earn trust. | Advice whose value depends on the goal and circumstances. |
| `law02.scope` | Reversal | empirical | premise | A friend may make an unusual effort when affection or discretion matters. | A prediction or qualification offered by Greene. Its frequency would need evidence. |
| `law02.loyalty` | Judgment | argument | repaired | Does having more to prove put a former enemy ahead of a friend in loyalty? | Isolate this one reason. Grant a larger loyalty gain from the extra incentive. Compare starting levels plus gains on an illustrative additive scale. Other reasons in the chapter could affect both terms. |

### Law 3

| Id | Section | Kind | Verdict | Claim | Reading |
|---|---|---|---|---|---|
| `law03.judgment` | Judgment | normative | premise | Conceal the purpose of a move to make advance preparation harder. | Advice whose value depends on the goal and circumstances. |
| `law03.scope` | Reversal | empirical | premise | An established reputation for deceit can make an attempted diversion conspicuous. | A prediction or qualification offered by Greene. Its frequency would need evidence. |
| `law03.ignorance` | Judgment | argument | repaired | Does uncertainty about the aim by itself rule out advance preparation? | Give the observer two live possibilities with no distinguishing signal. Require a single feasible plan that works in either case. A plan can include a contingency. This tests guaranteed coverage, a stronger demand than a lucky guess. |
| `law03.two-aims` | Judgment | argument | proved | Each aim can be manageable on its own even when a single advance plan cannot cover both. | Two distinct appointments require presence in different places at the same hour. A plan picks one place. |

### Law 4

| Id | Section | Kind | Verdict | Claim | Reading |
|---|---|---|---|---|---|
| `law04.judgment` | Judgment | normative | premise | Use restraint in speech when trying to make an impression. | Advice whose value depends on the goal and circumstances. |
| `law04.scope` | Reversal | empirical | premise | Silence can provoke suspicion, especially in a superior. | A prediction or qualification offered by Greene. Its frequency would need evidence. |
| `law04.procession` | Transgression of the law | empirical | premise | The crowd initially admired Coriolanus, disliked his grand entrance and heard a boastful speech before his defeat. | These are events in the narrative. No vote totals are supplied. |
| `law04.consul` | Interpretation | argument | repaired | Greene says Coriolanus would certainly have won the election had he said less. | Grant a positive initial lead, a cost for the procession and further damage from the speech. Hold the procession fixed and remove all speech damage. These margins are hypothetical, and ties are excluded from the example. |
| `law04.same-defeat` | Interpretation | framework | witnessed | The same starting lead and final deficit can support opposite verdicts on silence. | Start two ahead and finish two behind in both histories. Swap the costs of the entrance and the speech. Only the allocation changes. |
| `law04.new-errors` | Judgment | argument | proved | A longer version raises the error rate strictly only when it adds first mistakes. | Compare the same set of deliveries. Old mistakes persist. Count each extra slip once per delivery and subtract those on deliveries already spoiled. |

### Law 5

| Id | Section | Kind | Verdict | Claim | Reading |
|---|---|---|---|---|---|
| `law05.judgment` | Judgment | normative | premise | Protect your reputation as a source of influence. | Advice whose value depends on the goal and circumstances. |
| `law05.scope` | Reversal | empirical | premise | Even a cultivated reputation for insolence can be valuable. | A prediction or qualification offered by Greene. Its frequency would need evidence. |
| `law05.backfire` | Keys to power | argument | proved | An attack that costs the attacker more standing than the target worsens their relative position. | Compare reputation differences before and after the Edison example. The assumed losses do the empirical work. |

### Law 6

| Id | Section | Kind | Verdict | Claim | Reading |
|---|---|---|---|---|---|
| `law06.judgment` | Judgment | normative | premise | Seek visibility when obscurity would otherwise keep you out of consideration. | Advice whose value depends on the goal and circumstances. |
| `law06.scope` | Reversal | empirical | premise | Repeated performances may exhaust an audience. Competing with a superior for attention can be costly. | A prediction or qualification offered by Greene. Its frequency would need evidence. |
| `law06.audience-fatigue` | Reversal | argument | proved | A growing audience can coexist with fewer interested listeners. | Measure interest as reach minus the number who tune out. The loss of attention must outrun the extra reach. |

### Law 7

| Id | Section | Kind | Verdict | Claim | Reading |
|---|---|---|---|---|---|
| `law07.judgment` | Judgment | normative | premise | Use the work of others to save time and build a reputation for speed. | Advice whose value depends on the goal and circumstances. |
| `law07.scope` | Reversal | empirical | premise | Sharing credit with someone above you may protect your position. | A prediction or qualification offered by Greene. Its frequency would need evidence. |
| `law07.delegation` | Judgment | argument | proved | Delegation saves personal time when the handoff and review fit inside the time displaced. | Keep the work retained by the delegator the same in both schedules. Include coordination and review. |
| `law07.three-ranks` | Reversal | framework | witnessed | Someone can take credit from below and yield credit above in the same hierarchy. | Start three people at equal credit. Transfer some from junior to middle, then more from middle to senior. Each transfer is feasible and total credit stays fixed. |

### Law 8

| Id | Section | Kind | Verdict | Claim | Reading |
|---|---|---|---|---|---|
| `law08.judgment` | Judgment | normative | premise | Draw the other party to you when the effort of coming weakens their position. | Advice whose value depends on the goal and circumstances. |
| `law08.scope` | Reversal | empirical | premise | The reversal favors speed when delay gives the other side time to recover. | A prediction or qualification offered by Greene. Its frequency would need evidence. |
| `law08.cost-of-waiting` | Reversal | argument | proved | Waiting can improve or erode a relative advantage. | The visitor spends effort but can also recover during the delay. Hold the host fixed and compare the two changes. |

### Law 9

| Id | Section | Kind | Verdict | Claim | Reading |
|---|---|---|---|---|---|
| `law09.judgment` | Judgment | normative | premise | Prefer a demonstration to winning an argument that leaves a grudge. | Advice whose value depends on the goal and circumstances. |
| `law09.scope` | Reversal | empirical | premise | The reversal gives argument a different purpose, buying time or deflecting attention. | A prediction or qualification offered by Greene. Its frequency would need evidence. |
| `law09.lasting-cost` | Judgment | argument | proved | A brief gain in agreement can be outweighed by lingering resentment. | Use cumulative benefits and costs on a common scale. Even a larger immediate gain loses if the later cost exceeds the initial surplus. |
| `law09.face-value` | Reversal | numeric | computed | The hundred bills in the sheriff story total the promised $10,000 at face value. | The notes turn out to be counterfeit. This checks their denominations alone. |

### Law 10

| Id | Section | Kind | Verdict | Claim | Reading |
|---|---|---|---|---|---|
| `law10.judgment` | Judgment | normative | premise | Choose companions whose habits and mood you would like to acquire. | Advice whose value depends on the goal and circumstances. |
| `law10.scope` | Reversal | empirical | premise | Greene gives the contagion principle universal scope in the closing paragraph. | A prediction or qualification offered by Greene. Its frequency would need evidence. |
| `law10.admiration` | Keys to power | empirical | premise | In the account, Napoleon admired Talleyrand and sought his company to learn from him. | Hold this intention and opportunity to learn fixed in both hypothetical histories. |
| `law10.influence` | Keys to power | argument | repaired | Can the Napoleon story establish how much of his improvement came from Talleyrand? | Test the positive contribution attributed to the association. Allow admiration, deliberate contact and improvement. The missing comparison is Napoleon at the same later date without that contact. |
| `law10.two-histories` | Keys to power | framework | witnessed | The same observations fit a benefit and no benefit. | The only difference between the two records is the outcome without contact. |

### Law 11

| Id | Section | Kind | Verdict | Claim | Reading |
|---|---|---|---|---|---|
| `law11.judgment` | Judgment | normative | premise | Make yourself difficult to replace in order to gain freedom of action. | Advice whose value depends on the goal and circumstances. |
| `law11.scope` | Reversal | empirical | premise | Making someone dependent on you can tie you to that person too. | A prediction or qualification offered by Greene. Its frequency would need evidence. |
| `law11.mutual-dependence` | Reversal | framework | witnessed | Both parties can incur a loss from separation even when one has more leverage. | Use the gap between the value of the relationship and the next best option. Both gaps are positive and one is larger. |

### Law 12

| Id | Section | Kind | Verdict | Claim | Reading |
|---|---|---|---|---|---|
| `law12.judgment` | Judgment | normative | premise | Greene recommends a conspicuously honest gesture to win trust. | Advice whose value depends on the goal and circumstances. |
| `law12.scope` | Reversal | empirical | premise | An unexpected show of honesty can deepen suspicion once deceit is expected. | A prediction or qualification offered by Greene. Its frequency would need evidence. |
| `law12.principal` | Observance of the law | numeric | computed | Lustig returns the principal and leaves with $5,000. | Count only the transfers described in the Capone anecdote. Ignore interest and expenses. |
| `law12.reverse-inference` | Reversal | argument | proved | The industrialist’s test for an official can also accept an impostor. | In the anecdote a request for a bribe suggests official status. Grant that every official makes the request. Include an imitator who asks too. The mistaken inference belongs to the character. |

### Law 13

| Id | Section | Kind | Verdict | Claim | Reading |
|---|---|---|---|---|---|
| `law13.judgment` | Judgment | normative | premise | Show a prospective ally what they stand to gain. | Advice whose value depends on the goal and circumstances. |
| `law13.scope` | Reversal | empirical | premise | Some people prefer a chance to display generosity and dislike appeals to greed. | A prediction or qualification offered by Greene. Its frequency would need evidence. |
| `law13.appeals` | Reversal | framework | witnessed | The two appeals can work on different people even if both care about their own interests. | Let helping carry both a material reward and a prestige effect. A public appeal to profit can carry a status cost for one listener. |

### Law 14

| Id | Section | Kind | Verdict | Claim | Reading |
|---|---|---|---|---|---|
| `law14.judgment` | Judgment | normative | premise | Learn about other people through ordinary conversation. | Advice whose value depends on the goal and circumstances. |
| `law14.scope` | Reversal | empirical | premise | A source can deliberately supply a false report. | A prediction or qualification offered by Greene. Its frequency would need evidence. |
| `law14.ambiguous-report` | Reversal | argument | proved | A true report and a false one can sound identical. | A Boolean report either matches the fact or reverses it. No decoder of the report alone can always recover the fact without knowing which relation holds. |

### Law 15

| Id | Section | Kind | Verdict | Claim | Reading |
|---|---|---|---|---|---|
| `law15.judgment` | Judgment | normative | premise | Treat the possibility of a rival’s return as an unresolved risk. | Advice whose value depends on the goal and circumstances. |
| `law15.scope` | Reversal | empirical | premise | The text also describes bitterness persisting after a decisive defeat. | A prediction or qualification offered by Greene. Its frequency would need evidence. |
| `law15.resentment` | Reversal | framework | witnessed | Loss of influence today can coexist with a continuing grievance and a later return. | Separate present capacity, later capacity and motivation. The example only establishes that the three conditions can coexist. |

### Law 16

| Id | Section | Kind | Verdict | Claim | Reading |
|---|---|---|---|---|---|
| `law16.judgment` | Judgment | normative | premise | Withdraw occasionally once your presence has value. | Advice whose value depends on the goal and circumstances. |
| `law16.scope` | Reversal | empirical | premise | Leave too early and you may be forgotten. | A prediction or qualification offered by Greene. Its frequency would need evidence. |
| `law16.scarcity` | Reversal | argument | proved | A rise in value per admirer can be outweighed by losing the audience. | Total attention is audience times interest per person. If half the audience remains, interest must more than double to increase the total. |
| `law16.duveen` | Keys to power | numeric | computed | The two prices in the Duveen quotation differ by a factor of five. | These are two price points from a comparison. They do not track a sale of the same work before and after withdrawal. |

### Law 17

| Id | Section | Kind | Verdict | Claim | Reading |
|---|---|---|---|---|---|
| `law17.judgment` | Judgment | normative | premise | Depart from familiar routines to unsettle expectations. | Advice whose value depends on the goal and circumstances. |
| `law17.scope` | Reversal | empirical | premise | A regular pattern can set up a surprise. Erratic behavior can also undermine trust. | A prediction or qualification offered by Greene. Its frequency would need evidence. |
| `law17.finite-history` | Reversal | argument | proved | No finite run of a pattern forces the next move. | For any length of past observation, construct two schedules that agree throughout the past and disagree at the next step. |

### Law 18

| Id | Section | Kind | Verdict | Claim | Reading |
|---|---|---|---|---|---|
| `law18.judgment` | Judgment | normative | premise | Stay in circulation to preserve access to information. | Advice whose value depends on the goal and circumstances. |
| `law18.scope` | Reversal | empirical | premise | Brief solitude can help reflection if a route back remains open. | A prediction or qualification offered by Greene. Its frequency would need evidence. |
| `law18.short-retreat` | Reversal | argument | proved | A short retreat can pay even if a long one cannot. | Assume a fixed insight gain and a positive cost per day of lost contact. At some duration the accumulated cost exceeds the gain. |

### Law 19

| Id | Section | Kind | Verdict | Claim | Reading |
|---|---|---|---|---|---|
| `law19.judgment` | Judgment | normative | premise | Find out how a particular person reacts before relying on a general rule. | Advice whose value depends on the goal and circumstances. |
| `law19.scope` | Reversal | empirical | premise | The closing argument treats knowledge of differences as useful throughout. | A prediction or qualification offered by Greene. Its frequency would need evidence. |
| `law19.one-policy` | Judgment | argument | proved | When two responses require opposite choices, no fixed choice can satisfy both. | A Boolean trait determines which of two options is acceptable. Learning the trait permits a matching choice. |

### Law 20

| Id | Section | Kind | Verdict | Claim | Reading |
|---|---|---|---|---|---|
| `law20.judgment` | Judgment | normative | premise | Keep room to choose among competing alliances. | Advice whose value depends on the goal and circumstances. |
| `law20.scope` | Reversal | empirical | premise | Waiting too long can turn eager suitors into skeptics who walk away. | A prediction or qualification offered by Greene. Its frequency would need evidence. |
| `law20.expiring-options` | Reversal | argument | proved | A day of delay can shrink the available set of alliances. | Each offer has a last valid day. Later acceptance implies earlier availability. An offer at its deadline is lost the next day. |

### Law 21

| Id | Section | Kind | Verdict | Claim | Reading |
|---|---|---|---|---|---|
| `law21.judgment` | Judgment | normative | premise | Let someone else feel intellectually superior. | Advice whose value depends on the goal and circumstances. |
| `law21.scope` | Reversal | empirical | premise | Early in a career the boss may still need evidence that you outperform competitors. | A prediction or qualification offered by Greene. Its frequency would need evidence. |
| `law21.room-between` | Reversal | argument | proved | A person can appear sharper than their peers while appearing less sharp than their superior. | On a whole-number scale with strict rankings, exactly when is there room for a middle position? |

### Law 22

| Id | Section | Kind | Verdict | Claim | Reading |
|---|---|---|---|---|---|
| `law22.judgment` | Judgment | normative | premise | When outmatched, preserve the possibility of acting later. | Advice whose value depends on the goal and circumstances. |
| `law22.scope` | Reversal | empirical | premise | The other party may refuse to relent. Someone else may benefit from a sacrifice. | A prediction or qualification offered by Greene. Its frequency would need evidence. |
| `law22.later-option` | Judgment | argument | proved | Recovery must happen while the chance to use it still exists. | Recovery time is the first usable date, closure is the first unusable one. Include the first and exclude the second. |

### Law 23

| Id | Section | Kind | Verdict | Claim | Reading |
|---|---|---|---|---|---|
| `law23.judgment` | Judgment | normative | premise | Concentrate effort on one especially productive source of support. | Advice whose value depends on the goal and circumstances. |
| `law23.scope` | Reversal | empirical | premise | When a patron could fall, several supporters may provide more protection. | A prediction or qualification offered by Greene. Its frequency would need evidence. |
| `law23.aretino` | Keys to power | empirical | premise | Greene describes Aretino finding freedom in his attachment to Charles V. | The account emphasizes the single focus of his service. Compare the network of patrons in Law 40. |
| `law23.patrons` | Reversal | argument | repaired | Does each additional patron strictly reduce the risk of being left without protection if a particular patron falls? | Fix a finite, equally weighted set of scenarios after that fall. Compare how many are covered. Keep prior support intact and even grant the new patron some effective coverage. Patrons are people, so two may cover the same cases. |
| `law23.weak-protection` | Reversal | argument | proved | Extra support cannot reduce coverage when existing help stays available. | Union keeps all previously covered cases. The strict comparison needs more. |
| `law23.lost-support` | Reversal | argument | proved | If gaining a patron can cost old support, new coverage has to exceed lost coverage. | Split the scenarios into those covered both times, those gained and those lost. Each scenario has equal weight. |

### Law 24

| Id | Section | Kind | Verdict | Claim | Reading |
|---|---|---|---|---|---|
| `law24.judgment` | Judgment | normative | premise | Cultivate influence without conspicuous self-promotion. | Advice whose value depends on the goal and circumstances. |
| `law24.scope` | The laws of court politics | empirical | premise | A courtier must get noticed while avoiding a display that provokes others. | A prediction or qualification offered by Greene. Its frequency would need evidence. |
| `law24.trust` | A warning | empirical | premise | In the closing story, Napoleon loses trust in Talleyrand after discovering the staged entertainment. | Record the outcome of the story separately from the general recommendation. |
| `law24.notice` | The laws of court politics | argument | proved | The courtier can be visible and restrained only if the audience leaves room between its thresholds. | Use a minimum for recognition and an exclusive ceiling for embarrassment on the same visibility scale. |

### Law 25

| Id | Section | Kind | Verdict | Claim | Reading |
|---|---|---|---|---|---|
| `law25.judgment` | Judgment | normative | premise | Shape how others see you instead of accepting an assigned role. | Advice whose value depends on the goal and circumstances. |
| `law25.scope` | Reversal | empirical | premise | A natural appearance can itself take rehearsal. Overacting can spoil the effect. | A prediction or qualification offered by Greene. Its frequency would need evidence. |
| `law25.natural` | Reversal | framework | witnessed | A polished performance can look as spontaneous as an unrehearsed one. | The audience observes pauses in a delivery. A speaker who needs practice can eliminate as many pauses as practice removes. |

### Law 26

| Id | Section | Kind | Verdict | Claim | Reading |
|---|---|---|---|---|---|
| `law26.judgment` | Judgment | normative | premise | Greene advises protecting a reputation by separating oneself from blame. | Advice whose value depends on the goal and circumstances. |
| `law26.scope` | Reversal | empirical | premise | When an intermediary becomes visible, blame can return to the principal. Sometimes accepting responsibility helps. | A prediction or qualification offered by Greene. Its frequency would need evidence. |
| `law26.extra-cost` | Reversal | argument | proved | A failed attempt to shift blame can cost more than accepting blame directly. | On exposed occasions count both the original blame and a positive penalty for concealment. Elsewhere take the cost as zero. Compare total burdens on a fixed sample. |

### Law 27

| Id | Section | Kind | Verdict | Claim | Reading |
|---|---|---|---|---|---|
| `law27.judgment` | Judgment | normative | premise | Greene recommends building a following around a shared promise. | Advice whose value depends on the goal and circumstances. |
| `law27.scope` | Reversal | empirical | premise | The whole group may turn on the leader together if the promise fails. | A prediction or qualification offered by Greene. Its frequency would need evidence. |
| `law27.joint-reversal` | Reversal | argument | proved | The same growth in a following increases the size of a collective reversal. | Give each person one unit of support before the reversal and one of opposition after it. New followers add twice their number to the swing. |

### Law 28

| Id | Section | Kind | Verdict | Claim | Reading |
|---|---|---|---|---|---|
| `law28.judgment` | Judgment | normative | premise | Once committed to action, avoid hesitation. | Advice whose value depends on the goal and circumstances. |
| `law28.scope` | Reversal | empirical | premise | Use boldness selectively. A habit of audacity can destroy gains from a timely gesture. | A prediction or qualification offered by Greene. Its frequency would need evidence. |
| `law28.timing` | Reversal | framework | witnessed | One bold move can improve the outcome while a second one makes the pair a net loss. | The first move earns a gain. The next carries the same gain and a larger social penalty. The values illustrate a possibility. |

### Law 29

| Id | Section | Kind | Verdict | Claim | Reading |
|---|---|---|---|---|---|
| `law29.judgment` | Judgment | normative | premise | Choose an end point and consider the obstacles before starting. | Advice whose value depends on the goal and circumstances. |
| `law29.scope` | Reversal | empirical | premise | A plan should include alternatives that preserve a goal as circumstances change. | A prediction or qualification offered by Greene. Its frequency would need evidence. |
| `law29.branching-plan` | Reversal | argument | proved | A route for each of two circumstances gives one complete conditional plan. | Both branches are feasible, the situation is observable before choosing, and both routes serve the same goal. This is a change in quantifier order for a policy. |

### Law 30

| Id | Section | Kind | Verdict | Claim | Reading |
|---|---|---|---|---|---|
| `law30.judgment` | Judgment | normative | premise | Keep preparation out of sight to make a performance seem effortless. | Advice whose value depends on the goal and circumstances. |
| `law30.scope` | Reversal | empirical | premise | For an audience that enjoys the mechanics, disclosing one part of the trick can add to the show. | A prediction or qualification offered by Greene. Its frequency would need evidence. |
| `law30.partial-disclosure` | Reversal | argument | proved | A demonstration can reveal something and still leave something undisclosed. | Each unit is an independently explainable step. At least two steps are needed for a proper, nonempty disclosure. |

### Law 31

| Id | Section | Kind | Verdict | Claim | Reading |
|---|---|---|---|---|---|
| `law31.judgment` | Judgment | normative | premise | Offer alternatives that all lead to a favorable outcome. | Advice whose value depends on the goal and circumstances. |
| `law31.scope` | Reversal | empirical | premise | Restricting another person’s options can also limit what you learn about them. | A prediction or qualification offered by Greene. Its frequency would need evidence. |
| `law31.closed-menu` | Judgment | argument | proved | When every possible selection serves the aim, whichever option is taken serves it. | The selected option must actually be on the menu. Refusal needs separate treatment if it is feasible. |
| `law31.outside-option` | Judgment | framework | witnessed | A favorable pair of choices can coexist with an unfavorable refusal. | Represent refusal by none and the two listed choices by some false and some true. The model illustrates why the word force matters here. |
| `law31.pearl-pin` | Scarf-pin anecdote | numeric | computed | The two checks in the Morgan story differ by $1,000. | Compare the offer with the check inside the box. They are alternatives. |

### Law 32

| Id | Section | Kind | Verdict | Claim | Reading |
|---|---|---|---|---|---|
| `law32.judgment` | Judgment | normative | premise | Take seriously the attraction of a hopeful story. | Advice whose value depends on the goal and circumstances. |
| `law32.scope` | Reversal | empirical | premise | Delaying delivery can exhaust an audience’s patience. Different audiences may give the same storyteller different deadlines. | A prediction or qualification offered by Greene. Its frequency would need evidence. |
| `law32.two-audiences` | Reversal | framework | witnessed | A delay one audience accepts can be too long for another. | The alchemist tells the same story, with the same delay, to groups with different tolerances. The values stand for durations in a common unit. |

### Law 33

| Id | Section | Kind | Verdict | Claim | Reading |
|---|---|---|---|---|---|
| `law33.judgment` | Judgment | normative | premise | Greene treats a personal vulnerability as a possible source of leverage. | Advice whose value depends on the goal and circumstances. |
| `law33.scope` | Reversal | empirical | premise | An emotional reaction can overshoot the intended response. | A prediction or qualification offered by Greene. Its frequency would need evidence. |
| `law33.overshoot` | Reversal | argument | proved | A reaction can cross a desired threshold and also exceed what the initiator can manage. | Model a minimum intended response and a maximum manageable one. Exceeding the second also reaches the first when the interval is well ordered. |

### Law 34

| Id | Section | Kind | Verdict | Claim | Reading |
|---|---|---|---|---|---|
| `law34.judgment` | Judgment | normative | premise | Carry yourself with confidence if you want to be treated with respect. | Advice whose value depends on the goal and circumstances. |
| `law34.scope` | Reversal | empirical | premise | Displays of rank can have the opposite effect where monarchy is resented. | A prediction or qualification offered by Greene. Its frequency would need evidence. |
| `law34.audience-values` | Reversal | framework | witnessed | The same public gesture can raise esteem in one audience and lower it in another. | Compare the same benefit of confidence against audience-specific costs of perceived arrogance. |

### Law 35

| Id | Section | Kind | Verdict | Claim | Reading |
|---|---|---|---|---|---|
| `law35.judgment` | Judgment | normative | premise | Learn when to wait and when to act quickly. | Advice whose value depends on the goal and circumstances. |
| `law35.scope` | Reversal | empirical | premise | Greene insists that even adaptation requires some control over timing. | A prediction or qualification offered by Greene. Its frequency would need evidence. |
| `law35.finish-in-time` | End time | argument | proved | Patient preparation leaves a fast finish possible only while enough time remains. | With a fixed duration for the final step, characterize all admissible starting times, including immediate completion. |

### Law 36

| Id | Section | Kind | Verdict | Claim | Reading |
|---|---|---|---|---|---|
| `law36.judgment` | Judgment | normative | premise | Consider leaving small irritations alone when a public response would magnify them. | Advice whose value depends on the goal and circumstances. |
| `law36.scope` | Reversal | empirical | premise | Watch for problems that grow if left unattended. | A prediction or qualification offered by Greene. Its frequency would need evidence. |
| `law36.watch-quietly` | Reversal | framework | witnessed | Private monitoring is compatible with public silence. | An observer receives a changing signal. Their public output stays constant even though a private assessment tracks the change. |

### Law 37

| Id | Section | Kind | Verdict | Claim | Reading |
|---|---|---|---|---|---|
| `law37.judgment` | Judgment | normative | premise | Use striking imagery to command an audience’s attention. | Advice whose value depends on the goal and circumstances. |
| `law37.scope` | Reversal | empirical | premise | The closing section rejects the idea that imagery can simply be ignored. | A prediction or qualification offered by Greene. Its frequency would need evidence. |
| `law37.attention-budget` | Keys to power | argument | proved | A spectacle can leave too little attention for scrutiny if both activities draw on a shared limit. | Grant the psychological premise that attention to the show crowds out reflection. Scrutiny requires a minimum allocation. |

### Law 38

| Id | Section | Kind | Verdict | Claim | Reading |
|---|---|---|---|---|---|
| `law38.judgment` | Judgment | normative | premise | Be selective about where you express unconventional opinions. | Advice whose value depends on the goal and circumstances. |
| `law38.scope` | Reversal | empirical | premise | An established public figure or a successful satirist may profit from standing out. | A prediction or qualification offered by Greene. Its frequency would need evidence. |
| `law38.two-audiences` | Judgment | framework | witnessed | Someone can blend into one audience and stand out before another without changing their beliefs. | Hold one opinion fixed. Switch whether the speaker shares it when the audience changes. |

### Law 39

| Id | Section | Kind | Verdict | Claim | Reading |
|---|---|---|---|---|---|
| `law39.judgment` | Judgment | normative | premise | Keep your own judgment clear when others lose their temper. | Advice whose value depends on the goal and circumstances. |
| `law39.scope` | Reversal | empirical | premise | An occasional display of anger can be deliberate, and repeated displays can lose force. | A prediction or qualification offered by Greene. Its frequency would need evidence. |
| `law39.display` | Reversal | framework | witnessed | A controlled display and a loss of control need not look different to an observer. | Model an observer who sees an outburst whenever anger is felt or acted. Choose two different underlying states with the same visible signal. |

### Law 40

| Id | Section | Kind | Verdict | Claim | Reading |
|---|---|---|---|---|---|
| `law40.judgment` | Judgment | normative | premise | Count obligations and other hidden costs when comparing an offer with a purchase. | Advice whose value depends on the goal and circumstances. |
| `law40.scope` | Reversal | empirical | premise | A free offer may lure a person who wants a bargain into an expensive commitment. | A prediction or qualification offered by Greene. Its frequency would need evidence. |
| `law40.network` | Observance · Aretino | empirical | premise | Aretino’s many patrons, including Charles V, are credited with his ability to avoid submission to any one of them. | Compare the description of his service to Charles V in Law 23. The two passages do not fix identical dates or define patronage identically. |
| `law40.tea-bowl` | Observance VI | numeric | computed | The page saved five ryo on the tea bowl. | The buyer also locks away the bowl. The five measures the cash saving alone. |
| `law40.priority` | Observance VI | argument | proved | When reputation takes strict priority, the cheaper bowl can be the worse bargain. | Compare a pair of rankings in order. Price breaks ties in reputation. A strict loss of standing cannot be offset by savings in that ordering. |

### Law 41

| Id | Section | Kind | Verdict | Claim | Reading |
|---|---|---|---|---|---|
| `law41.judgment` | Judgment | normative | premise | Build an identity distinct from that of a celebrated predecessor. | Advice whose value depends on the goal and circumstances. |
| `law41.scope` | Reversal | empirical | premise | Borrowing a famous name can help initially. Some inherited practices are worth keeping. | A prediction or qualification offered by Greene. Its frequency would need evidence. |
| `law41.first-advantage` | Judgment | argument | proved | A first mover’s advantage sets a hurdle for the successor. Its size determines the hurdle. | Award a fixed bonus to the predecessor. Whole-number scores give a precise threshold. Greene’s doubling language is treated as emphasis, with no numerical estimate assumed. |
| `law41.borrow-then-leave` | Reversal | framework | witnessed | Using the name at first and building a separate identity later can be consistent. | Let the benefit of association decline below the cost of comparison after entry. |

### Law 42

| Id | Section | Kind | Verdict | Claim | Reading |
|---|---|---|---|---|---|
| `law42.judgment` | Judgment | normative | premise | Look for a central figure behind recurring trouble within a group. | Advice whose value depends on the goal and circumstances. |
| `law42.scope` | Reversal | empirical | premise | Exclusion can backfire if that person can rally a new group elsewhere. | A prediction or qualification offered by Greene. Its frequency would need evidence. |
| `law42.only-link` | Judgment | argument | proved | If every connection between two groups needs a particular intermediary, losing that intermediary disconnects them. | Represent possible routes as lists of members. The strong assumption is that every viable route contains the same person. |

### Law 43

| Id | Section | Kind | Verdict | Claim | Reading |
|---|---|---|---|---|---|
| `law43.judgment` | Judgment | normative | premise | Build willing support by understanding what matters to people. | Advice whose value depends on the goal and circumstances. |
| `law43.scope` | Reversal | empirical | premise | The closing section offers no reversal of the recommendation. | A prediction or qualification offered by Greene. Its frequency would need evidence. |
| `law43.durable-support` | Keys to power | argument | proved | A personal stake can sustain participation after initial enthusiasm fades. | In a simple threshold model, any remaining enthusiasm is nonnegative. A stake covering the cost suffices for continued participation even when excitement drops to zero. |

### Law 44

| Id | Section | Kind | Verdict | Claim | Reading |
|---|---|---|---|---|---|
| `law44.judgment` | Judgment | normative | premise | Greene describes imitation as a way to unsettle a rival or create a sense of affinity. | Advice whose value depends on the goal and circumstances. |
| `law44.scope` | Warning on mirrored situations | empirical | premise | A resemblance to an earlier public figure can trigger unwanted associations. | A prediction or qualification offered by Greene. Its frequency would need evidence. |
| `law44.surface` | Warning on mirrored situations | argument | proved | A shared outward feature need not identify what lies behind it. | A classifier that sees only the shared feature must give the two people the same answer. It cannot correctly assign distinct histories to both. |

### Law 45

| Id | Section | Kind | Verdict | Claim | Reading |
|---|---|---|---|---|---|
| `law45.judgment` | Judgment | normative | premise | Introduce innovations gradually where familiar ways still hold value. | Advice whose value depends on the goal and circumstances. |
| `law45.scope` | Reversal | empirical | premise | After a painful past, a conspicuous break may be welcome. | A prediction or qualification offered by Greene. Its frequency would need evidence. |
| `law45.stages` | Judgment | argument | proved | A reform too large to be accepted in one step may be feasible in two. | Assume the same acceptance limit applies afresh to each step. Split the total into two bounded amounts. The theorem also gives the exact limit of this strategy. |

### Law 46

| Id | Section | Kind | Verdict | Claim | Reading |
|---|---|---|---|---|---|
| `law46.judgment` | Judgment | normative | premise | Make a harmless imperfection visible if success attracts envy. | Advice whose value depends on the goal and circumstances. |
| `law46.scope` | Reversal | empirical | premise | Once envy is entrenched, conspicuous efforts to placate someone may make matters worse. | A prediction or qualification offered by Greene. Its frequency would need evidence. |
| `law46.relative-gain` | Parable of the two petitioners | argument | proved | In the parable, an envious person can improve their relative position while personally losing. | Both start equal. If one incurs a positive loss and the other incurs twice as much, the first finishes ahead. This explains the incentive without endorsing it. |

### Law 47

| Id | Section | Kind | Verdict | Claim | Reading |
|---|---|---|---|---|---|
| `law47.judgment` | Judgment | normative | premise | Set the goal in advance so success does not tempt you to go beyond it. | Advice whose value depends on the goal and circumstances. |
| `law47.scope` | Reversal | empirical | premise | The reversal distinguishes finishing the original contest from entering new ones. | A prediction or qualification offered by Greene. Its frequency would need evidence. |
| `law47.stop` | Reversal | argument | proved | Completing every original task and taking on no additional tasks fixes the stopping point. | Let the goal and the completed set be predicates. The two directions of inclusion rule out both omissions and expansion. |

### Law 48

| Id | Section | Kind | Verdict | Claim | Reading |
|---|---|---|---|---|---|
| `law48.judgment` | Judgment | normative | premise | Keep the ability to change course when circumstances shift. | Advice whose value depends on the goal and circumstances. |
| `law48.scope` | Reversal | empirical | premise | Adaptability can include a period of concentration and a stable long-term purpose. | A prediction or qualification offered by Greene. Its frequency would need evidence. |
| `law48.flexible` | Judgment | argument | proved | A fixed course is sufficient precisely when some action fits all circumstances. | For any set of circumstances, imagine a unique suitable response in each. A single action works everywhere exactly when those responses never differ. Assume at least one circumstance. |

### Across laws

| Id | Section | Kind | Verdict | Claim | Reading |
|---|---|---|---|---|---|
| `x.aretino` | Laws 23 and 40 | framework | witnessed | Aretino can have one main engagement and multiple sources of support. | Read Law 23 as concentrated service and Law 40 as access to patrons. One person receives the work. That person and at least one other supply support. This is a possible reconciliation, not a timeline. |
| `x.same-patrons` | Laws 23 and 40 | argument | proved | If both accounts count exactly the same kind of patron at the same time, one and many are incompatible. | Assume a single relation at one date. Two distinct patrons cannot both be its unique member. Greene does not specify those matching conditions. |
| `x.attention` | Laws 6 and 16 | framework | witnessed | Seeking attention early and leaving later can follow the very same rule. | Model establishment as a date strictly after entry. Be visible before that date and absent for one period at it, with visibility resuming later. |
| `x.goal-and-route` | Laws 29 and 48 | framework | witnessed | Planning through to a goal and adapting on the way can both be essential. | For each observed state a different route reaches the same destination. Exhibit a contingent plan and rule out a fixed route. The destination is the Boolean true. |
