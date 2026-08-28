import 'package:flutter/material.dart';

import 'package:alu_walla/core/constants/quality_presets.dart';
import 'package:alu_walla/core/models/enums.dart';
import 'package:alu_walla/core/models/recurring_series.dart';

class SeriesListTile extends StatelessWidget {
  const SeriesListTile({
    super.key,
    required this.series,
    this.onPause,
    this.onResume,
    this.onCancel,
  });

  final RecurringSeries series;
  final VoidCallback? onPause;
  final VoidCallback? onResume;
  final VoidCallback? onCancel;

  @override
  Widget build(BuildContext context) {
    final quality =
        QualityPresets.byKey(series.qualityPresetKey)?.label ??
        series.qualityPresetKey;
    final cadence = _cadenceLabel(series);
    final statusLabel = switch (series.status) {
      SeriesStatus.active => 'Active',
      SeriesStatus.paused => 'Paused',
      SeriesStatus.cancelled => 'Cancelled',
    };

    return ListTile(
      contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 4),
      title: Text('${_formatKg(series.kg)} kg · $quality'),
      subtitle: Text('$cadence · $statusLabel'),
      trailing: series.status == SeriesStatus.cancelled
          ? null
          : PopupMenuButton<_SeriesAction>(
              onSelected: (action) {
                switch (action) {
                  case _SeriesAction.pause:
                    onPause?.call();
                  case _SeriesAction.resume:
                    onResume?.call();
                  case _SeriesAction.cancel:
                    onCancel?.call();
                }
              },
              itemBuilder: (context) {
                final items = <PopupMenuEntry<_SeriesAction>>[];
                if (series.status == SeriesStatus.active) {
                  items.add(
                    const PopupMenuItem(
                      value: _SeriesAction.pause,
                      child: Text('Pause'),
                    ),
                  );
                }
                if (series.status == SeriesStatus.paused) {
                  items.add(
                    const PopupMenuItem(
                      value: _SeriesAction.resume,
                      child: Text('Resume'),
                    ),
                  );
                }
                items.add(
                  const PopupMenuItem(
                    value: _SeriesAction.cancel,
                    child: Text('Cancel series'),
                  ),
                );
                return items;
              },
            ),
    );
  }
}

enum _SeriesAction { pause, resume, cancel }

String _cadenceLabel(RecurringSeries s) {
  switch (s.cadence) {
    case RecurrenceCadence.hourly:
      return 'Every hour';
    case RecurrenceCadence.daily:
      return 'Every day';
    case RecurrenceCadence.customNDays:
      final n = s.everyNDays ?? 0;
      return n == 1 ? 'Every day' : 'Every $n days';
  }
}

String _formatKg(double kg) {
  if (kg == kg.roundToDouble()) return kg.toInt().toString();
  return kg.toStringAsFixed(1);
}
