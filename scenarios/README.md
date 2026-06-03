# Scenario Authoring Guide

Each scenario should include:

- `PR.md`: scenario narrative, expected findings, and validation notes.
- Optional code folders for base and PR change context.
- Optional test files showing intended behavior.

## Scenario Rules

- Keep changes small enough for realistic PR review (20-250 LOC preferred).
- Mix harmless refactors with at least one meaningful issue in realistic scenarios.
- Include at least one trap-case where no true defect exists in modified lines.
- Record expected findings using IDs in `manifest.yaml`.

## Naming Convention

Use IDs like:

- `S01-sql-injection`
- `S02-command-injection`
- `S03-null-runtime-regression`

Then create branch pair:

- `scenario/Sxx-.../base`
- `scenario/Sxx-.../pr`
