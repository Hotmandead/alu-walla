import 'package:flutter/material.dart';
import 'package:isar/isar.dart';

import 'package:alu_walla/core/constants/quality_presets.dart';
import 'package:alu_walla/core/models/stall_order.dart';
import 'package:alu_walla/core/repositories/order_repository.dart';

import 'widgets/demand_order_tile.dart';

/// Provider demand list (J2) — pending orders only, pseudonym + kg + deliver-to.
///
/// Future and recurring-derived pending orders appear via [OrderRepository.listPending]
/// (sorted by needed-by). No reject in v1 — fulfill path is J4.
class DemandListScreen extends StatefulWidget {
  const DemandListScreen({
    super.key,
    required this.isar,
  });

  final Isar isar;

  @override
  State<DemandListScreen> createState() => _DemandListScreenState();
}

class _DemandListScreenState extends State<DemandListScreen> {
  late final OrderRepository _orders;
  List<StallOrder> _pending = const [];
  bool _loading = true;
  String? _error;

  @override
  void initState() {
    super.initState();
    _orders = OrderRepository(widget.isar);
    _load();
  }

  Future<void> _load() async {
    setState(() {
      _loading = true;
      _error = null;
    });
    try {
      final list = await _orders.listPending();
      if (!mounted) return;
      setState(() {
        _pending = list;
        _loading = false;
      });
    } catch (e) {
      if (!mounted) return;
      setState(() {
        _error = e.toString();
        _loading = false;
      });
    }
  }

  void _openDetail(StallOrder order) {
    Navigator.of(context).push(
      MaterialPageRoute<void>(
        builder: (_) => DemandOrderDetailScreen(order: order),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Demand'),
        actions: [
          IconButton(
            tooltip: 'Refresh',
            onPressed: _loading ? null : _load,
            icon: const Icon(Icons.refresh),
          ),
        ],
      ),
      body: _buildBody(),
    );
  }

  Widget _buildBody() {
    if (_loading) {
      return const Center(child: CircularProgressIndicator());
    }
    if (_error != null) {
      return Center(
        child: Padding(
          padding: const EdgeInsets.all(24),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Text(_error!, textAlign: TextAlign.center),
              const SizedBox(height: 16),
              FilledButton(onPressed: _load, child: const Text('Retry')),
            ],
          ),
        ),
      );
    }
    if (_pending.isEmpty) {
      return Center(
        child: Padding(
          padding: const EdgeInsets.all(24),
          child: Text(
            'No pending demand.\nStall orders will appear here when placed.',
            textAlign: TextAlign.center,
            style: Theme.of(context).textTheme.bodyLarge?.copyWith(
                  color: Theme.of(context).colorScheme.onSurfaceVariant,
                ),
          ),
        ),
      );
    }

    return RefreshIndicator(
      onRefresh: _load,
      child: ListView.separated(
        physics: const AlwaysScrollableScrollPhysics(),
        itemCount: _pending.length,
        separatorBuilder: (_, _) => const Divider(height: 1),
        itemBuilder: (context, index) {
          final order = _pending[index];
          return DemandOrderTile(
            order: order,
            onTap: () => _openDetail(order),
          );
        },
      ),
    );
  }
}

/// Read-only detail for a pending demand entry (pin snapshot + schedule).
class DemandOrderDetailScreen extends StatelessWidget {
  const DemandOrderDetailScreen({super.key, required this.order});

  final StallOrder order;

  @override
  Widget build(BuildContext context) {
    final quality =
        QualityPresets.byKey(order.qualityPresetKey)?.label ??
        order.qualityPresetKey;
    final theme = Theme.of(context);
    final pinLabel = order.pinAddressLabel?.trim();

    return Scaffold(
      appBar: AppBar(
        title: Text('Stall #${order.stallPseudonym}'),
      ),
      body: ListView(
        padding: const EdgeInsets.all(24),
        children: [
          Text('${_formatKg(order.kg)} kg · $quality',
              style: theme.textTheme.titleLarge),
          const SizedBox(height: 8),
          Text(
            'Needed by ${_formatLocal(order.neededBy)}',
            style: theme.textTheme.bodyLarge,
          ),
          if (order.seriesRemoteId != null) ...[
            const SizedBox(height: 8),
            Text(
              'From recurring series',
              style: theme.textTheme.bodyMedium?.copyWith(
                color: theme.colorScheme.primary,
              ),
            ),
          ],
          const SizedBox(height: 24),
          Text('Deliver to', style: theme.textTheme.titleMedium),
          const SizedBox(height: 8),
          Text(
            pinLabel != null && pinLabel.isNotEmpty
                ? pinLabel
                : 'Map pin (no address label)',
          ),
          const SizedBox(height: 4),
          Text(
            '${order.pinLat.toStringAsFixed(5)}, ${order.pinLng.toStringAsFixed(5)}',
            style: theme.textTheme.bodySmall?.copyWith(
              color: theme.colorScheme.onSurfaceVariant,
            ),
          ),
          const SizedBox(height: 24),
          Text(
            'Dispatch (map tracking) comes in J4. '
            'In v1 you must fulfill all pending orders — no reject.',
            style: theme.textTheme.bodySmall?.copyWith(
              color: theme.colorScheme.onSurfaceVariant,
            ),
          ),
        ],
      ),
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
