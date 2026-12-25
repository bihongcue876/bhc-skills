# From a template to a report

## Identify what each source controls

Distinguish the blank form, assignment, marking scheme, current draft, exemplars, source code, and run records. A file called a template may be a completed report for another course. Inspect the body, headers, table cells, captions, and notes. Render the document if its layout carries instructions.

| Situation | Response |
|---|---|
| A form fixes headings or cells | Work on a copy and fill the assigned places in order. Preserve the cover, headers, footers, margins, styles, merged cells, equations, and caption fields. Distinguish permanent questions from replaceable hints. |
| The rubric asks for exception analysis and the form has only a results field | Place a consequential failure and recovery in that field or an existing discussion field. Respect restrictions on extra headings. |
| The form is short | Remove repeated narration first. Use a comparison row or a figure where it saves space. Move logs to an appendix only when permitted. Keep the type readable, captions intact, and required content present. |
| An exemplar is available without an official form | Unless its structure is required, study how evidence supports the answer and organize the content around the current task. A short narrative can suffice. |
| The example uses first person and this assignment specifies an impersonal voice | Make an algorithm, variable, measurement, or operation the subject. Preserve the grounds for the judgment. |
| A user request conflicts with an explicit submission rule | Identify the precise conflict and offer a compatible arrangement. Ask about material conflicts that remain. Describe which requirements the deliverable meets. |

For example, a form offers just two cells, Design and Verification. The rubric asks for structure, correctness, exception handling, and limitations. Place the data structure and its rationale under Design. Use Verification for a controlled comparison, the state following a rejected input, and one untested condition. For the same experiment on a question sheet, answer each question in order and cross-reference existing evidence by question number.

## Apply a plain academic layout

Compare a completed page with the blank form. New content should follow the existing headings naturally. Preserve institutional styling, fixed tables, signature fields, and marker space. Use the following defaults only where the format is open. The short report and observation sheet are optional layout examples with editable fields. Answer brief questions directly when no document is needed.

- **Page and hierarchy.** A standalone report without a required cover can start with the experiment title. Include course and author details as required. Omit identifying details for anonymous review. Use size, weight, and modest paragraph spacing for hierarchy. Omit ornamental rules, chapter splash pages, banners, repeated slogans, and oversized gaps.
- **Text and paragraphs.** Prefer connected prose. Number steps or parallel items when the ordering helps. Reuse existing paragraph styles. Avoid bolding every sentence, pages of bullets, colored keywords, and callout boxes. Use spacing controls instead of repeated blank lines.
- **Tables and figures.** Add a table when readers need to look up or compare values. Prefer thin rules, a white background, clear headers, and consistent units. Use line patterns, marker shapes, arrows, and direct labels first. Retain meaningful colors with a redundant cue for grayscale readers. Keep original screenshots intact locally and retain relevant warnings in the delivery copy.
- **Language.** State the input, action, and verified result. Replace promotional language such as “Our exceptional safeguards ensure data integrity” with “The importer rejected the empty ID. A fresh query still returned 18 records” when the query is documented. Keep mechanisms, qualifications, and counterexamples.
- **Delivery.** Replace confirmed bracketed prompts in a working copy. Preserve array indices, intervals, citation numbers, and required questions. Leave unavailable required fields blank and mention them in the handoff. Check that headings, captions, legends, and measurements remain readable in grayscale.

## Use clear academic prose

Answer the question in concise, connected paragraphs. Name the groups and conditions at the first comparison and use terms consistently. Where related concepts lead to different conclusions, show the distinction in the record. For example, even with enough total free space, a contiguous allocation depends on the largest available block. Retain accurate, natural sentences when revising a draft.

| Purpose | Alternative phrasings of the same illustrative case |
|---|---|
| Concise course report | Before the request, both configurations had 12 MB free. Their largest contiguous blocks were 8 MB and 5 MB, respectively. Only the first could allocate a contiguous 8 MB block. |
| Engineering verification | Each configuration started with 12 MB free. The largest contiguous block measured 8 MB in the first and 5 MB in the second. Each received one request for a contiguous 8 MB block. The first allocation succeeded and the second failed. |
| Teaching explanation | The request needed 8 MB in one piece. The second configuration had 12 MB free before the request, but its largest block held only 5 MB, so the request failed. |

For a requested reflection or team account, first person can convey documented experience. Keep units and terminology consistent with the assignment. Preserve case, spelling, and significant spaces in commands and identifiers. Expand unfamiliar abbreviations once.

## Develop a verifiable explanation

