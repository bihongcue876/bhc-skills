# Select evidence by experimental question

Choose evidence for the assigned question and deliverable. Combine, skip, or extend these examples as needed. They do not prescribe sections, experiments, or figures. Where material is missing, separate supported conclusions from any proposed follow-up.

**For an unfamiliar exercise**, follow the verb in the prompt. Reproduction calls for checkable steps and results. Comparison needs shared conditions and differences. Design calls for constraints and choices. Explanation connects observations to a mechanism. An artifact may need only the file and its acceptance evidence. Answer a single question directly.

## 1. Computer science, algorithms, and data structures

- Define input constraints, representation, and a key invariant. Use an intermediate state to explain how the algorithm preserves it. For complexity, define the input size and case. Distinguish an analytical bound from measured runtime.
- Pick an input that separates competing implementations. Explain duplicate values, tie-breaking, empty inputs, boundaries, and failure behavior where relevant. Check order and final state.
- Mark the decisive branch in a short trace. If available, show a condition under which the difference disappears. The same order can incur different costs, and equal totals can conceal different orders. A single verified input supports a claim about that input.
- Explain what the design preserves, such as duplicate keys or the ability to remove one occurrence. For accumulation, check individual bounds, the total, and intermediate types. For n terms in the range 0 to M, the sum is at most n × M. A narrow multiplication can overflow before assignment to a wider variable.

## 2. Operating systems, networks, and performance

- Identify a simulation, replay, or live measurement. State initial conditions, units, workload, timing boundaries, concurrency, and relevant resources. Simulated steps alone cannot establish latency in milliseconds.
- Hold task, data, and timing boundaries constant. Document actual warm-up, repetitions, variation, and outlier treatment. Show raw values for small samples. Give denominators and sample counts for throughput or latency percentiles.
- Choose a memory layout, request trace, timing diagram, or performance curve. Speedup equals baseline elapsed time divided by new elapsed time for the same work. When several factors changed, limit any claim attributing the difference to one optimization.
- Distinguish resource use from completed work. A trip to a turnaround point can add travel without serving a request. Retries can add traffic without additional deliveries. Label an event index as a step. Claims about waiting time need a timing definition and records of arrival and service start.

## 3. Software engineering, testing, and human–computer interaction

- Start from a testable requirement. State the acceptance condition, prior state, action, observable result, and verdict. Check whether critical state was saved, rolled back, or preserved. A confirmation message establishes only what the interface displayed.
- For a defect, connect reproducible conditions, expected and observed behavior, the reason for the fix, a matched retest, and any neighboring regression cases. Distinguish unit, integration, and acceptance testing.
- Choose normal, valid boundary, and invalid cases according to risk. A valid field paired with an invalid one can reveal a partial update. Inspect the state and retry with corrected input when appropriate. For automated checks, give the source of expected values, what was checked, and how cases were counted. Distinguish a fault deliberately introduced in a test copy from a defect in the submitted version.
- Consider a requirements-to-test table, state diagram, or user task flow. For usability studies, specify participant count, completion criteria, timing, consent, and de-identification. Limit claims to the population and tasks observed.

## 4. Big data, databases, and distributed processing

- Name the source and permissions, unit of analysis, rows and bytes, keys, and handling of missing or duplicate values. Reconcile record counts or check an aggregate. Explain row growth after a join in terms of key multiplicity.
- State partition count, resources, workload, and observation window. Support claims about skew with per-partition counts or task times. For query optimizations, check result equivalence before interpreting cost or runtime.
- Consider a dataflow diagram, row counts at stage boundaries, a partition distribution, or a resource comparison. Distinguish events, unique users, and accumulated records. State whether results describe a sample or the full dataset.

## 5. Data science and machine learning

- Define the task, observation unit, target, baseline, and metric. Explain the train, validation, and test split, including where preprocessing was fitted. Check for leakage by entity or time when records are dependent.
- Compare models under a common protocol on the same evaluation set. For skewed classes, present relevant class counts, confusion matrices, precision, or recall. A change from 80% to 84% is four percentage points or a 5% relative increase.
- Explain a prediction or error using a specific example. Distinguish information gain, training fit, and held-out performance. Without independent evaluation, limit generalization claims. Statistical significance needs an appropriate design, data, and test.

## 6. Information security, privacy, and compliance coursework

- State authorized scope, data provenance, protection goal, and decision criteria. Work from course-provided redacted evidence or synthetic data. Use benign integrity checks, privacy summaries, or compliance records to explain the outcome.
- For example, compare category counts before and after redaction and summarize any categories still requiring manual review. Removing names alone cannot establish anonymity. State the observed scope and unresolved risks.
- Inspect figures and appendices for account identifiers, personal information, keys, internal addresses, and sensitive logs. Retain the minimum needed for the conclusion. Exclude reusable attack procedures and details of real targets.

## 7. IT fundamentals, productivity tools, and digital media

- For spreadsheets and data preparation, check formula references, filters, counts, spot calculations, or saved results. A filtered view alone cannot establish that the underlying records were deleted.
- For web pages, visualizations, images, audiovisual material, or document production, compare the artifact with the assigned functions, material permissions, relevant settings, and exported result. State the scope of any readability, accessibility, or compatibility check. An artifact alone cannot establish how it was created.

## 8. Hardware, digital logic, and instrumentation

- Select a schematic, state table, waveform, reading, or calibration record as needed. Define signals, sampling conditions, measurement ranges, and units. Distinguish simulation, ideal calculation, and observed values.
- Quantify deviations from predictions. Retain alternative explanations where measurement error remains plausible. Include relevant equipment settings, connections, and conditions without imposing unrelated code listings or software debugging sections.

## Match the verb to the evidence

| Material available | Defensible wording | What remains open |
|---|---|---|
| A source branch | “The function returns an error for an out-of-range argument.” | Actual runtime response and before-and-after state |
| A single run | “In this run, the program recorded …” | Variation across runs or conditions |
| Matching hand calculation and output | “For this input, the output matched the hand calculation.” | Independent cases or a broader correctness argument |
| A difference without an isolated cause | “One possible explanation is …” | A comparison isolating that factor |
| A proposed improvement | “A follow-up test could establish …” | An implemented change and a retest |
