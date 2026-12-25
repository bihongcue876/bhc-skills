# From a template to a report

## Identify what each source controls

Distinguish the blank form, assignment, marking scheme, current draft, exemplars, source code, and run records. A file called a template may be a completed report for another course. Inspect the body, headers, table cells, captions, and notes. Render the document if its layout carries instructions.

| Situation | Response |
|---|---|
| A form fixes headings or cells | Work on a copy and fill the assigned places in order. Preserve the cover, headers, footers, margins, styles, merged cells, equations, and caption fields. Distinguish permanent questions from replaceable hints. |
| The rubric asks for exception analysis and the form has only a results field | Place a consequential failure and recovery in that field or an existing discussion field. Respect restrictions on extra headings. |
| The form is short | Remove repeated narration first. Use a comparison row or a figure where it saves space. Move logs to an appendix only when permitted. Keep the type readable, captions intact, and required content present. |
| An exemplar is available without an official form | Check whether its structure is requested. Otherwise draw on its prose and organize the minimum material around purpose, procedure, results, and interpretation. A short narrative can suffice. |
| The example uses first person and this assignment specifies an impersonal voice | Keep its way of explaining the experiment. Make an algorithm, variable, measurement, or operation the subject. |
| A preference conflicts with an explicit submission rule | Identify the precise conflict and offer a compatible arrangement. Ask about material conflicts that remain. Describe which requirements the deliverable meets. |

For example, a form offers just two cells, Design and Verification. The rubric asks for structure, correctness, exception handling, and limitations. Place the data structure and its rationale under Design. Use Verification for a controlled comparison, the state following a rejected input, and one untested condition. For the same experiment on a question sheet, answer each question in order and cross-reference existing evidence by question number.

## Apply a plain academic layout

Compare a completed page with the blank form. New content should follow the existing headings naturally. Preserve institutional styling, fixed tables, signature fields, and marker space. Use the following defaults only where the format is open. The short report and observation sheet are optional layout examples with editable fields. Answer brief questions directly when no document is needed.

- **Page and hierarchy.** If no cover is required, begin with the experiment title and essential identification, then start the report. Use size, weight, and modest paragraph spacing for hierarchy. Omit ornamental rules, chapter splash pages, banners, repeated slogans, and oversized gaps.
- **Text and paragraphs.** Prefer connected prose. Number steps or parallel items when the ordering helps. Reuse existing paragraph styles. Avoid bolding every sentence, pages of bullets, colored keywords, and callout boxes. Use spacing controls instead of repeated blank lines.
- **Tables and figures.** Add a table when readers need to look up or compare values. Prefer thin rules, a white background, clear headers, and consistent units. Use line patterns, marker shapes, arrows, and direct labels first. Retain meaningful colors with a redundant cue for grayscale readers. Preserve original screenshots and warnings.
- **Language.** State the input, action, and verified result. Replace promotional language such as “Our exceptional safeguards ensure data integrity” with “The importer rejected the empty ID. A fresh query still returned 18 records” when the query is documented. Keep mechanisms, qualifications, and counterexamples.
- **Delivery.** Replace confirmed bracketed prompts in a working copy. Preserve array indices, intervals, citation numbers, and required questions. Leave unavailable required fields blank and mention them in the handoff. Check that headings, captions, legends, and measurements remain readable in grayscale.

## Choose a voice for the audience

Inspect how an exemplar introduces a question, chooses a subject, develops a causal explanation, cites a measurement, and ends a paragraph. Transfer useful choices. Retain precise, natural sentences already in the draft. Avoid wholesale synonym substitution.

| Purpose | Alternative phrasings of the same illustrative case |
|---|---|
| Concise course report | Both runs left 12 MB free. In the second run the largest contiguous block was 5 MB, so the 8 MB request failed. |
| Engineering verification | With total free space fixed at 12 MB, the largest block was set to 8 MB in one run and 5 MB in the other. Only the first run satisfied the 8 MB request. |
| Teaching explanation | The allocation needs consecutive addresses. The second layout had 12 MB free in total, but its largest block held only 5 MB. It could not hold an 8 MB allocation. |
| Personal reflection, if permitted and confirmed by the author | I initially checked only total free space. Recording the largest contiguous block on the second run explained the difference. |