1. Identify each question to address before adding an equation, table, or figure. A paragraph can focus on one question. A single table can compare several results. State the conditions of observation and explain the mechanism and limits where supported.
2. Replace empty process verbs with observable actions. “The parser rejected the row with a missing date and retained all 18 imported rows” conveys the outcome of an error-handling test. Use the actual record in a real report.
3. Separate observation, calculation, and conjecture. A single measurement describes one run. Identify confounders when more than one condition changed. A shorter runtime alone cannot establish a higher cache hit rate. Check timing boundaries, sample composition, units, and revisions before declaring a surprising result unexplained.
4. Start a debugging discussion with a rule that predicts behavior. For a specific input, state the expected condition at a key step, locate the first recorded divergence, and explain how it led to the symptom. Use available evidence to explain why the change worked and what a matched retest and neighboring cases ruled out. If only the final output survives, report the observed behavior and open questions.
5. Explain the missing evidence behind a limitation, the test that would address it, and which conclusion might change. Keep proposed work prospective. A reflection may discuss a design trade-off, a shortcoming and remedy, or a change in understanding. Answer each required part. If the only question concerns a change in your understanding of sampling error, give the prior view and the observation that changed it.

## Connect observations to principles

For a “why” question, find a point where two plausible explanations predict different observations. A retry increases the number of transmissions. A receiver that suppresses duplicates may deliver the same number of distinct messages. Locate the retry in the record so the reader can reconcile the counts. Two sentences may suffice. Use these questions selectively and keep them out of the report headings.

- **What does the measure count?** State when each reading was taken or what interval it covers. Identify which events affect the total and which count toward the denominator. Observed zeros count as observations. Missing records cannot be treated as zeros. An empty sample has no mean.
- **Why this design?** Tie a constraint to a decision, the failure it prevents, or its cost. A clearer error message may help locate a field. A claim that the data survived also needs evidence of state before and after the error.
- **Which step separates the explanations?** Align the input, revision, and definitions. Cross-check a calculation against a breakpoint, action history, or intermediate artifact. If the calculation changed, show the omitted term and revised value. For a change in implementation, give a matched retest when available. Leave unresolved alternatives open.
- **How far does the finding apply?** A reflection can begin with an observation that changed an interpretation. Identify a case excluded by the assumptions, the conclusion it affects, and the next measurement that could address it. Keep extensions relevant to the objective.

## Figures, tables, and raw output

A structure diagram assigns responsibilities, a flowchart shows decisions, a sequence of states explains changes, and a screenshot records observed behavior. Select the form that answers the question. Supply each type explicitly required. Direct the reader to the relevant difference in a figure or table without repeating every value in prose.

When a rule appears in the requirements, flowchart, and results, check that all three agree. For “Has this ID already been processed?”, both branches should show the counting decision. Link the example to the ID in the record. Identify any untested branch. Totals alone cannot establish a particular sequence of events.

- **Support comparisons.** Identify the subject and conditions in the caption. Label axes with variables and units. Match scales across comparisons or explain differences. Start bars at zero when length encodes magnitude. Label step indices as steps. Define error bars and give sample sizes. A single measurement cannot establish variation across runs.
- **Make values easy to check.** Put units in table headers, align numbers by decimal point or right edge, and match precision to the records. Give missing values a distinct marker. Cross-check key plotted points, table entries, and calculations in the text.
- **Inspect at the delivered size.** Check for obscured data and overlapping labels. Keep captions with their figures or tables, repeat headers on continuation pages, and check for clipped rows. Rearrange or split a figure if scaling it down obscures text.

Keep original screenshots and logs locally. Preserve essential inputs, feedback, and context in the delivery copy. Mark omissions or redactions. Check that moving an overlay, undoing a crop, or copying text cannot reveal sensitive content in the exported file. Identify data sources for reconstructed plots. Label simulations separately from authentic captures. If drawing is unavailable, supply an editable table or figure specification and identify any required figure still missing.

## Translation and delivery

Use one verified set of facts for paired reports and write idiomatically in each language. Check terminology, comparison groups, negation, precision, figure references, and the difference between possibility and confirmation. Translate only the requested sections when the assignment calls for bilingual abstracts. Keep original interface text where required and explain it in the caption.

Open the version intended for submission and check the cover, figures, equations, contents, pagination, references, and appendices. Export after updating fields and headings. Confirm that the PDF and editable copy reflect the same revision. Retain the original unless the user requests replacement. Report only checks actually performed. For a single submission attempt, prioritize wrong-file, omission, and invalid-conclusion risks.
