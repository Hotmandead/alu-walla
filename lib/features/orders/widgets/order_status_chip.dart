import 'package:flutter/material.dart';

import 'package:alu_walla/core/models/enums.dart';

class OrderStatusChip extends StatelessWidget {
  const OrderStatusChip({super.key, required this.status});

  final OrderStatus status;

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    final (label, bg, fg) = switch (status) {
      OrderStatus.pending => (
          'Pending',
          scheme.secondaryContainer,
          scheme.onSecondaryContainer,
        ),
      OrderStatus.dispatched => (
          'Dispatched',
          scheme.tertiaryContainer,
          scheme.onTertiaryContainer,
        ),
      OrderStatus.delivered => (
          'Delivered',
          scheme.primaryContainer,
          scheme.onPrimaryContainer,
        ),
      OrderStatus.cancelled => (
          'Cancelled',
          scheme.errorContainer,
          scheme.onErrorContainer,
        ),
    };

    return Chip(
      label: Text(label, style: TextStyle(color: fg, fontSize: 12)),
      backgroundColor: bg,
      visualDensity: VisualDensity.compact,
      materialTapTargetSize: MaterialTapTargetSize.shrinkWrap,
      padding: EdgeInsets.zero,
      labelPadding: const EdgeInsets.symmetric(horizontal: 8),
    );
  }
}
