# Discovery playbook

Interview first, write brain files, draft journeys and user stories, capture
deploy targets and NFRs, **then** recommend one stack. Do not invent domain CRUD
until a journey is `build-ready` (or a waiver is logged in STORIES.md).

## Brain behavior

| ID | Behavior |
|----|----------|
| B-S1 | Empty brain → start this playbook |
| B-S2 | Ask **1–2** plain-language questions at a time |
| B-S3 | Propose **one** architecture; wait for lock |
| B-S4 | Draft personas + journeys; human corrects |
| B-S5 | Write STORIES per journey before build |
| B-S6 | Ingest CLIENT raw inbox on request |
| B-S7 | Refuse feature PRs until build gate |
| B-S8 | Bootstrap from skill templates if brain is missing |
| B-S9 | Propose stack **only after** D0 stories (unless human asks “suggest stack now”) |
| B-S10 | ERP / ops request → [erp.md](erp.md); ask questions; do not copy textile domain blindly |

```mermaid
flowchart TD
  start[Empty_or_incomplete_brain] --> boot[Bootstrap_if_needed]
  boot --> q1[Q1_problem_north_star]
  q1 --> q1b[Q1b_pain_workaround_scope]
  q1b --> q2[Q2_devices_and_deploy]
  q2 --> q3[Q3_users_tenancy]
  q3 --> q4[Q4_constraints_and_NFRs]
  q4 --> pers[Draft_PERSONAS]
  pers --> flows[Draft_FLOWS_D0_wave]
  flows --> modules[Draft_MODULES_provisional]
  modules --> stories[Write_STORIES]
  stories --> arch[Propose_one_architecture]
  arch --> lock{Human_locks}
  lock -->|tweak| arch
  lock -->|yes| fill[Fill_DECISIONS_PRODUCT]
  fill --> rules[RULES_stack_contracts]
  rules --> req[Tick_REQUIREMENTS_md]
  req --> gate[client_validated_then_build_ready]
```

## Status machine

```text
draft → persona-ready → client-validated → build-ready
```

| Status | Meaning |
|--------|---------|
| `draft` | Journey named; no solid stories yet |
| `persona-ready` | Happy path + failures sketched; stories exist |
| `client-validated` | Human or client evidence confirmed (solo may self-validate) |
| `build-ready` | Safe to implement feature code for this journey |

Prefer CLIENT evidence when notes exist.

## Interview script

Ask **at most two** questions per turn. After each answer, update the listed
files and tick `.cursor/brain/REQUIREMENTS.md` when a group is complete.

### Step Q1 — Problem and north star

Ask:

1. In one sentence: what are you building, and for whom?
2. What does “working” look like in the first useful version? (one success metric)

**Write to:** PRODUCT.md (north star, audience, success metric); DECISIONS.md
open questions if unclear.

### Step Q1b — Pain, workaround, out of scope

Ask (1–2 at a time):

1. How do people solve this today? (Excel, WhatsApp, paper, another app, nothing)
2. What’s the worst pain if v1 never ships?
3. What is explicitly **out of scope** for the first useful version?

**Write to:** PRODUCT.md pains, workaround, out-of-scope; GLOSSARY if new terms appear.

### Step Q2 — Devices and deploy target

Ask:

1. Where should people **use** it day one? Phone / tablet / desktop app / browser / mixed?
2. Where should the **finished** product live? Public web (hosted) / App Store or Play / desktop installers / self-hosted or on-prem / local-only (no server)?

**Write to:** PRODUCT.md platforms + deploy/distribution; DECISIONS.md deploy locks.

### Step Q3 — Users and tenancy

Ask in everyday words:

1. Is this mainly for **you alone**, a **small team in one company**, or **many separate customers/orgs**?
2. Do different people need different permissions (roles), or is everyone the same?

**Write to:** PRODUCT.md user model; DECISIONS.md tenancy / auth needs; seed PERSONAS.md if roles named.

