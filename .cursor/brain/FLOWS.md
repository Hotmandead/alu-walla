# Flows — Alu Walla

Canonical journeys for the phone app. Status ladder: `draft` → `persona-ready` → `story-locked` → `build-ready`.

**Locked product shape:** one app, two roles — **Provider** (chat: “Admin”) and **Stall owner**. Provider → N stalls; each stall has one fixed supplier. Offline-first Isar; remote SoR required (Supabase provisional). Digital trail replaces WhatsApp/calls.

**Commercial (human direction):** Platform operator provisions Provider accounts on software sale. Stalls self-register, get a **15-day trial**, then are asked to pay.

---

## Status board

| ID | Journey | Primary persona | Status |
|----|---------|-----------------|--------|
| J0 | Auth, provisioning & stall trial gate | Platform operator, Provider, Stall | `persona-ready` |
| J1 | Provider inventory (kg on hand) | Provider | `persona-ready` |
| J2 | Network — add / link stall | Provider, Stall | `persona-ready` |
| J3 | Stall order (kg from supplier) | Stall | `persona-ready` |
| J4 | Provider fulfill / ship order | Provider | `draft` |
| J5 | Stall receive / confirm delivery | Stall | `draft` |
| J6 | Notifications & order trail | Both | `draft` |
| J7 | Account block / archive (governance) | Provider | `draft` |
| J8 | Sync health & conflict visibility | Both | `draft` |
| J9 | Stall paywall / subscription (detail) | Stall, Platform operator | `draft` |

---

## J0 — Auth, provisioning & stall trial gate

**Goal:** Correct people get accounts the right way; email + password sign-in lands on Provider or Stall home; trial/paywall gates Stall access after 15 days.

**Happy path (sketch):**
1. **Provider:** Platform operator creates Provider account at software sale → Provider signs in with email + password → Provider home. No Provider self-signup in the app.
2. **Stall:** Stall self-registers with email + password → **15-day trial** starts → Stall home. After trial, Stall is asked to pay before continuing full use.

**Failure notes:** Wrong credentials; empty/malformed email; blocked account; Provider attempting self-signup; Stall trial expired without payment.

**Deferred:** Google / Facebook login; full payment-provider UX depth (see J9 draft).

**Status:** `persona-ready` — acceptance stories in `STORIES.md` (human review in progress).

---

## J1 — Provider inventory

**Goal:** Provider records and sees potato (produce) kg available to supply stalls.

**Happy path (sketch):** Provider home → inventory → set / adjust kg → persisted locally and synced to SoR when online.

**Failure notes:** Invalid / non-positive kg; sync deferred when offline (local write still succeeds).

**Status:** `persona-ready` — acceptance stories in `STORIES.md`.

---

## J2 — Network — add / link stall

**Goal:** Link a stall to its fixed Provider via **invite code** (default locked for stories).

**Happy path (sketch):** Provider generates / shares invite code → stall enters code and joins **or** Provider enters stall’s code to add them → stall’s supplier is set to that Provider.

**Failure notes:** Invalid / expired code; stall already linked to another supplier; role mismatch.

**Status:** `persona-ready` — acceptance stories in `STORIES.md`.

---

## J3 — Stall order (kg)

**Goal:** Stall requests kg from its fixed supplier; works offline via queue then sync.

**Happy path (sketch):** Stall (linked) → order → enter kg → confirm → order appears in trail; if offline, queued locally and synced when online.

**Failure notes:** No linked supplier; invalid kg; queue visible until sync succeeds.

**Status:** `persona-ready` — acceptance stories in `STORIES.md`.

---

## J4–J9 — Later (draft)

Fulfillment, receive, notifications/trail depth, governance, sync-health UX, and Stall paywall/subscription depth (J9) stay draft until J0–J3 stories are reviewed and ARCH is locked. Do not expand into build without human go-ahead.
