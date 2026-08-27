# Flows — Alu Walla

Canonical journeys for the phone app. Status ladder: `draft` → `persona-ready` → `story-locked` → `build-ready`.

**Locked product shape:** one app, two roles — **Provider** (chat: “Admin”) and **Stall owner**. Provider → N stalls; each stall has one fixed supplier. Offline-first Isar; remote SoR required (Supabase provisional). Digital trail replaces WhatsApp/calls.

---

## Status board

| ID | Journey | Primary persona | Status |
|----|---------|-----------------|--------|
| J0 | Auth & role session | Provider, Stall | `persona-ready` |
| J1 | Provider inventory (kg on hand) | Provider | `persona-ready` |
| J2 | Network — add / link stall | Provider, Stall | `persona-ready` |
| J3 | Stall order (kg from supplier) | Stall | `persona-ready` |
| J4 | Provider fulfill / ship order | Provider | `draft` |
| J5 | Stall receive / confirm delivery | Stall | `draft` |
| J6 | Notifications & order trail | Both | `draft` |
| J7 | Account block / archive (governance) | Provider | `draft` |
| J8 | Sync health & conflict visibility | Both | `draft` |

---

## J0 — Auth & role session

**Goal:** Sign in with email + password, land on the correct home for Provider or Stall.

**Happy path (sketch):** Open app → enter email + password → session established → role home (Provider or Stall).

**Failure notes:** Wrong credentials; empty/malformed email; blocked account; wrong or revoked session.

**Deferred:** Google / Facebook (and other social) login — later stage, not part of J0 acceptance.

**Status:** `persona-ready` — acceptance stories in `STORIES.md` (human review in progress; auth simplified to email).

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

## J4–J8 — Later (draft)

Fulfillment, receive, notifications/trail depth, governance, and sync-health UX stay draft until J0–J3 stories are reviewed and ARCH is locked. Do not expand into build without human go-ahead.
