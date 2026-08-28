import 'package:flutter/material.dart';

import 'package:alu_walla/core/constants/quality_presets.dart';
import 'package:alu_walla/core/models/stall_order.dart';

/// One pending demand row: pseudonym (not real name), kg, quality, needed-by, pin.
class DemandOrderTile extends StatelessWidget {
  const DemandOrderTile({
    super.key,
    required this.order,
    this.onTap,
  });

  final StallOrder order;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    final quality =
        QualityPresets.byKey(order.qualityPresetKey)?.label ??
        order.qualityPresetKey;
    final pinLabel = order.pinAddressLabel?.trim();
    final pinText = pinLabel != null && pinLabel.isNotEmpty
        ? pinLabel
        : '${order.pinLat.toStringAsFixed(4)}, ${order.pinLng.toStringAsFixed(4)}';

    return ListTile(
      contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
      leading: CircleAvatar(
        child: Text(
          order.stallPseudonym.length > 2
              ? order.stallPseudonym.substring(0, 2)
              : order.stallPseudonym,
          style: const TextStyle(fontSize: 12),
        ),
      ),
      title: Text('Stall #${order.stallPseudonym}'),
      subtitle: Text(
        '${_formatKg(order.kg)} kg · $quality\n'
        'Needed ${_formatLocal(order.neededBy)}\n'
        '$pinText',
      ),
      isThreeLine: true,
      trailing: const Icon(Icons.chevron_right),
      onTap: onTap,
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
