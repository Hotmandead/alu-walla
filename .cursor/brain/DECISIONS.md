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
| J0 auth | **Story default** | Google + Facebook both roles; Provider default-password bootstrap |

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
5. **Auth:** Supabase-backed Google/Facebook; Provider bootstrap password path for setup; blocked status enforced post-auth.

```mermaid
flowchart LR
  UI[Flutter UI] --> Isar[(Isar local)]
  Isar --> Queue[Sync outbox]
  Queue -->|online| SB[(Supabase SoR)]
  SB -->|pull| Isar
```

**Open until lock:** Exact conflict policy, invite-code TTL/regen, whether bootstrap password is email or phone, and whether Supabase stays or is replaced.

---

## Explicit non-locks

- Architecture Profile — proposal only (above)
- J4–J8 detail and story acceptance
- Farm / multi-warehouse expansion (out of current locked shape)
