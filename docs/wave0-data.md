# Wave 0 remote schema stubs

SQL under `supabase/migrations/` documents the intended Postgres SoR tables.

- App config still uses `YOUR_SUPABASE_URL` / `YOUR_SUPABASE_ANON_KEY` placeholders.
- Apply migrations in a real Supabase project before enabling `SyncEngine` push/pull.
- Conflict policy (client + later RLS): **provider wins inventory**; **stall wins own orders + delivery pin**.

See `.cursor/brain/DECISIONS.md` and `lib/core/sync/sync_conflict_policy.dart`.
