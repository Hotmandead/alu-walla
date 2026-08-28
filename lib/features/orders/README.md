# orders

J3 — Stall order kg + quality preset + needed-by + pin snapshot / recurring.

## Public API

| Export | Role |
|--------|------|
| [`StallOrdersScreen`](stall_orders_screen.dart) | Stall entry — history + recurring tabs |
| [`CreateOrderScreen`](create_order_screen.dart) | One-shot order form |
| [`CreateRecurringScreen`](create_recurring_screen.dart) | Hourly / daily / every N days |
| [`showDeliveryPinSheet`](widgets/delivery_pin_sheet.dart) | Minimal lat/lng pin set/update |

```dart
import 'package:alu_walla/features/orders/stall_orders_screen.dart';
import 'package:alu_walla/main.dart' show isar;

Navigator.push(
  context,
  MaterialPageRoute(
    builder: (_) => StallOrdersScreen(
      isar: isar,
      stallRemoteId: stallProfile.remoteId,
    ),
  ),
);
```

## Data

- `OrderRepository` — create / list / cancel pending
- `RecurringSeriesRepository` — create / pause / cancel series
- `UserProfileRepository` — read + set delivery pin (gate before order)
- `QualityPresets` — fixed platform quality picker

No fake data; empty lists show empty states. Map pin picker deferred to J4.
