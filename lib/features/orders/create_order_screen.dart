import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:isar/isar.dart';

import 'package:alu_walla/core/constants/quality_presets.dart';
import 'package:alu_walla/core/repositories/order_repository.dart';
import 'package:alu_walla/core/repositories/user_profile_repository.dart';

import 'widgets/delivery_pin_sheet.dart';

/// One-shot stall order: kg + quality preset + needed-by (J3-S1).
///
/// Requires delivery pin on stall profile; prompts to set one if missing.
class CreateOrderScreen extends StatefulWidget {
  const CreateOrderScreen({
    super.key,
    required this.isar,
    required this.stallRemoteId,
  });

  final Isar isar;
  final String stallRemoteId;

  @override
  State<CreateOrderScreen> createState() => _CreateOrderScreenState();
}

class _CreateOrderScreenState extends State<CreateOrderScreen> {
  late final OrderRepository _orders;
  late final UserProfileRepository _profiles;
  final _formKey = GlobalKey<FormState>();
  final _kgCtrl = TextEditingController();

  String _qualityKey = QualityPresets.high.key;
  DateTime _neededBy = DateTime.now().add(const Duration(hours: 4));
  bool _submitting = false;
  String? _error;
  bool? _hasPin;

  @override
  void initState() {
    super.initState();
    _orders = OrderRepository(widget.isar);
    _profiles = UserProfileRepository(widget.isar);
    _refreshPin();
  }

  @override
  void dispose() {
    _kgCtrl.dispose();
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

  Future<void> _pickNeededBy() async {
    final now = DateTime.now();
    final date = await showDatePicker(
      context: context,
      initialDate: _neededBy.isBefore(now) ? now : _neededBy,
      firstDate: DateTime(now.year, now.month, now.day),
      lastDate: now.add(const Duration(days: 365)),
    );
    if (date == null || !mounted) return;
    final time = await showTimePicker(
      context: context,
      initialTime: TimeOfDay.fromDateTime(_neededBy),
    );
    if (time == null || !mounted) return;
    setState(() {
      _neededBy = DateTime(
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
      await _orders.createOrder(
        stallRemoteId: widget.stallRemoteId,
        kg: kg,
        qualityPresetKey: _qualityKey,
        neededBy: _neededBy,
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
      appBar: AppBar(title: const Text('New order')),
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
            ListTile(
              contentPadding: EdgeInsets.zero,
              title: const Text('Needed by'),
              subtitle: Text(_formatLocal(_neededBy)),
              trailing: const Icon(Icons.event),
              onTap: _pickNeededBy,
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
                  : const Text('Confirm order'),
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
