import 'package:flutter/material.dart';
import 'package:isar/isar.dart';

import 'package:alu_walla/core/models/enums.dart';
import 'package:alu_walla/core/models/recurring_series.dart';
import 'package:alu_walla/core/models/stall_order.dart';
import 'package:alu_walla/core/models/user_profile.dart';
import 'package:alu_walla/core/repositories/order_repository.dart';
import 'package:alu_walla/core/repositories/recurring_series_repository.dart';
import 'package:alu_walla/core/repositories/user_profile_repository.dart';

import 'create_order_screen.dart';
import 'create_recurring_screen.dart';
import 'widgets/delivery_pin_sheet.dart';
import 'widgets/order_list_tile.dart';
import 'widgets/series_list_tile.dart';

/// Public stall entry for J3 — order history, cancel pending, recurring.
///
/// Navigate from stall_home:
/// ```dart
/// Navigator.push(context, MaterialPageRoute(
///   builder: (_) => StallOrdersScreen(
///     isar: isar,
///     stallRemoteId: profile.remoteId,
///   ),
/// ));
/// ```
class StallOrdersScreen extends StatefulWidget {
  const StallOrdersScreen({
    super.key,
    required this.isar,
    required this.stallRemoteId,
  });

  final Isar isar;
  final String stallRemoteId;

  @override
  State<StallOrdersScreen> createState() => _StallOrdersScreenState();
}

