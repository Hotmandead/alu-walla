# Requirements checklist

**Index only** — do not duplicate long prose here. Tick boxes as [DISCOVERY.md](./DISCOVERY.md) fills the linked files.  
Agent acts as **requirements engineer**: complete groups top-to-bottom; propose stack only after Functional (D0) is checked (unless human asks early).

## Problem & scope

- [ ] North star + audience — [PRODUCT.md](./PRODUCT.md)
- [ ] Success metric (first useful version) — PRODUCT
- [ ] Pains + current workaround — PRODUCT
- [ ] Out of scope (v1) — PRODUCT
- [ ] Assumptions / risks noted — PRODUCT

## Users

- [ ] User model (solo / team / multi-tenant) — PRODUCT / [DECISIONS.md](./DECISIONS.md)
- [ ] Personas with role cards — [PERSONAS.md](./PERSONAS.md)

## Functional (D0)

- [ ] Journey list + D0 details — [FLOWS.md](./FLOWS.md)
- [ ] Acceptance stories for D0 journeys — [STORIES.md](./STORIES.md)
- [ ] Provisional modules — [MODULES.md](./MODULES.md)

## Platforms & deploy

- [ ] Devices day one — PRODUCT
- [ ] Deploy / distribution target — PRODUCT + DECISIONS §Deploy
- [ ] GitHub release lanes (`dev` → `qa` → `main` + SemVer on `main`) — DECISIONS G7 / [PHASES.md](./PHASES.md) Releases

## Non-functionals

- [ ] NFR table filled (scale, security, backup, a11y, compliance, builder constraints) — PRODUCT / DECISIONS §NFR

## Stack locked

- [ ] Architecture profile + concrete starter locked **after** D0 stories — DECISIONS §Architecture
- [ ] RULES / stack-contracts step done

## Evidence (optional)

- [ ] CLIENT inbox process understood — [CLIENT.md](./CLIENT.md)
- [ ] Open conflicts resolved or parked

## Still missing

_List gaps that block `build-ready` or stack lock:_

- _
