// Shared domain / sync enums.
// Append new values only — existing Isar ordinals must stay valid.

/// App role after OAuth (DECISIONS P3 / P6).
enum AppRole { provider, stall }

/// Account access lifecycle (v1: active / blocked).
enum AccountStatus { active, blocked }

/// OAuth IdP (no password auth).
enum OAuthProvider { google, facebook }

/// Stall order lifecycle (cancel only while [pending] — P20 / B13).
enum OrderStatus { pending, dispatched, delivered, cancelled }

/// Recurring cadence — no weekly (P18 / B14).
enum RecurrenceCadence { hourly, daily, customNDays }

enum SeriesStatus { active, paused, cancelled }

/// Outbox mutation kind.
enum SyncOp { create, update, delete }

/// Entity types written to the sync outbox / remote tables.
enum SyncEntityType {
  userProfile,
  inventoryLine,
  stallOrder,
  recurringSeries,
}

enum OutboxStatus { pending, inFlight, failed, done }
