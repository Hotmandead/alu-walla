# repositories

Local Isar CRUD + sync outbox enqueue. Construct with the global `isar` from `main.dart` (or inject).

```dart
import 'package:alu_walla/core/repositories/inventory_repository.dart';
import 'package:alu_walla/core/repositories/order_repository.dart';
import 'package:alu_walla/core/repositories/user_profile_repository.dart';
import 'package:alu_walla/core/repositories/recurring_series_repository.dart';
import 'package:alu_walla/main.dart' show isar;

final users = UserProfileRepository(isar);
final inventory = InventoryRepository(isar);
final orders = OrderRepository(isar);
final series = RecurringSeriesRepository(isar);
```

Empty queries → empty lists. No demo seed data.