class _StallOrdersScreenState extends State<StallOrdersScreen>
    with SingleTickerProviderStateMixin {
  late final OrderRepository _orders;
  late final RecurringSeriesRepository _series;
  late final UserProfileRepository _profiles;
  late final TabController _tabs;

  List<StallOrder> _orderList = const [];
  List<RecurringSeries> _seriesList = const [];
  UserProfile? _profile;
  bool _loading = true;
  String? _loadError;

  @override
  void initState() {
    super.initState();
    _orders = OrderRepository(widget.isar);
    _series = RecurringSeriesRepository(widget.isar);
    _profiles = UserProfileRepository(widget.isar);
    _tabs = TabController(length: 2, vsync: this);
    _tabs.addListener(() {
      if (!_tabs.indexIsChanging) setState(() {});
    });
    _reload();
  }

  @override
  void dispose() {
    _tabs.dispose();
    super.dispose();
  }

  Future<void> _reload() async {
    setState(() {
      _loading = true;
      _loadError = null;
    });
    try {
      final orders = await _orders.listForStall(widget.stallRemoteId);
      final series = await _series.listForStall(widget.stallRemoteId);
      final profile = await _profiles.findByRemoteId(widget.stallRemoteId);
      // Active / paused first, cancelled last.
      int rank(SeriesStatus s) => switch (s) {
            SeriesStatus.active => 0,
            SeriesStatus.paused => 1,
            SeriesStatus.cancelled => 2,
          };
      series.sort((a, b) {
        final c = rank(a.status).compareTo(rank(b.status));
        if (c != 0) return c;
        return b.updatedAt.compareTo(a.updatedAt);
      });
      if (!mounted) return;
      setState(() {
        _orderList = orders;
        _seriesList = series;
        _profile = profile;
        _loading = false;
      });
    } catch (e) {
      if (!mounted) return;
      setState(() {
        _loading = false;
        _loadError = 'Could not load orders.';
      });
    }
  }

  Future<void> _openCreateOrder() async {
    final created = await Navigator.of(context).push<bool>(
      MaterialPageRoute(
        builder: (_) => CreateOrderScreen(
          isar: widget.isar,
          stallRemoteId: widget.stallRemoteId,
        ),
      ),
    );
    if (created == true) await _reload();
  }

  Future<void> _openCreateSeries() async {
    final created = await Navigator.of(context).push<bool>(
      MaterialPageRoute(
        builder: (_) => CreateRecurringScreen(
          isar: widget.isar,
          stallRemoteId: widget.stallRemoteId,
        ),
      ),
    );
    if (created == true) await _reload();
  }

  Future<void> _editPin() async {
    await showDeliveryPinSheet(
      context: context,
      isar: widget.isar,
      stallRemoteId: widget.stallRemoteId,
      existing: _profile,
    );
    await _reload();
  }

  Future<void> _cancelOrder(StallOrder order) async {
    final ok = await showDialog<bool>(
      context: context,
      builder: (ctx) => AlertDialog(
        title: const Text('Cancel order?'),
        content: Text(
          'Cancel ${_formatKg(order.kg)} kg pending order? '
          'You cannot edit — place a new order if you need different kg or quality.',
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(ctx, false),
            child: const Text('Keep'),
          ),
          FilledButton(
            onPressed: () => Navigator.pop(ctx, true),
            child: const Text('Cancel order'),
          ),
        ],
      ),
    );
    if (ok != true || !mounted) return;
    try {
      await _orders.cancelPending(
        orderRemoteId: order.remoteId,
        stallRemoteId: widget.stallRemoteId,
      );
      await _reload();
    } catch (e) {
      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text(_userFacingError(e))),
      );
    }
  }

  Future<void> _setSeriesStatus(
    RecurringSeries series,
    SeriesStatus status,
  ) async {
    final label = switch (status) {
      SeriesStatus.paused => 'Pause',
      SeriesStatus.active => 'Resume',
      SeriesStatus.cancelled => 'Cancel',
    };
    final ok = await showDialog<bool>(
      context: context,
      builder: (ctx) => AlertDialog(
        title: Text('$label series?'),
        content: Text(
          status == SeriesStatus.cancelled
              ? 'Stops future instances. Past orders stay in history.'
              : status == SeriesStatus.paused
                  ? 'Pauses future instances until you resume.'
                  : 'Resumes generating future instances.',
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(ctx, false),
            child: const Text('Back'),
          ),
          FilledButton(
            onPressed: () => Navigator.pop(ctx, true),
            child: Text(label),
          ),
        ],
      ),
    );
    if (ok != true || !mounted) return;
    try {
      await _series.setStatus(
        seriesRemoteId: series.remoteId,
        stallRemoteId: widget.stallRemoteId,
        status: status,
      );
      await _reload();
    } catch (e) {
      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text(_userFacingError(e))),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    final pinSet = _profile?.hasDeliveryPin == true;

    return Scaffold(
      appBar: AppBar(
        title: const Text('Orders'),
        bottom: TabBar(
          controller: _tabs,
          tabs: const [
            Tab(text: 'History'),
            Tab(text: 'Recurring'),
          ],
        ),
        actions: [
          IconButton(
            tooltip: pinSet ? 'Update delivery pin' : 'Set delivery pin',
            icon: Icon(
              pinSet ? Icons.location_on : Icons.location_off_outlined,
            ),
            onPressed: _editPin,
          ),
        ],
      ),
      body: _loading
          ? const Center(child: CircularProgressIndicator())
          : _loadError != null
              ? Center(
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Text(_loadError!),
                      const SizedBox(height: 12),
                      FilledButton(
                        onPressed: _reload,
                        child: const Text('Retry'),
                      ),
                    ],
                  ),
                )
              : TabBarView(
                  controller: _tabs,
                  children: [
                    _OrdersTab(
                      orders: _orderList,
                      onRefresh: _reload,
                      onCancel: _cancelOrder,
                      onCreate: _openCreateOrder,
                    ),
                    _SeriesTab(
                      series: _seriesList,
                      onRefresh: _reload,
                      onCreate: _openCreateSeries,
                      onPause: (s) => _setSeriesStatus(s, SeriesStatus.paused),
                      onResume: (s) => _setSeriesStatus(s, SeriesStatus.active),
                      onCancel: (s) =>
                          _setSeriesStatus(s, SeriesStatus.cancelled),
                    ),
                  ],
                ),
      floatingActionButton: _loading || _loadError != null
          ? null
          : FloatingActionButton.extended(
              onPressed: () {
                if (_tabs.index == 1) {
                  _openCreateSeries();
                } else {
                  _openCreateOrder();
                }
              },
              icon: const Icon(Icons.add),
              label: Text(_tabs.index == 1 ? 'Series' : 'Order'),
            ),
    );
  }
}

class _OrdersTab extends StatelessWidget {
  const _OrdersTab({
    required this.orders,
    required this.onRefresh,
    required this.onCancel,
    required this.onCreate,
  });

  final List<StallOrder> orders;
  final Future<void> Function() onRefresh;
  final void Function(StallOrder) onCancel;
  final VoidCallback onCreate;

