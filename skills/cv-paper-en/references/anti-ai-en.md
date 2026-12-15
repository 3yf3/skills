# Editing English CV prose

## Match the edit to the request

For proofreading, keep the existing claims and order. For trimming, remove repeated context before cutting evidence. For restructuring, make the dependencies between the problem, design decision and test easy to follow. Keep the author's terminology and voice. Meet the requested word or character budget and state any unresolved conflict with required content.

## Prefer precise language

| Pattern | Editorial decision |
|---|---|
| “In recent years … has attracted increasing attention” | Open with the concrete task or failure condition if the history adds no context. |
| “leverage”, “utilize”, “harness” | Use a more precise operation when known, or “use” when equivalent. Preserve technical terms such as leverage scores. |
| “pivotal”, “remarkably”, “seamlessly” | Replace ungrounded praise with a verified result or remove it. |
| “adaptive representation enhancement” | Describe what is computed and over which inputs, using only supplied details. |
| Repeated “Furthermore” or “Moreover” | Express the logical relation through a shared subject, dependency or contrast. |
| A chain of “making”, “enabling” and “thereby demonstrating” | Retain a supported consequence. Cut filler or split an overloaded sentence. Check whether the edit strengthens causality. |
| Repetitive lists of modules | Show how outputs become inputs or how one design choice motivates another. Keep a list when the components really are independent. |

Use sentence length, punctuation and transitions to clarify scope. Respect explicit style preferences. A word or punctuation mark alone cannot establish how text was produced. Do not promise detector outcomes.

**Editing example.** “We leverage a shared encoder to process both images, thereby enabling highly effective feature extraction.” becomes “We process both images with a shared encoder.” Nothing in the source establishes a performance advantage. Avoid supplying a kernel size, stride or training objective to make the sentence sound more specific.

## Preserve the technical record

- Keep equations, math delimiters, citation keys, `\ref`, `\eqref`, `\label`, custom macros, float bindings, file paths and table structure intact unless the task explicitly targets them. Edit visible prose inside a caption without changing command structure. Escape literal percent signs as `\%` in LaTeX prose.
- Check that references remain attached to the correct work after merging or moving sentences. Preserve anonymity placeholders, negations, model versions, experimental splits, denominators, units, precision and uncertainty.
- For direct source edits, compare protected elements before and after. If only a snippet is visible, limit claims about verification to that snippet. Keep unresolved source conflicts outside clean manuscript prose.
