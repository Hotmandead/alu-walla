import 'package:isar/isar.dart';

import '../models/action_log.dart';
import '../models/inventory_line.dart';
import '../models/recurring_series.dart';
import '../models/stall_order.dart';
import '../models/sync_outbox_entry.dart';
import '../models/user_profile.dart';

/// Opens local Isar with Wave 0 schemas.
Future<Isar> openAppIsar(String directory) {
  return Isar.open(
    [
      UserProfileSchema,
      InventoryLineSchema,
      StallOrderSchema,
      RecurringSeriesSchema,
      SyncOutboxEntrySchema,
      ActionLogSchema,
    ],
    directory: directory,
    name: 'alu_walla',
  );
}
