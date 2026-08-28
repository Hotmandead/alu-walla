import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:isar/isar.dart';

import 'package:alu_walla/core/constants/quality_presets.dart';
import 'package:alu_walla/core/models/enums.dart';
import 'package:alu_walla/core/repositories/order_repository.dart';
import 'package:alu_walla/core/repositories/recurring_series_repository.dart';
import 'package:alu_walla/core/repositories/user_profile_repository.dart';

import 'widgets/delivery_pin_sheet.dart';

/// Create recurring series: hourly / daily / every N days (no weekly).
///
/// Also materializes the first pending order (with pin snapshot) so demand
/// can read it immediately via [OrderRepository].
class CreateRecurringScreen extends StatefulWidget {
  const CreateRecurringScreen({
    super.key,
    required this.isar,
    required this.stallRemoteId,
  });

  final Isar isar;
  final String stallRemoteId;

  @override
  State<CreateRecurringScreen> createState() => _CreateRecurringScreenState();
}

class _CreateRecurringScreenState extends State<CreateRecurringScreen> {
  late final RecurringSeriesRepository _series;
  late final OrderRepository _orders;
  late final UserProfileRepository _profiles;
  final _formKey = GlobalKey<FormState>();
  final _kgCtrl = TextEditingController();
  final _everyNCtrl = TextEditingController(text: '2');

  RecurrenceCadence _cadence = RecurrenceCadence.daily;
  String _qualityKey = QualityPresets.high.key;
  DateTime _firstNeededBy = DateTime.now().add(const Duration(hours: 4));
  bool _submitting = false;
  String? _error;
  bool? _hasPin;

  @override
  void initState() {
    super.initState();
    _series = RecurringSeriesRepository(widget.isar);
    _orders = OrderRepository(widget.isar);
    _profiles = UserProfileRepository(widget.isar);
    _refreshPin();
  }

  @override
  void dispose() {
    _kgCtrl.dispose();
    _everyNCtrl.dispose();
    super.dispose();
  }

  Future<void> _refreshPin() async {
    final profile = await _profiles.findByRemoteId(widget.stallRemoteId);
    if (!mounted) return;
    setState(() => _hasPin = profile?.hasDeliveryPin ?? false);
  }

  Future<bool> _ensurePin() async {
    final profile = await _profiles.findByRemoteId(widget.stallRemoteId);
    if (profile?.hasDeliveryPin == true) return true;
    if (!mounted) return false;
    final saved = await showDeliveryPinSheet(
      context: context,
      isar: widget.isar,
      stallRemoteId: widget.stallRemoteId,
      existing: profile,
    );
    await _refreshPin();
    return saved;
  }

  Future<void> _pickFirstNeededBy() async {
    final now = DateTime.now();
    final date = await showDatePicker(
      context: context,
      initialDate: _firstNeededBy.isBefore(now) ? now : _firstNeededBy,
      firstDate: DateTime(now.year, now.month, now.day),
      lastDate: now.add(const Duration(days: 365)),
    );
    if (date == null || !mounted) return;
    final time = await showTimePicker(
      context: context,
      initialTime: TimeOfDay.fromDateTime(_firstNeededBy),
    );
    if (time == null || !mounted) return;
    setState(() {
      _firstNeededBy = DateTime(
        date.year,
        date.month,
        date.day,
        time.hour,
        time.minute,
      );
    });
  }

