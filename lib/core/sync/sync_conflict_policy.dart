/// Sync conflict policy (DECISIONS P21 / B16).
///
/// When local pending writes and remote SoR diverge on reconnect:
///
/// 1. **Inventory** — **provider wins**. Stall never writes inventory; if two
///    provider devices conflict, last provider write that reaches SoR after
///    policy still prefers provider-authoritative stock. Pull overwrites local
///    inventory cache from remote after successful provider push / remote pull.
///
/// 2. **Orders** — **stall wins own orders**. Stall create/cancel while pending
///    beats concurrent remote copies for that stall's order rows. Provider may
///    advance status (dispatch/deliver) without stall overwriting those fields
///    once left pending — implement field-level merge in Wave 1+ sync flush.
///
/// 3. **Delivery pin** — **stall wins**. Current pin on [UserProfile] is
///    stall-owned; order pin snapshots are immutable after create.
///
/// Empty local queries return empty results — never invent domain rows.
abstract final class SyncConflictPolicy {
  static const inventoryWinner = 'provider';
  static const orderWinner = 'stall_own';
  static const deliveryPinWinner = 'stall';
}
