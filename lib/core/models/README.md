# models

Isar `@collection` entities (Wave 0). Regenerate with:

```bash
dart run build_runner build --delete-conflicting-outputs
```

| Collection | Purpose |
|------------|---------|
| `UserProfile` | Provider / stall; OAuth ids; stall pseudonym; current delivery pin |
| `InventoryLine` | Provider kg + quality preset key; hide at 0 kg |
| `StallOrder` | Order + pin snapshot + needed-by + status |
| `RecurringSeries` | Hourly / daily / custom N days |
| `SyncOutboxEntry` | Offline write queue |
| `ActionLog` | Optional local audit |

Enums live in `enums.dart`. Quality preset **keys** come from `lib/core/constants/quality_presets.dart` (not an Isar collection).
