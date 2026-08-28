# Glossary

> Add terms as they appear in discovery. Prefer client language over invented jargon.

## Process terms

| Term | Meaning | Notes |
|------|---------|-------|
| Journey status | `draft` → `persona-ready` → `client-validated` → `build-ready` | Solo may self-mark `client-validated` |
| D0 / D1 | Discovery waves | First 2–4 journeys, then the rest |
| Waiver | Human allow of feature work before `build-ready` | Log in STORIES.md |
| RE / requirements engineer | Agent role for discovery | Stories before stack (B-S9) |
| Deploy target | Where the finished app lives for users | Hosted web, stores, installers, on-prem, local-only |
| NFR | Non-functional requirement | Scale, security, backup, a11y, compliance, builder limits |
| `dev` | GitHub integration trunk | Feature PRs land here; see PHASES Releases / DECISIONS G7 |
| `qa` | Human QA lane | Promote from `dev`; tester runs provided test cases |
| `main` | Production branch | Promote from `qa` after signoff; only place for SemVer tags |
| SemVer / version tag | `vMAJOR.MINOR.PATCH` on `main` | e.g. `v0.0.1`; prefer GitHub Releases |
| Promote | PR that moves code between lanes | `dev` → `qa` → `main` only — no direct feature pushes to `qa`/`main` |
| QA test cases | Checklist human tester runs on `qa` | Drawn from STORIES acceptance for journeys in the slice |

## Domain terms

| Term | Meaning | Notes |
|------|---------|-------|
| — | — | — |
