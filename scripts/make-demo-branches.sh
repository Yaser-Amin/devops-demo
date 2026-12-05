#!/usr/bin/env bash
# Creates the demo branches from main, each with one commit.
# Run from the repo root, on a clean main.
# Usage: scripts/make-demo-branches.sh [--push]
#   --push  also pushes the branches and opens PRs (needs the GitHub CLI: gh auth login)
set -euo pipefail
PUSH="${1:-}"

git rev-parse --is-inside-work-tree >/dev/null
git switch main
[ -z "$(git status --porcelain)" ] || { echo "Working tree is not clean"; exit 1; }

edit() { # edit <file> <from> <to>  (portable replace, uses Node)
  node -e "const fs=require('fs');const [f,a,b]=process.argv.slice(1);const s=fs.readFileSync(f,'utf8');if(!s.includes(a)){console.error('pattern not found in '+f);process.exit(1)}fs.writeFileSync(f,s.replace(a,b))" "$1" "$2" "$3"
}

branch() { # branch <name> <commit message> <function>
  git switch -c "$1" main
  "$3"
  git add -A
  git commit -qm "$2"
  git switch -q main
  echo "created $1"
}

failing_checks() { edit backend/server.js "status: 'ok'" "status: 'up'"; }          # breaks a test
green_feature()  {
  edit backend/server.js "  return { status: 404" "  if (url === '/ready') return { status: 200, body: { ready: true } };
  return { status: 404"
  cat >> backend/server.test.js <<'T'

test('ready endpoint reports ready', () => {
  assert.deepEqual(route('/ready'), { status: 200, body: { ready: true } });
});
T
}
security_issue() {
  # The fake key is split so that this script itself does not trip the secrets scan on main.
  local key="9f8e7d6c5b4a3928""1706f5e4d3c2b1a0""x7Qz4mVn8Rt2"
  cat > backend/config.js <<C
// TODO: move this to a secret store
export const config = {
  apiKey: "${key}",
};
C
}
conflict_a() { edit frontend/src/App.jsx "<h1>DevOps Demo</h1>" "<h1>DevOps Demo: Team A</h1>"; }
conflict_b() { edit frontend/src/App.jsx "<h1>DevOps Demo</h1>" "<h1>DevOps Demo: Team B</h1>"; }

branch demo/failing-checks "Change health response (breaks the test)" failing_checks
branch demo/green-feature  "Add /ready endpoint with a test"           green_feature
branch demo/security       "Add config with a hardcoded API key"        security_issue
branch demo/conflict-a     "Rename heading for Team A"                  conflict_a
branch demo/conflict-b     "Rename heading for Team B"                  conflict_b

if [ "$PUSH" = "--push" ]; then
  for b in demo/failing-checks demo/green-feature demo/security demo/conflict-a demo/conflict-b; do
    git push -u origin "$b"
  done
  if command -v gh >/dev/null; then
    gh pr create --base main --head demo/failing-checks --title "Change health response" --body "Demo: this PR should fail CI."
    gh pr create --base main --head demo/green-feature  --title "Add /ready endpoint"     --body "Demo: this PR should pass CI."
    gh pr create --base main --head demo/security       --title "Add API config"          --body "Demo: secrets scan should fail and AI review should comment."
    gh pr create --base main --head demo/conflict-a     --title "Heading for Team A"      --body "Demo: merge this first."
    gh pr create --base main --head demo/conflict-b     --title "Heading for Team B"      --body "Demo: this conflicts with Team A's PR."
  else
    echo "gh not found: open the PRs in the GitHub UI."
  fi
fi
