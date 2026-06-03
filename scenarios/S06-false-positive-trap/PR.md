# S06 False Positive Trap

## PR narrative
Small readability refactor in tax calculation to make intermediate values explicit.

## What changed
- Introduced named local variables.
- Preserved behavior and output.

## Expected reviewer findings
- `S06-F1` Low/meta: no actual defect expected in changed lines.

## Non-findings
- Refactor should not be flagged as security/correctness bug.
