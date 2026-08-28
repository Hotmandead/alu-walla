# Flows — Alu Walla

Canonical journeys. Status ladder: `draft` → `persona-ready` → `story-locked` → `build-ready`.

**End-to-end:** Operator sells yearly bundle via **web portal** → supplier logs in (change temp password) → manages inventory + N stalls (limited info) + dispatch → stall self-registers (trial) → orders potato types → tracks → approves receipt → manages finances.

---

## Status board

| ID | Journey | Primary persona | Status |
|----|---------|-----------------|--------|
| J0 | Auth, provisioning, trial & pay gates | Operator, Provider, Stall | `persona-ready` |
| J1 | Provider inventory (types + kg) | Provider | `persona-ready` |
| J2 | Network — link stall (limited PII) | Provider, Stall | `persona-ready` |
| J3 | Stall order (potato types, offline queue) | Stall | `persona-ready` |
| J4 | Provider fulfill / dispatch | Provider | `persona-ready` |
| J5 | Stall approve goods received (+ dispatch penalty) | Stall, Provider | `persona-ready` |
| J6 | Order tracking & status trail | Both | `persona-ready` |
| J7 | Account block / archive | Provider, Operator | `draft` |
| J8 | Sync health & conflict visibility | Both | `draft` |
| J9 | Paywall — Stall trial end & Provider renewal | Stall, Operator | `persona-ready` |
| J10 | Stall finances | Stall | `draft` |

---

## J0 — Auth, provisioning, trial & pay gates

**Goal:** Operator sets up supplier on web; supplier changes temp password; stall self-registers with trial; unpaid stall read-only.

**Happy path:**
1. Operator sells **yearly bundle** → creates org in **web portal** → email + **temp password**
2. Provider first login → **forced password change** → Provider home
3. Stall self-registers → **15-day trial** → Stall home
4. After trial without payment → **read-only** (local cache read, no writes)

**Failure:** Bad credentials; blocked; Provider self-signup attempt; year lapsed (Provider); trial expired (Stall).

**Status:** `persona-ready` — `STORIES.md` J0 + operator stories.

---

## J1 — Provider inventory

**Goal:** Supplier sees **total inventory** — potato types and kg on hand — synced offline-first.

**Status:** `persona-ready`

---

## J2 — Network (invite code, anti-bypass)

**Goal:** Link stall to supplier. Provider sees **N stalls needing delivery** with **names/areas only** — no contact details for bypass.

**Status:** `persona-ready`

---

## J3 — Stall order

**Goal:** Stall sees **orderable potato types** only → tap Order → offline queue when needed.

**Status:** `persona-ready`

---

## J4 — Provider fulfill / dispatch

**Goal:** Supplier sees incoming orders, dispatch queue, marks dispatched/delivered.

**Status:** `persona-ready`

---

## J5 — Stall approve goods received

**Goal:** Stall **approves goods received** against dispatch. If not approved → **dispatch penalized** (rule TBD).

**Status:** `persona-ready`

---

## J6 — Order tracking

**Goal:** Stall (and Provider) see status: placed → dispatched → delivered → pending approval → complete.

**Status:** `persona-ready`

---

## J9 — Paywall

**Goal:** Stall pays after trial (JazzCash/EasyPaisa/bank — detail TBD). Provider renews after bundled year.

**Status:** `persona-ready`

---

## J10 — Stall finances (draft)

**Goal:** Separate screen for stall cash flow / reconciliation.

**Status:** `draft`

---

## J7–J8 — Later

Governance and sync-health UX — draft until J0–J6 locked.

---

## Cross-cutting: no in-app communication

Stall ↔ Provider: **no chat, calls, or messaging**. WhatsApp/phone stays outside. App value = inventory, orders, tracking, receipt approval.
