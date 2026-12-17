# Select evidence by experimental question

Identify the property under test. Choose only the evidence needed to support the conclusion. Combine disciplines when appropriate. When measurements are missing, separate a proposed check from the conclusion already supported. These options do not prescribe headings.

## 1. Computer science, algorithms, and data structures

- Define input constraints, representation, and a key invariant. Use an intermediate state to explain how the algorithm preserves it. For complexity, define the input size and case. Distinguish an analytical bound from measured runtime.
- Pick an input that separates competing implementations. Explain duplicate values, tie-breaking, empty inputs, boundaries, and failure behavior where relevant. Check order and final state.
- Use a short trace or before-and-after table. Equal totals can conceal different processing orders. A single verified input supports a claim about that input.

## 2. Operating systems, networks, and performance

- Identify a simulation, replay, or live measurement. State initial conditions, units, workload, timing boundaries, concurrency, and relevant resources. Simulated steps alone cannot establish latency in milliseconds.
- Hold task, data, and timing boundaries constant. Document actual warm-up, repetitions, variation, and outlier treatment. Show raw values for small samples. Give denominators and sample counts for throughput or latency percentiles.
- Choose a memory layout, request trace, timing diagram, or performance curve. Speedup equals baseline elapsed time divided by new elapsed time for the same work. When several factors changed, limit any claim attributing the difference to one optimization.

## 3. Software engineering, testing, and human–computer interaction

- Start from a testable requirement. State the acceptance condition, prior state, action, observable result, and verdict. Check whether critical state was saved, rolled back, or preserved. A confirmation message establishes only what the interface displayed.
- For a defect, connect reproducible conditions, expected and observed behavior, the reason for the fix, a matched retest, and any neighboring regression cases. Distinguish unit, integration, and acceptance testing.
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

## Match the verb to the evidence

| Material available | Defensible wording | What remains open |
|---|---|---|
| A source branch | “The function returns an error for an out-of-range argument.” | Actual runtime response and before-and-after state |
| A single run | “In this run, the program recorded …” | Variation across runs or conditions |
| Matching hand calculation and output | “For this input, the output matched the hand calculation.” | Independent cases or a broader correctness argument |
| A difference without an isolated cause | “One possible explanation is …” | A comparison isolating that factor |
| A proposed improvement | “A follow-up test could establish …” | An implemented change and a retest |
