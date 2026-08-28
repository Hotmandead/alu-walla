# sync

Offline write queue → Supabase on reconnect.

- `app_isar.dart` — open Wave 0 schemas
- `outbox_repository.dart` — enqueue / pending / mark status
- `sync_engine.dart` — `flushOutbox()` / `pullRemote()` (stub while Supabase placeholders)
- `sync_conflict_policy.dart` — provider wins inventory; stall wins own orders + pin

Feature agents: call `syncEngine.flushOutbox()` after reconnect (see `main.dart`).
