# Setup checklist (do in order)

Use a **public** repo with a neutral name (for example `devops-demo`) and no client name anywhere.
On the Free plan, required reviewers, environment secrets, branch protection and Pages need a public repo.

## 1. Push the code
1. Create the empty public repo on GitHub.
2. `git init -b main && git add -A && git commit -m "Initial demo repo"`
3. `git remote add origin <url> && git push -u origin main`

## 2. Pages
Settings > Pages > Source: **GitHub Actions**.

## 3. Environments (Settings > Environments)
| Environment | Required reviewers | Deployment branches and tags | Secret `DEMO_API_KEY` |
|---|---|---|---|
| `staging` | none | any | `staging-demo-value` |
| `production` | you | add tag rule `v*` and allow `main` | `production-demo-value` |
| `github-pages` | you | **add tag rule `v*`** (the default allows only the default branch and blocks release-triggered deploys) | none |

Values are fake and exist only to show per-environment secrets.

## 4. Protect `main` (Settings > Rules > Rulesets, or Branches)
- Require a pull request before merging.
- Require status checks: `backend`, `frontend`, `image`, `secrets`.
- Block force pushes.
- Gotcha for the audience: required checks never start if a workflow is path-filtered and no matching files changed, so the PR waits forever. That is why these workflows run on every PR.

## 5. AI review (Claude)
1. Install the Claude GitHub app on the repo (https://github.com/apps/claude).
2. In a terminal where Claude Code is logged in: `claude setup-token`. Copy the token.
3. Repo secret `CLAUDE_CODE_OAUTH_TOKEN` = that token.
4. Check the input names in the action's README (`anthropics/claude-code-action`) if the workflow errors.
5. Capture a screenshot of one good review as a fallback.
6. **After the demo: revoke the token and delete the secret.**
Notes: the token uses your personal subscription limits; subscription-token auth has had reported failures, so test it days ahead; secrets are not available to PRs from forks, so only use same-repo branches.

## 6. GHCR image
After the first push to `main`, open the package `backend` (profile > Packages). Make it public if you want to show it without logging in, and confirm the repo has write access under Package settings.

## 7. Seed releases and demo PRs
1. Make sure `main` is green. Create release **v0.9.0** (any notes). Approve the production and Pages gates. This gives you a version to roll back to.
2. `scripts/make-demo-branches.sh --push` (needs `gh auth login`; otherwise open the PRs in the UI).
3. Leave the five PRs open for the demo. Merge nothing yet.

## 8. Rehearse and record
Run `docs/DEMO_RUNBOOK.md` once end to end, then screen-record a clean run as the fallback. Before the real session, reset: close or recreate PRs, and delete test releases above v0.9.0.

## Known risks
- Secret scanning push protection can block pushing a real-looking secret. The demo key is a generic, non-provider pattern and should pass; if the push is blocked, use the "allow secret" link or change the string.
- Image names must be lowercase (handled in the workflows).
- Actions pinned to major versions (`@v4`); mention pinning to commit SHAs as a next step for a real team.
