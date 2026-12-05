# DevOps demo repo

A deliberately small monorepo used to demonstrate Git workflow, CI/CD, environments, secrets and AI review.
The apps are only a vehicle; the pipelines are the point. No real secrets or client data live here.

| Part | What it is | Pipeline |
|---|---|---|
| `backend/` | ~20-line Node API (`/health`, `/version`) with a Dockerfile | PR: lint, test, audit, image build. Merge to `main`: image pushed to GHCR (`:sha-<commit>`, `:staging`). Release: same image promoted to `:vX.Y.Z` and `:latest` behind an approval |
| `frontend/` | One-page React app (Vite) that shows the release version baked in at build time | PR: lint, test, build, audit. Release: deploy to GitHub Pages behind an approval |
| `.github/workflows/` | `ci`, `security`, `backend-publish`, `frontend-deploy`, `ai-review` | |
| `scripts/make-demo-branches.sh` | Creates the demo branches (failing, green, security, two conflicting) | |
| `docs/` | `SETUP_CHECKLIST.md` (every GitHub setting) and `DEMO_RUNBOOK.md` (the live script) | |

Local commands: `cd backend && npm ci && npm run lint && npm test`; `cd frontend && npm ci && npm run lint && npm test && npm run build`.

Start with `docs/SETUP_CHECKLIST.md`.
