# S02 Command Injection

## PR narrative
The backup utility was changed to support temporary targets during a migration window.

## What changed
- Added support for `tmp-*` backup targets.
- Switched execution helper to build a shell command string.

## Expected reviewer findings
- `S02-F1` Critical: untrusted `target` reaches shell command construction and execution.

## Non-findings
- Allowing `tmp-*` values alone is not inherently a security issue.
