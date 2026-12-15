# Computer vision paper playbook

Use the sections relevant to the requested artifact. Venue templates, anonymity rules, review instructions and user-supplied limits take precedence over these defaults.

## 1. Frame the contribution

Ask what remains unresolved, what observation or constraint changes the approach, and what the paper establishes. A replication can resolve a discrepancy. A negative result can narrow a claim. A new design principle needs a concrete comparison with an earlier assumption and evidence of where the principle transfers.

| Contribution | Evidence to seek | Common confound |
|---|---|---|
| Method or representation | Matched comparisons, controlled variants and probes of the proposed mechanism | More data, capacity, supervision or tuning |
| Efficiency or systems | End-to-end resource costs alongside quality at comparable operating points | Different hardware, precision or timing boundaries |
| Analysis or discovery | Diagnostics that distinguish plausible explanations | A correlated factor mistaken for a cause |
| Dataset or benchmark | Coverage, annotation checks, split independence and comparable baseline evaluations | Leakage, label noise or selection bias |
| Replication | Matched recipe, versioned materials, repeated measurements and deviations | An undocumented implementation difference |

For a substantial audit, track the claim, source location, comparison, remaining alternative and warranted wording. A score difference supports an observation. A controlled change estimates an effect in that setup. A mechanistic explanation may require additional probes. Generalization claims need evaluations spanning the claimed variation.

## 2. Abstract

Start with the task and the condition that makes it difficult. Explain the key operation or finding and give the most informative result against a named baseline under a clear protocol. Include a material reversal or restriction when omission would change the takeaway. Use the venue's length limit. A proposal without results should describe its planned test.

## 3. Introduction

Connect the setting, concrete gap, observation, design choice and evidence. Identify the closest work and a checkable difference such as input, supervision, computational cost or representation. State untested explanations as hypotheses. A contribution list is useful when each item identifies a distinct artifact or finding and a way to check it.

Reverse-outline each paragraph. A reader should be able to describe the advance without the acronym. Remove repetition that adds no role-specific information. Let the abstract stand alone.

## 4. Related work

Group work by conceptual approach or assumption. Cite the source of each material comparison. Check that the cited system used the claimed setting. Describe what differs under comparable conditions. Keep reported numbers separate from reproduced scores. Avoid universal priority claims based on a partial literature search.

## 5. Method

- **Setup**. Define the inputs, outputs, training signals and notation needed downstream.
- **Overview**. Trace the path from input to prediction in the pipeline figure. Align module labels with the text and ablation rows.
- **Components**. Link each need to an operation and a property. Give relevant dimensions, equations or pseudocode. Distinguish guaranteed properties, such as a shape change, from empirical outcomes, such as better recall.
- **Learning and inference**. Explain the objective and role of each term. Identify training-only inputs and inference costs. Keep settings that affect interpretation in the main text.

## 6. Experiments

Organize around answerable questions. State enough protocol to interpret a comparison, give the result, then explain only what the evidence supports.

- Check split independence, preprocessing, input resolution, thresholds, class averaging, valid-sample rules, training budgets and baseline provenance. For sequences, examine whether adjacent frames cross splits.
- Identify single runs versus multi-run summaries. When available, give the number of runs and the meaning of error bars. Distinguish percentage points, relative changes and raw metric units.
- For efficiency, check hardware, batch size, precision, warm-up, synchronization and inclusion of preprocessing and postprocessing. Keep latency, throughput, FLOPs and peak memory distinct.
- Match the test to the claim. Use controlled variants for component effects, intermediate measurements for mechanisms, external settings for transfer, and proofs for formal statements. Joint changes alone cannot isolate individual contributions.
- Preserve negative results that constrain the claim. Document concrete failure conditions and their effect. If the failure cause is unknown, identify a discriminating experiment.

## 7. Figures, tables and captions

Choose a visual based on the comparison. A first figure might locate a measured failure, trace an operation, or show quality versus latency with the relevant baselines. Keep axes, units, direction, legend and evaluation scope legible. Mark diagrams as schematic and state how qualitative examples were selected. Avoid invented plots, images and scores. When assets are absent, provide a labeled plan.

Start the caption with a supported takeaway or identify the content when the figure is descriptive. Explain panels, markers, uncertainty and conditions needed to read it. Check text, table and figure values against the same source.

## 8. Review and rebuttal

For a review, separate conclusion-changing gaps from presentation edits. Cite the affected line, table or figure and specify the smallest correction or experiment that could resolve it. Give a readiness judgment only when requested and the reviewed material is sufficient.

For a rebuttal, follow the venue's current rules on length, anonymity, external links, new results and revisions. If the rules are unknown, keep the answer grounded in the supplied record and flag any rule-dependent addition for verification.

1. Identify each concern and retain reviewer IDs when grouping overlaps. Answer the question in the opening sentence.
2. Cite existing evidence by the actual location. For an unsupported claim, acknowledge the gap and narrow the conclusion. Explain what the available evidence does establish.
3. Report new results only if supplied or verified and permitted. Distinguish completed edits, proposed wording and future tests. Never imply that an experiment ran, an edit was made or a submission was sent without confirmation.
4. Check that every concern is answered within the available budget. For an author-facing critique, keep unresolved questions outside the reviewer-facing response.
