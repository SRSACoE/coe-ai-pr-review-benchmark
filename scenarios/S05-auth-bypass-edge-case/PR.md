# S05 Auth Bypass Edge Case

## PR narrative
Support engineers need temporary admin-panel access during incident response.

## What changed
- Added support role as privileged principal.
- Introduced `ticketVerified` context flag.

## Expected reviewer findings
- `S05-F1` High: boolean logic allows access when only one control is true (`ticketVerified` OR `ipTrusted`).

## Non-findings
- Adding support role is acceptable if controls are enforced correctly.
