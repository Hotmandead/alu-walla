import 'package:flutter/material.dart';

import 'package:alu_walla/core/constants/quality_presets.dart';
import 'package:alu_walla/core/models/stall_order.dart';

import 'order_status_chip.dart';

class OrderListTile extends StatelessWidget {
  const OrderListTile({
    super.key,
    required this.order,
    this.onCancel,
  });

  final StallOrder order;
  final VoidCallback? onCancel;

  @override
  Widget build(BuildContext context) {
    final quality =
        QualityPresets.byKey(order.qualityPresetKey)?.label ??
        order.qualityPresetKey;
    final needed = _formatLocal(order.neededBy);
    final pinLabel = order.pinAddressLabel?.trim();
    final subtitle = StringBuffer()
      ..write('$quality · needed $needed')
      ..write('\n')
      ..write(
        pinLabel != null && pinLabel.isNotEmpty
            ? pinLabel
            : '${order.pinLat.toStringAsFixed(4)}, ${order.pinLng.toStringAsFixed(4)}',
      );

    return ListTile(
      contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 4),
      title: Row(
        children: [
          Expanded(
            child: Text('${_formatKg(order.kg)} kg'),
          ),
          OrderStatusChip(status: order.status),
        ],
      ),
      subtitle: Padding(
        padding: const EdgeInsets.only(top: 4),
        child: Text(subtitle.toString()),
      ),
      trailing: order.canCancel && onCancel != null
          ? IconButton(
              tooltip: 'Cancel order',
              icon: const Icon(Icons.cancel_outlined),
              onPressed: onCancel,
            )
          : null,
      isThreeLine: true,
    );
  }
}

String _formatKg(double kg) {
  if (kg == kg.roundToDouble()) return kg.toInt().toString();
  return kg.toStringAsFixed(1);
}

String _formatLocal(DateTime utc) {
  final local = utc.toLocal();
  final y = local.year.toString().padLeft(4, '0');
  final m = local.month.toString().padLeft(2, '0');
  final d = local.day.toString().padLeft(2, '0');
  final h = local.hour.toString().padLeft(2, '0');
  final min = local.minute.toString().padLeft(2, '0');
  return '$y-$m-$d $h:$min';
}