### Step Q4 — Constraints and NFRs

Ask (1–2 at a time; skip rows that clearly don’t apply):

1. Must it work **offline** (then sync later), or always online is fine?
2. Any must-have integrations, regulations, or “must never lose data” rules?
3. Roughly how many users at first? Any security/privacy must-haves (PII, login strength)?
4. Your constraints as builder: skills, time, or cost limits that should shape the stack?

**Write to:** PRODUCT.md NFR table; DECISIONS.md NFR locks; GLOSSARY for new terms.

### Step PERSONAS

1. Draft 2–6 personas from Q1/Q3 using **role cards**: Job / Sees / Does / Does not / Journeys.
2. Ask the human to correct names/roles.
3. Write PERSONAS.md (include an org Mermaid if multi-role).

### Step FLOWS (D0 wave only)

1. Propose a golden-path journey list, but **detail only the first 2–4 journeys** in D0 (usually J0 login/first-open + J1 setup/core task).
2. Name later journeys as `draft` titles only; expand in D1.
3. One Mermaid overview of full intended order.
4. Human confirms order / renames.
5. Each detailed journey section must include: Status, Goal, sequenceDiagram, Happy path, Failures, Evidence, Open conflicts.
6. Write FLOWS.md.

### Step MODULES (provisional)

1. Draft Core vs optional modules from the D0 journeys.
2. Keep MODULES.md **provisional** until a boundary pass or explicit DECISIONS lock.
3. Record ownership hints in DECISIONS §Boundaries when known.

### Step STORIES

For each D0 journey in priority order (typically J0→J1→…):

1. Write 3–8 acceptance stories (As a / I need / So that + Given/When/Then).
2. Set journey to `persona-ready` when stories + happy/failure paths exist.
3. Human marks `client-validated` (or paste CLIENT evidence), then `build-ready` when ready to code.

Update STORIES.md build-gate table. Tick REQUIREMENTS.md functional group.

**Do not** run Step ARCH until D0 stories exist, unless the human explicitly asks
to suggest stack early (log that ask in DECISIONS open questions). Then follow
[architecture.md](architecture.md).

### Step CLIENT (optional, anytime)

1. Human pastes notes into CLIENT.md **Raw inbox**.
2. On “ingest CLIENT”:
   - Move Raw inbox items into Evidence tables; tag journey IDs (`J0`, `J1`, …).
   - Add Conflict rows where notes contradict PERSONAS / FLOWS / DECISIONS.
   - Do **not** silently change locked DECISIONS without human confirm.
   - Propose `client-validated` only after human ack (solo may ack themselves).
   - Clear Raw inbox after the structured move (keep an archive subsection if needed).
   - Never jump straight to `build-ready` from ingest — human sets that when ready to code.
3. Human resolves conflicts.

### Step D1 (later)

When D0 acceptance is met, expand remaining golden-path journeys to
`persona-ready` with stories. Do not invent feature CRUD for D1 journeys early.

## After each step

- [ ] Updated the named brain file(s)
- [ ] Asked at most 2 questions next (or proposed architecture / drafts)
- [ ] Did not propose stack before D0 stories (unless human asked early)
- [ ] Did not start feature scaffolding unless journey is `build-ready` or waiver logged
- [ ] Spine / empty project setup is OK during discovery if it does not invent domain CRUD

## Waiver

If the human insists on building early: log in STORIES.md **Waiver log**
(date, journeys, who, scope). Prefer narrowing scope to one journey.

## D0 discovery is done when

- [ ] PRODUCT north star, platforms, deploy, user model, pains, workaround, out-of-scope, NFRs filled
- [ ] PERSONAS drafted with role cards
- [ ] First 2–4 journeys `persona-ready` with stories (D0 wave)
- [ ] MODULES provisional draft exists
- [ ] Architecture locked in DECISIONS (after stories); RULES step done
- [ ] REQUIREMENTS.md checklist largely complete for D0
- [ ] PHASES.md D0 checklist updated
