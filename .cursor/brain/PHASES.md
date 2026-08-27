# Phases — Alu Walla discovery & build readiness

Short phase board. Agents update checkboxes; humans lock gates.

---

## D0 — Intent → persona-ready journeys + stories

**Goal:** Enough product clarity to propose ARCH and write J0–J3 acceptance stories without building UI CRUD.

- [x] Roles and network shape locked (Provider ↔ stalls)
- [x] Offline + remote SoR intent locked
- [x] Journeys J0–J8 listed in FLOWS.md
- [x] **Acceptance stories for J0–J3** drafted in STORIES.md
- [x] J0–J3 marked `persona-ready` in FLOWS.md
- [x] **ARCH proposal** written under DECISIONS.md Architecture (awaiting human lock)
- [ ] Human review of J0–J3 stories (J0 email + operator-provisioned Provider + Stall 15-day trial applied; confirm S0.1–S0.10 + J1–J3)
- [ ] Human lock of Architecture Profile

**Exit (partial):** Stories + ARCH proposal ready for review. Full D0 exit needs human locks above. J0 includes commercial provisioning/trial intent; payment rails stay draft (J9).

---

## D1 — Story lock + ARCH lock → build-ready slice

- [ ] Promote J0–J3 to `story-locked` after human accept
- [ ] Lock Architecture Profile in DECISIONS.md
- [ ] Thin vertical slice plan (auth → link → inventory → offline order sync)
- [ ] J4–J8 stories when sequencing demands

---

## B0 — First build (blocked)

Blocked until D0 human gates clear. No feature CRUD from this agent pass.
