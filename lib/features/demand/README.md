# Demand (J2)

Provider pending demand list.

## Public API

```dart
import 'package:alu_walla/features/demand/demand_list_screen.dart';
import 'package:alu_walla/main.dart' show isar;

Navigator.of(context).push(
  MaterialPageRoute<void>(
    builder: (_) => DemandListScreen(isar: isar),
  ),
);
```

Shows **pending** orders only (incl. future needed-by / first recurring instances), with **pseudonym** stall ID, kg, quality, deliver-to pin snapshot. No reject UI (must fulfill — J4 dispatch later).
