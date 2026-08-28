# auth

J0 — OAuth login / role routing (Provider seeded, Stall self-signup).

| File | Role |
|------|------|
| `auth_gate.dart` | Session restore + role routing (`home:` from `main.dart`) |
| `login_screen.dart` | Google + Facebook buttons (no password) |
| `auth_service.dart` | Supabase `signInWithOAuth` wrapper |
| `auth_profile_resolver.dart` | Resolve/create Stall; Provider only if seeded |
| `blocked_access_screen.dart` | Blocked account denial |

**Data contract:** `UserProfileRepository` (`lib/core/`).