  @override
  Widget build(BuildContext context) {
    if (orders.isEmpty) {
      return RefreshIndicator(
        onRefresh: onRefresh,
        child: ListView(
          physics: const AlwaysScrollableScrollPhysics(),
          children: [
            SizedBox(height: MediaQuery.sizeOf(context).height * 0.2),
            Icon(
              Icons.receipt_long_outlined,
              size: 56,
              color: Theme.of(context).colorScheme.outline,
            ),
            const SizedBox(height: 16),
            Text(
              'No orders yet',
              textAlign: TextAlign.center,
              style: Theme.of(context).textTheme.titleMedium,
            ),
            const SizedBox(height: 8),
            Text(
              'Place an order with kg, quality, and needed-by. '
              'You can stack multiple pending orders.',
              textAlign: TextAlign.center,
              style: Theme.of(context).textTheme.bodyMedium,
            ),
            const SizedBox(height: 24),
            Center(
              child: FilledButton.tonal(
                onPressed: onCreate,
                child: const Text('New order'),
              ),
            ),
          ],
        ),
      );
    }

    return RefreshIndicator(
      onRefresh: onRefresh,
      child: ListView.separated(
        physics: const AlwaysScrollableScrollPhysics(),
        itemCount: orders.length,
        separatorBuilder: (_, _) => const Divider(height: 1),
        itemBuilder: (context, i) {
          final order = orders[i];
          return OrderListTile(
            order: order,
            onCancel: order.canCancel ? () => onCancel(order) : null,
          );
        },
      ),
    );
  }
}

class _SeriesTab extends StatelessWidget {
  const _SeriesTab({
    required this.series,
    required this.onRefresh,
    required this.onCreate,
    required this.onPause,
    required this.onResume,
    required this.onCancel,
  });

  final List<RecurringSeries> series;
  final Future<void> Function() onRefresh;
  final VoidCallback onCreate;
  final void Function(RecurringSeries) onPause;
  final void Function(RecurringSeries) onResume;
  final void Function(RecurringSeries) onCancel;

  @override
  Widget build(BuildContext context) {
    if (series.isEmpty) {
      return RefreshIndicator(
        onRefresh: onRefresh,
        child: ListView(
          physics: const AlwaysScrollableScrollPhysics(),
          children: [
            SizedBox(height: MediaQuery.sizeOf(context).height * 0.2),
            Icon(
              Icons.repeat,
              size: 56,
              color: Theme.of(context).colorScheme.outline,
            ),
            const SizedBox(height: 16),
            Text(
              'No recurring series',
              textAlign: TextAlign.center,
              style: Theme.of(context).textTheme.titleMedium,
            ),
            const SizedBox(height: 8),
            Text(
              'Schedule hourly, daily, or every N days. '
              'Pause or cancel anytime — no weekly option.',
              textAlign: TextAlign.center,
              style: Theme.of(context).textTheme.bodyMedium,
            ),
            const SizedBox(height: 24),
            Center(
              child: FilledButton.tonal(
                onPressed: onCreate,
                child: const Text('New series'),
              ),
            ),
          ],
        ),
      );
    }

    return RefreshIndicator(
      onRefresh: onRefresh,
      child: ListView.separated(
        physics: const AlwaysScrollableScrollPhysics(),
        itemCount: series.length,
        separatorBuilder: (_, _) => const Divider(height: 1),
        itemBuilder: (context, i) {
          final s = series[i];
          return SeriesListTile(
            series: s,
            onPause: s.status == SeriesStatus.active ? () => onPause(s) : null,
            onResume:
                s.status == SeriesStatus.paused ? () => onResume(s) : null,
            onCancel:
                s.status != SeriesStatus.cancelled ? () => onCancel(s) : null,
          );
        },
      ),
    );
  }
}

String _formatKg(double kg) {
  if (kg == kg.roundToDouble()) return kg.toInt().toString();
  return kg.toStringAsFixed(1);
}

String _userFacingError(Object e) {
  final raw = e.toString();
  return raw
      .replaceFirst(RegExp(r'^Bad state: '), '')
      .replaceFirst(RegExp(r'^Invalid argument\(s\): '), '')
      .replaceFirst(RegExp(r'^ArgumentError: '), '');
}