Without an exemplar, start with plain academic prose. Use active voice where it clarifies the actor or decision. “We” requires an actual group or an appropriate disciplinary convention. Keep units and terminology consistent with the assignment. Preserve case, spelling, and significant spaces in commands and identifiers. Expand unfamiliar abbreviations once.

## Develop a verifiable explanation

1. Decide what difference needs explaining before adding an equation, table, or figure. Give each paragraph one question. Lead with a subject or finding, locate the observation in its conditions, and explain the mechanism and limits where supported.
2. Replace empty process verbs with observable actions. “The parser rejected the row with a missing date and retained all 18 imported rows” conveys the outcome of an error-handling test. Use the actual record in a real report.
3. Separate observation, calculation, and conjecture. A single measurement describes one run. Identify confounders when more than one condition changed. A shorter runtime alone cannot establish a higher cache hit rate. Check timing boundaries, sample composition, units, and revisions before declaring a surprising result unexplained.
4. Select debugging incidents for their explanatory value. Connect the trigger and symptom to a supported cause, the smallest relevant change, a matched retest, and a transferable lesson. Where the cause is uncertain, state which factor remains untested. Write a coherent paragraph without imposing the same labels on every incident.
5. Explain the missing evidence behind a limitation, the test that would address it, and which conclusion might change. Keep proposed work prospective. If reflection is required, address a design trade-off, a concrete shortcoming with a remedy, and a lesson grounded in the experiment. Combine or separate them as the form allows.

## Use a principle to explain one observation

For a “why” question, find a point where two plausible explanations predict different observations. A retry increases the number of transmissions. A receiver that suppresses duplicates may deliver the same number of distinct messages. Locate the retry in the record so the reader can reconcile the counts. Two sentences may suffice. Use these questions selectively and keep them out of the report headings.

- **What does the measure count?** Name the event, the quantity it increases, and what stays unchanged. Identify the denominator. Distinguish an empty sample from measurements of zero.
- **Why this design?** Tie a constraint to a decision, the failure it prevents, or its cost. A clearer error message may help locate a field. A claim that the data survived also needs evidence of state before and after the error.
- **Which step separates the explanations?** Align the input, revision, and definitions. Cross-check a calculation against a breakpoint, action history, or intermediate artifact. If the calculation changed, show the omitted term and revised value. For a change in implementation, give a matched retest when available. Leave unresolved alternatives open.
- **How far does the finding apply?** A reflection can begin with an observation that changed an interpretation. Identify a case excluded by the assumptions, the conclusion it affects, and the next measurement that could address it. Keep extensions relevant to the objective.

## Figures, tables, and raw output

A structure diagram assigns responsibilities, a flowchart shows decisions, a sequence of states explains changes, and a screenshot records observed behavior. Select the form that answers the question. Supply each type explicitly required. Direct the reader to the relevant difference in a figure or table without repeating every value in prose.

When a rule appears in the requirements, flowchart, and results, check that all three agree. For “Has this ID already been processed?”, both branches should show the counting decision. Link the example to the ID in the record. Identify any untested branch. Totals alone cannot establish a particular sequence of events.

Label objects, axes, units, ranges, and symbols. Match scales across comparisons or explain differences. Distinguish step number from elapsed time. Preserve enough input and context to interpret an excerpt, remove private details, and mark omissions. Identify data sources for reconstructed plots. Label simulations separately from authentic captures. If drawing is unavailable, supply an editable table or figure specification and identify any required figure still missing.

## Translation and delivery

Use one verified set of facts for paired reports and write idiomatically in each language. Check terminology, comparison groups, negation, precision, figure references, and the difference between possibility and confirmation. Translate only the requested sections when the assignment calls for bilingual abstracts. Keep original interface text where required and explain it in the caption.

Open the version intended for submission and check the cover, figures, equations, contents, pagination, references, and appendices. Export after updating fields and headings. Confirm that the PDF and editable copy reflect the same revision. Retain the original unless the user requests replacement. Report only checks actually performed. For a single submission attempt, prioritize wrong-file, omission, and invalid-conclusion risks.
