# Demo runbook (about 65 minutes of demo, inside a 2-hour session)

Open before starting: repo Code tab, Pull requests tab, Actions tab, Settings (rules, environments), Packages, a terminal at the repo, and the Pages URL.
Fallback for every step: the screen recording, or a screenshot you took during rehearsal.

## Part 1 (0:30 to 1:10)

**A. The repo and the rules (5 min).** Show the code, the Actions tab, and the `main` ruleset. Say: nobody pushes to `main`; everything arrives as a pull request that must pass checks.

**B. Git in four commands (7 min).** In the terminal: `git clone`, `git switch -c feature/hello`, edit a file, `git add -A && git commit -m "Say hello"`, `git push -u origin feature/hello`. Open the PR from the banner. Point out: history, who changed what, one place to discuss.

**C. Two people, same file (10 min).** Merge the *Heading for Team A* PR. Open *Heading for Team B*: GitHub reports a conflict. Resolve it in the web editor, push, show the checks rerun. Say: this is the parallel-development problem they described, and it is routine in Git.

**D. A failing PR (8 min).** Open *Change health response*. Show the red `backend` check, open the log to the failing test, show the blocked merge button. Fix it live: in the terminal on that branch, `git revert --no-edit HEAD && git push`. Checks go green.

**E. A passing PR (5 min).** Open *Add /ready endpoint*, show all checks green, merge it. Switch to Actions: `backend-publish` runs the `staging` job. Open Packages and show the image tagged `sha-<commit>` and `staging`.

**Break (10 min).**

## Part 2 (1:20 to 1:45)

**F. Release and approval (10 min).** Create release **v1.0.0** on `main`. Show two approval prompts: `production` (backend) and `github-pages` (frontend). Approve both. Show the image now has `v1.0.0` and `latest` (promoted, not rebuilt), then open the Pages site and hard-reload (Ctrl+F5; Pages caches for up to 10 minutes): "Release v1.0.0".

**G. Secrets (4 min).** Open the `production` job log: `DEMO_API_KEY set: yes`, the printed value shows `***`. Show Settings > Environments: different values per environment, and production's only reach a job after approval. Mention the registry login uses the built-in `GITHUB_TOKEN`, so no stored password. Slide only: Vault / OCI Vault.

**H. Rollback (4 min).** Actions > `frontend-deploy` > Run workflow > under **Use workflow from** switch to **Tags** and pick `v0.9.0` (there is no version box; a run from `main` stops with an error) > Run. Approve, then hard-reload the site (Ctrl+F5). For the backend, run `backend-publish` with version `v0.9.0`: `latest` points back. Say: rollback is choosing an older version, not rebuilding by hand.

**I. Security and AI review (7 min).** Open *Add API config*. The `secrets` check fails (gitleaks flags the key). Show the AI review comment on the PR and read two findings. Then the guardrail point: humans decide, no secrets or sensitive data in prompts, follow their data policy.

## If something breaks
- Check queue slow: switch to a PR that already ran in rehearsal.
- AI review missing: show the screenshot, move on.
- Pages or GHCR error: show the recording of that step.
- AI review: it only runs when a PR is opened or updated. If the token was added after the PRs were opened, re-run the `ai-review` job on the security PR before the session.
- After the session: revoke the Claude token and delete the `CLAUDE_CODE_OAUTH_TOKEN` secret.
