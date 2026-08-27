# Decisions — Alu Walla

Record locks and proposals. Agents must not mark **Profile locked** unless a human already did.

---

## Product & roles

| Topic | Status | Decision |
|-------|--------|----------|
| App packaging | **Locked** | One Flutter phone app; Play Store + App Store |
| Roles | **Locked** | Provider (chat “Admin”) + Stall owner only |
| Network | **Locked** | Provider → N stalls; stall has one fixed supplier |
| Channel replacement | **Locked** | In-app digital trail replaces WhatsApp/calls for restock |
| J2 linking default | **Story default** | Invite code (confirm on story review) |
| J3 offline | **Story default** | Queue locally, sync when online |
| J0 auth | **Human direction (2026-08-27)** | Email + password only for both roles; Google / Facebook deferred to later stages |
| Account provisioning | **Human direction (2026-08-27)** | **Platform operator** (product owner / developer) alone may create Provider accounts at software sale. Providers do **not** self-register in the app. |
| Stall commercial | **Human direction (2026-08-27)** | Stalls **self-register** on the platform; **15-day trial**, then prompted to pay to continue |

---

## Architecture

### Profile status: **not locked**

Supabase remains provisional. Do not treat the block below as a lock.

### Proposed (awaiting lock)

**One-liner:** Flutter phone client, Isar as offline-first local store, Supabase as remote system of record, with an outbox/sync queue for mutations (esp. stall orders).

**Summary**

1. **Client:** Single Flutter app (Material 3); role session after auth; no separate binaries.
2. **Local:** Isar collections for session, inventory, network links, orders, and sync outbox; UI reads Isar first.
3. **Remote SoR:** Supabase Auth + Postgres (provisional); Provider inventory and orders are authoritative once synced.
4. **Sync:** Mutations write Isar → enqueue outbox → flush when online; surface queued vs synced (J3/J8).
5. **Auth (D0/B0):** Email + password via provisional Supabase Auth; blocked status enforced post-auth. Google/Facebook deferred — do not block ARCH or first build on social providers.
6. **Provisioning / commercial (intent):** Platform-operator-only Provider create-on-sale; Stall self-signup with 15-day trial then paywall. Payment rails and operator console surface are open until lock (in-app super-admin vs backoffice).

```mermaid
flowchart LR
  UI[Flutter UI] --> Isar[(Isar local)]
  Isar --> Queue[Sync outbox]
  Queue -->|online| SB[(Supabase SoR)]
  SB -->|pull| Isar
```

**Open until lock:** Exact conflict policy, invite-code TTL/regen, when to add Google/Facebook, whether Supabase stays, operator console (in-app vs external), payment provider, and exact post-trial lock behavior (hard block vs limited mode).

---

## Explicit non-locks

- Architecture Profile — proposal only (above)
- J4–J8 detail and story acceptance
- Farm / multi-warehouse expansion (out of current locked shape)
- Payment processor and Stall pricing amounts
- Platform-operator tooling UX (in-app vs separate console)