  Future<void> _submit() async {
    if (!_formKey.currentState!.validate()) return;
    setState(() {
      _submitting = true;
      _error = null;
    });

    final pinOk = await _ensurePin();
    if (!pinOk) {
      if (!mounted) return;
      setState(() {
        _submitting = false;
        _error = 'Delivery pin required before ordering.';
      });
      return;
    }

    try {
      final kg = double.parse(_kgCtrl.text.trim());
      final everyN = _cadence == RecurrenceCadence.customNDays
          ? int.parse(_everyNCtrl.text.trim())
          : null;

      final created = await _series.createSeries(
        stallRemoteId: widget.stallRemoteId,
        cadence: _cadence,
        kg: kg,
        qualityPresetKey: _qualityKey,
        everyNDays: everyN,
        firstNeededBy: _firstNeededBy,
      );

      // First instance so provider demand (J2) can list a pending order now.
      await _orders.createOrder(
        stallRemoteId: widget.stallRemoteId,
        kg: kg,
        qualityPresetKey: _qualityKey,
        neededBy: _firstNeededBy,
        seriesRemoteId: created.remoteId,
      );

      if (!mounted) return;
      Navigator.of(context).pop(true);
    } catch (e) {
      if (!mounted) return;
      setState(() {
        _submitting = false;
        _error = _userFacingError(e);
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('New recurring series')),
      body: Form(
        key: _formKey,
        child: ListView(
          padding: const EdgeInsets.all(16),
          children: [
            if (_hasPin == false) ...[
              Card(
                color: Theme.of(context).colorScheme.secondaryContainer,
                child: ListTile(
                  leading: const Icon(Icons.location_on_outlined),
                  title: const Text('Delivery pin required'),
                  subtitle: const Text('Set your pin before confirming.'),
                  trailing: TextButton(
                    onPressed: () async {
                      await _ensurePin();
                    },
                    child: const Text('Set pin'),
                  ),
                ),
              ),
              const SizedBox(height: 16),
            ],
            TextFormField(
              controller: _kgCtrl,
              decoration: const InputDecoration(
                labelText: 'Kilograms',
                border: OutlineInputBorder(),
                suffixText: 'kg',
              ),
              keyboardType: const TextInputType.numberWithOptions(decimal: true),
              inputFormatters: [
                FilteringTextInputFormatter.allow(RegExp(r'[0-9.]')),
              ],
              validator: (v) {
                final n = double.tryParse(v?.trim() ?? '');
                if (n == null || n <= 0) return 'Enter kg greater than 0';
                return null;
              },
            ),
            const SizedBox(height: 16),
            DropdownButtonFormField<String>(
              // ignore: deprecated_member_use — value still correct on this Flutter SDK
              value: _qualityKey,
              decoration: const InputDecoration(
                labelText: 'Quality',
                border: OutlineInputBorder(),
              ),
              items: [
                for (final p in QualityPresets.all)
                  DropdownMenuItem(value: p.key, child: Text(p.label)),
              ],
              onChanged: (v) {
                if (v != null) setState(() => _qualityKey = v);
              },
            ),
            const SizedBox(height: 16),
            Text('Cadence', style: Theme.of(context).textTheme.titleSmall),
            const SizedBox(height: 8),
            SegmentedButton<RecurrenceCadence>(
              segments: const [
                ButtonSegment(
                  value: RecurrenceCadence.hourly,
                  label: Text('Hourly'),
                ),
                ButtonSegment(
                  value: RecurrenceCadence.daily,
                  label: Text('Daily'),
                ),
                ButtonSegment(
                  value: RecurrenceCadence.customNDays,
                  label: Text('Custom'),
                ),
              ],
              selected: {_cadence},
              onSelectionChanged: (s) {
                setState(() => _cadence = s.first);
              },
            ),
            if (_cadence == RecurrenceCadence.customNDays) ...[
              const SizedBox(height: 16),
              TextFormField(
                controller: _everyNCtrl,
                decoration: const InputDecoration(
                  labelText: 'Every N days',
                  border: OutlineInputBorder(),
                ),
                keyboardType: TextInputType.number,
                inputFormatters: [FilteringTextInputFormatter.digitsOnly],
                validator: (v) {
                  if (_cadence != RecurrenceCadence.customNDays) return null;
                  final n = int.tryParse(v?.trim() ?? '');
                  if (n == null || n < 1) return 'Enter days ≥ 1';
                  return null;
                },
              ),
            ],
            const SizedBox(height: 16),
            ListTile(
              contentPadding: EdgeInsets.zero,
              title: const Text('First needed by'),
              subtitle: Text(_formatLocal(_firstNeededBy)),
              trailing: const Icon(Icons.event),
              onTap: _pickFirstNeededBy,
            ),
            if (_error != null) ...[
              const SizedBox(height: 12),
              Text(
                _error!,
                style: TextStyle(color: Theme.of(context).colorScheme.error),
              ),
            ],
            const SizedBox(height: 24),
            FilledButton(
              onPressed: _submitting ? null : _submit,
              child: _submitting
                  ? const SizedBox(
                      height: 20,
                      width: 20,
                      child: CircularProgressIndicator(strokeWidth: 2),
                    )
                  : const Text('Start series'),
            ),
          ],
        ),
      ),
    );
  }
}

String _formatLocal(DateTime dt) {
  final local = dt.toLocal();
  final y = local.year.toString().padLeft(4, '0');
  final m = local.month.toString().padLeft(2, '0');
  final d = local.day.toString().padLeft(2, '0');
  final h = local.hour.toString().padLeft(2, '0');
  final min = local.minute.toString().padLeft(2, '0');
  return '$y-$m-$d $h:$min';
}

String _userFacingError(Object e) {
  final raw = e.toString();
  return raw
      .replaceFirst(RegExp(r'^Bad state: '), '')
      .replaceFirst(RegExp(r'^Invalid argument\(s\): '), '')
      .replaceFirst(RegExp(r'^ArgumentError: '), '');
}
