# Decisions — Alu Walla

Record locks and proposals. Agents must not mark **Profile locked** unless a human already did.

---

## Product & roles

| Topic | Status | Decision |
|-------|--------|----------|
| App packaging | **Locked** | One Flutter phone app; Play Store + App Store |
| Roles (in app) | **Locked** | **Provider** (supplier/dispatch) + **Stall owner** only |
| Platform operator | **Locked** | Product owner; **web portal only** — not in customer mobile app |
| Network | **Locked** | Provider → N stalls; each stall has one fixed supplier |
| Channel replacement | **Locked** | In-app digital trail for restock workflow; **no in-app Stall↔Provider chat** |
| J0 auth | **Locked (2026-08-28)** | Email + password only; Google/Facebook deferred |
| Provider provisioning | **Locked (2026-08-28)** | Operator creates org on **yearly bundle sale** via web portal; login + **temp password**; **no Provider self-register** |
| Provider first login | **Locked (2026-08-28)** | Must **change temp password** before any other action |
| Provider renewal | **Locked (2026-08-28)** | **Year bundled at sale**; renewal required after; lapsed year → lose write access to dispatch/network |
| Stall signup | **Locked (2026-08-28)** | **Self-register** on mobile app |
| Stall commercial | **Locked (2026-08-28)** | **15-day trial** (full write access), then pay to keep writing |
| Stall unpaid | **Locked (2026-08-28)** | **Read-only on device** — may read cached local data only; **no writes** (no orders, approvals, edits, sync mutations) |
| Members | **Locked (2026-08-28)** | **Provider staff helpers free** — invited by Provider owner; **no free Stall staff** |
| Anti-bypass | **Locked (2026-08-28)** | Provider sees **limited stall info** — delivery-needed fields only; **no phone/WhatsApp** exposed |
| In-app communication | **Locked (2026-08-28)** | **None** between Stall and Provider — no chat, calls, or messaging |
| J2 linking default | **Story default** | Invite code |
| J3 offline | **Story default** | Queue locally, sync when online |

---

## Architecture

### Profile status: **not locked**

Supabase remains provisional. Do not treat the block below as a lock.

### Proposed (awaiting lock)

**One-liner:** Flutter phone client, Isar offline-first local store, Supabase remote SoR, sync outbox; operator web portal for sales/provisioning.

**Summary**

1. **Customer client:** Single Flutter app — Provider + Stall homes; role session after auth.
2. **Operator client:** Separate **web portal** (not mobile super-admin) for yearly sale, org create, temp password issue.
3. **Local:** Isar — session, inventory, network links, orders, receive approvals, sync outbox.
4. **Remote SoR:** Supabase Auth + Postgres (provisional).
5. **Auth:** Email + password; Provider forced password change on first login; subscription/trial flags gate writes.
6. **Commercial gates:** Provider year expiry and Stall trial/payment enforced server-side where possible.

```mermaid
flowchart LR
  WebPortal[Operator web portal] -->|create org + temp pwd| SB[(Supabase SoR)]
  UI[Flutter customer app] --> Isar[(Isar local)]
  Isar --> Queue[Sync outbox]
  Queue -->|online| SB
  SB -->|pull| Isar
```

**Open until lock:** Conflict policy, invite-code TTL, payment provider (JazzCash/EasyPaisa), dispatch penalty rule when stall won't approve receipt, potato catalog (fixed vs supplier-defined), finances screen depth.

---

## Explicit non-locks

- Architecture Profile — proposal only (above)
- J4–J10 detail and story acceptance
- Payment amounts and processor integration
- Dispatch penalty mechanics (flag vs fee vs hold)
- Stall finances module depth (J10)
