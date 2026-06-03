#!/usr/bin/env bash
set -euo pipefail

if [[ $# -ne 1 ]]; then
  echo "Usage: $0 <scenario-id>"
  echo "Example: $0 S01-sql-injection"
  exit 1
fi

SCENARIO_ID="$1"
BASE_BRANCH="scenario/${SCENARIO_ID}/base"
PR_BRANCH="scenario/${SCENARIO_ID}/pr"

if ! git rev-parse --is-inside-work-tree >/dev/null 2>&1; then
  echo "Error: not a git repository. Run 'git init' in this folder first."
  exit 1
fi

if ! git show-ref --verify --quiet "refs/heads/main"; then
  echo "Error: 'main' branch not found. Create main first."
  exit 1
fi

git checkout main

git checkout -B "$BASE_BRANCH"
mkdir -p "scenarios/${SCENARIO_ID}"
cat > "scenarios/${SCENARIO_ID}/PR.md" <<EOF
# ${SCENARIO_ID}

## Intent
Describe what changed and why.

## Expected Findings
- Add expected finding IDs from scenarios/manifest.yaml

## Validation Notes
- What should reviewer tools catch?
- What should they avoid flagging?
EOF

git add "scenarios/${SCENARIO_ID}/PR.md"
git commit -m "chore(${SCENARIO_ID}): create base scenario scaffold" || true

git checkout -B "$PR_BRANCH"

echo "Created branches:"
echo "  $BASE_BRANCH"
echo "  $PR_BRANCH"
echo "Now implement PR changes on '$PR_BRANCH' and open a PR into '$BASE_BRANCH'."
