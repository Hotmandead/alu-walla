# Requirements — Alu Walla

Living checklist. Locked product facts must not be contradicted by agents. Tick only when evidence exists in brain or CLIENT.

---

## Product locks (do not reopen without human)

- [x] One phone app (Play / App Store), not separate binaries per role
- [x] Two roles: **Provider** (chat “Admin”) and **Stall owner**
- [x] Provider → N stalls; each stall has exactly one fixed supplier
- [x] Offline-first local store (**Isar**); remote system of record required
- [x] Remote SoR provisional: **Supabase** (Profile not locked — see DECISIONS)
- [x] Digital order/inventory trail replaces WhatsApp / calls for restock
- [x] Journey map J0–J8 in `FLOWS.md` (J0–J3 prioritized for D0 stories)

---

## Discovery D0

- [x] Capture client / product intent (CLIENT.md)
- [x] Draft journeys J0–J8 (FLOWS.md)
- [x] **Write acceptance stories for J0–J3** (STORIES.md) — agent draft; human review
- [ ] Human accept J0–J3 stories (promote journeys toward `story-locked`)
- [ ] Architecture Profile lock (DECISIONS.md — proposal ready, awaiting lock)
- [ ] Stories for J4–J8 when prioritized

---

## Story defaults recorded

- [x] J2 linking = **invite code** (Provider shares; Stall joins **or** Provider adds via code)
- [x] J3 = **offline queue then sync** when online
- [x] J0 = **email + password only** (both roles); Google / Facebook deferred to later stages (human direction 2026-08-27)

---

## Explicit non-goals (this discovery track)

- [x] No Flutter feature CRUD from D0 story drafting
- [x] No inventing farm / multi-DC roles beyond locked two-role app (legacy README is historical)
- [x] No marking Architecture Profile locked without human
- [x] No Google / Facebook (social) auth in J0 / first build — deferred to later stages
