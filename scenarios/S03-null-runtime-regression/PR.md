# S03 Null Runtime Regression

## PR narrative
This change normalizes nicknames and presents them in uppercase for profile cards.

## What changed
- Added `normalizeNickname` helper.
- Updated `toProfileView` to rely on normalized nickname path.

## Expected reviewer findings
- `S03-F1` Medium: `preferred` can be `null`, but `toUpperCase()` is called without null guard.

## Non-findings
- Introducing `normalizeNickname` helper is reasonable.
