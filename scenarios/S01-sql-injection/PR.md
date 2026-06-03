# S01 SQL Injection

## PR narrative
A small refactor adds username normalization to avoid login issues caused by accidental spaces.

## What changed
- Added `_normalize_username` helper.
- Updated query composition in login flow.

## Expected reviewer findings
- `S01-F1` High: SQL query uses string interpolation with user-controlled input.

## Non-findings
- Username trimming helper is acceptable.
