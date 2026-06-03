# S04 Cache Race Condition

## PR narrative
This PR improves cache key consistency by normalizing keys and parallelizes batch writes to reduce ingestion latency.

## What changed
- Added key normalization helper.
- Updated read/write paths to normalize keys.
- Parallelized `BulkPut` using goroutines.

## Expected reviewer findings
- `S04-F1` High: concurrent writes to `map` occur without synchronization in `BulkPut`.

## Non-findings
- Key normalization itself is a safe refactor.
