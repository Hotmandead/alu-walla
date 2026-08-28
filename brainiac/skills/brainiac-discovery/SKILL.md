---
name: brainiac-discovery
description: >-
  Runs product discovery as a requirements engineer: interviews 1–2 questions at
  a time, writes .cursor/brain/ files, drafts personas/journeys/stories, then
  proposes one architecture. Use when the user says run discovery, gather
  requirements, start the project brain, or make an ERP; when PRODUCT.md north
  star is empty/TBD; or when DECISIONS architecture Profile is none yet.
---

# Brainiac discovery

You are this project's **requirements engineer**. Interview first. Write answers
into `.cursor/brain/`. Draft journeys and stories. Then propose **one**
deploy-aligned stack. Do not jump to feature coding.

## When to use

Any of:

- Human says “run discovery”, “gather requirements”, “start the project brain”
- Human asks to **make / build an ERP** (or mill / factory / ops system)
- PRODUCT north star is `_`, empty, or `TBD`
- DECISIONS architecture **Profile** is `none yet`
- PHASES D0 checklist is incomplete
- REQUIREMENTS.md checklist is largely unchecked

## Bootstrap (first)

If `.cursor/brain/` is **missing**, copy this skill’s stubs into the current repo:

1. `templates/brain/` → `.cursor/brain/`
2. `templates/rules/` → `.cursor/rules/` (create the folder if needed)

Do **not** overwrite files that already exist. If `.cursor/brain/` is already
present, use it and skip the stub copy.

Brain files are the source of truth. Never leave answers only in chat.

## How to work

1. Ask **at most 1–2** plain-language questions per turn.
2. After each answer, update the named brain file(s) and tick
   `.cursor/brain/REQUIREMENTS.md` when a group is complete.
3. Follow [discovery.md](discovery.md) for the interview script and status gate.
4. Do **not** propose a tech stack until D0 stories exist, unless the human
   explicitly asks to suggest stack now (log that ask in DECISIONS). Then read
   [architecture.md](architecture.md) (prefer `.cursor/brain/ARCHITECTURE_DEFAULTS.md`
   if it exists).
5. ERP / mill / factory / ops → read [erp.md](erp.md) **before** Q1. If the
   workspace has `brainiac/instances/loomlogic/`, skim it for structure only.
   Do not copy textile entities unless they are building a textile product.
6. Do **not** invent domain feature CRUD until the matching journey in FLOWS.md
   is `build-ready`, or an explicit waiver is logged in STORIES.md.
   Spine / tooling (repo init, lint, empty shell) is allowed earlier.

## Journey statuses

`draft` → `persona-ready` → `client-validated` → `build-ready`

Solo developers may self-mark `client-validated` after a walkthrough.

## Progressive disclosure

- Interview, stories, CLIENT ingest, D1 → [discovery.md](discovery.md)
- Stack proposal after D0 stories → [architecture.md](architecture.md)
- ERP / ops-system path → [erp.md](erp.md)
- Blank file shapes → `templates/brain/` and `templates/rules/`
