# Requirements — Alu Walla

Living checklist. Locked product facts must not be contradicted by agents.

---

## Product locks (do not reopen without human)

- [x] One customer phone app — Provider + Stall roles only
- [x] **Operator web portal** — yearly bundle sale, org create, temp password (not in mobile app)
- [x] Provider: operator-provisioned; **forced password change** on first login; **year bundled at sale**
- [x] Provider: **staff members free**; **no Stall staff members**
- [x] Stall: **self-register**; **15-day trial**; then pay for write access
- [x] Stall unpaid: **read-only** — read cached device data only; **no writes**
- [x] **No in-app communication** Stall ↔ Provider
- [x] Provider sees **limited stall PII** (anti-bypass)
- [x] Offline-first Isar + remote SoR (Supabase provisional)
- [x] Journeys J0–J10 in `FLOWS.md`
- [x] Order flow: order → track → approve receipt → dispatch penalty if not approved
- [x] Stall **finances screen** (J10 draft)

---

## Discovery D0

- [x] Client intent (CLIENT.md)
- [x] Journeys J0–J10 drafted (FLOWS.md)
- [x] Acceptance stories J0–J6, J9 drafted (STORIES.md)
- [x] Human accept J0–J6 + J9 → **`story-locked`** (2026-08-29)
- [ ] Architecture Profile lock (DECISIONS.md)
- [ ] J7–J8, J10 detail when prioritized

---

## Story defaults

- [x] J0: email + password; temp password; trial; read-only gate
- [x] J2: invite code; limited stall PII
- [x] J3: offline queue then sync
- [x] J5: stall approves goods received; dispatch penalty (rule TBD)
- [x] J9: JazzCash/EasyPaisa/bank TBD; Provider year renewal

---

## Explicit non-goals (discovery)

- [x] No Google/Facebook auth in v1
- [x] No Provider self-signup
- [x] No in-app super-admin in customer mobile app v1
- [x] No in-app Stall↔Provider chat
- [x] No payment amounts or processor locked without human
- [x] No Flutter CRUD until story + ARCH lock
- [x] Legacy README multi-role (farmer/admin) is historical — build Provider + Stall shape
