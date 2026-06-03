#!/usr/bin/env bash
set -euo pipefail

if [[ $# -ne 1 ]]; then
	echo "Usage: $0 <scenario-id>"
	echo "Example: $0 S01-sql-injection"
	exit 1
fi

SCENARIO_ID="$1"
SCENARIO_DIR="scenarios/${SCENARIO_ID}"
BASE_SRC_DIR="${SCENARIO_DIR}/base"
PR_SRC_DIR="${SCENARIO_DIR}/pr"
TARGET_DIR="cases/${SCENARIO_ID}"

BASE_BRANCH="scenario/${SCENARIO_ID}/base"
PR_BRANCH="scenario/${SCENARIO_ID}/pr"

if ! git rev-parse --is-inside-work-tree >/dev/null 2>&1; then
	echo "Error: run this script from inside the benchmark git repository."
	exit 1
fi

if ! git show-ref --verify --quiet refs/heads/main; then
	echo "Error: missing main branch."
	exit 1
fi

if [[ ! -d "$BASE_SRC_DIR" || ! -d "$PR_SRC_DIR" ]]; then
	echo "Error: scenario folders are missing for ${SCENARIO_ID}."
	exit 1
fi

git checkout main
git checkout -B "$BASE_BRANCH"

rm -rf "$TARGET_DIR"
mkdir -p "$TARGET_DIR"
cp -R "$BASE_SRC_DIR"/. "$TARGET_DIR"/

git add "$TARGET_DIR"
git commit -m "feat(${SCENARIO_ID}): add base implementation" >/dev/null

git checkout -B "$PR_BRANCH"
rm -rf "$TARGET_DIR"
mkdir -p "$TARGET_DIR"
cp -R "$PR_SRC_DIR"/. "$TARGET_DIR"/

git add "$TARGET_DIR"
git commit -m "feat(${SCENARIO_ID}): implement PR changes" >/dev/null

echo "Scenario materialized successfully"
echo "  Base branch: $BASE_BRANCH"
echo "  PR branch:   $PR_BRANCH"
echo
echo "Open PR: $PR_BRANCH -> $BASE_BRANCH"
