# Calibrating claims and reporting trade-offs

## Choose a verb that matches the evidence

| Evidence | Useful wording | Boundary |
|---|---|---|
| Design goal or untested mechanism | “We design X to …” or “We hypothesize that …” | State what would distinguish the hypothesis from alternatives. |
| Single measurement, association or visual pattern | “We observe … on …” | Preserve the population, split and relevant uncertainty. |
| Controlled intervention | “Removing X changes Y by … under …” | A component effect alone may leave the proposed mechanism unresolved. |
| Matched controls and a diagnostic probe | “The results support the explanation that …” | Name the competing explanation tested and any remaining confound. |
| Consistent results across settings | “X improves Y on A and B …” | Limit generalization to the tested variation. |
| Formal proof | “Under assumptions A and B, we prove …” | Empirical performance still requires measurement. |

Use a confident verb when the evidence permits it. Remove repeated hedges and apologies. Preserve qualifiers such as “only”, “on valid pixels”, “under matched budgets”, or “we have not evaluated” when they affect interpretation. Do not imply statistical significance from the sign or size of a difference.

## Mixed results

- Identify the original question, primary endpoints, strongest relevant baseline and protocol before choosing a headline. A secondary gain cannot substitute for a failed primary objective.
- Report all material directions and magnitudes. If a subgroup reverses the main conclusion, make that reversal visible near the claim. Report a mean only with an appropriate aggregation rule.
- Place essential scope in the sentence it qualifies. Use the discussion for detailed failure analysis. Keep material conditions visible even when there is no separate limitations section.
- With matched budgets, describe the measured trade-off. With mismatched hardware, input resolution or training data, distinguish reported figures from a controlled comparison.
- Separate exploratory findings from originally planned tests. Retain null results and contradictory controls when they affect the interpretation. If no mechanism was tested, state the observation and label any explanation as a hypothesis.

**Illustration with invented values.** “Relative to the baseline, mIoU rises from 73.0% to 74.2% on A and falls from 70.0% to 67.6% on B. Under matched inference settings, latency falls from 20 to 12 ms per image.”

The changes are +1.2 and −2.4 percentage points. Latency drops by 40% relative to the 20 ms baseline. The example provides no evidence about the source of the speedup or the throughput of a different pipeline.

## Final check

Would seeing the omitted table rows, denominators or restrictions change a reader's interpretation? If so, narrow the statement or restore the evidence. If a reviewer asks about an untested condition, answer directly, explain the available evidence and identify the missing test without promising unapproved work.
