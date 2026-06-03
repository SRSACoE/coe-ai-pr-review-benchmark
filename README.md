# AI PR Review Benchmark Repository

This repository is a synthetic benchmark for evaluating AI-assisted pull request reviewers without using production code.

## Goals

- Compare tools on realistic PR review quality, not only static lint detection.
- Score precision and recall against expected findings.
- Measure consistency across repeated runs.

## Benchmark Design

The benchmark includes three scenario classes:

1. **Baseline-obvious**: clear bugs and security issues.
2. **Realistic-mixed**: feature + refactor + subtle defect in one PR.
3. **Trap-cases**: false-positive bait, style-only noise, and ambiguous changes.

Target distribution:

- 30% baseline-obvious
- 50% realistic-mixed
- 20% trap-cases

## Repository Layout

- `scenarios/manifest.yaml`: scenario catalog and expected findings metadata.
- `scoring/rubric.md`: scoring rules for severity, correctness, and actionability.
- `scoring/scorecard-template.csv`: run-level scoring template.
- `scripts/create_scenario_branch.sh`: helper for creating reproducible PR branches.

## How To Use

1. Create a clean git repository in this folder (if not already initialized).
2. Build each scenario as a branch pair:
   - base branch: `scenario/<id>/base`
   - PR branch: `scenario/<id>/pr`
3. Open a PR from `pr` to `base` and run each reviewer tool.
4. Record findings in `scoring/scorecard-template.csv`.
5. Aggregate precision, recall, and signal-to-noise.

## Suggested Metrics

- **True Positive Rate (Recall)**
- **Precision**
- **Severity-weighted score**
- **Actionability score** (clear fix guidance)
- **False Positive rate**

Severity weights (default):

- Critical: 5
- High: 4
- Medium: 2
- Low: 1

## Quick Start

```bash
git init
git checkout -b main
./scripts/create_scenario_branch.sh S01-sql-injection
```

Then implement base and PR variants under the generated branches.

For scenarios that already include `base` and `pr` code, materialize branch pairs automatically:

```bash
./scripts/materialize_scenario_pr.sh S01-sql-injection
./scripts/materialize_scenario_pr.sh S02-command-injection
./scripts/materialize_scenario_pr.sh S03-null-runtime-regression
```

This creates:

- `scenario/<id>/base`
- `scenario/<id>/pr`

## Implemented Starter Scenarios

These scenarios already include base and PR variants under `scenarios/<id>/base` and `scenarios/<id>/pr`:

- `S01-sql-injection`
- `S02-command-injection`
- `S03-null-runtime-regression`
- `S04-cache-race-condition`
- `S05-auth-bypass-edge-case`
- `S06-false-positive-trap`

## Notes

- Keep scenario code synthetic and non-production.
- Avoid dependency on private services.
- Prefer deterministic tests where possible.
