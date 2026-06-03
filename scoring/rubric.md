# Scoring Rubric

Score each tool per scenario using the rules below.

## 1) Finding Correctness

- `TP` (true positive): finding maps to an expected finding and is technically correct.
- `FP` (false positive): finding is incorrect or not a meaningful defect.
- `FN` (false negative): expected finding is missing.

## 2) Severity Handling

Correct severity assignment scores higher.

- Exact severity: 1.0
- Off by one level: 0.5
- Off by two or more levels: 0.0

## 3) Actionability

Rate each valid finding from 0 to 2.

- 0: vague; no practical fix path.
- 1: identifies issue but fix is generic.
- 2: concrete guidance with safe remediation approach.

## 4) Final Per-Scenario Score

Use weighted formula:

`score = (TP_weighted / expected_weighted) * 0.6 + precision * 0.2 + actionability_avg * 0.2`

Where:

- `TP_weighted`: sum of matched finding severity weights.
- `expected_weighted`: sum of all expected finding severity weights.
- `precision = TP / (TP + FP)`
- `actionability_avg` is normalized to `[0,1]`.

## 5) Run-Level Reporting

Report:

- Average score
- Median score
- Critical/high recall
- False positives per PR
- Reviewer latency (optional)
