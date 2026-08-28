import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:isar/isar.dart';

import 'package:alu_walla/core/models/user_profile.dart';
import 'package:alu_walla/core/repositories/user_profile_repository.dart';

/// Minimal lat/lng (+ optional address) editor for the order pin gate.
///
/// Map picker is J4; v1 accepts manual coordinates so orders can snapshot a pin.
Future<bool> showDeliveryPinSheet({
  required BuildContext context,
  required Isar isar,
  required String stallRemoteId,
  UserProfile? existing,
}) async {
  final result = await showModalBottomSheet<bool>(
    context: context,
    isScrollControlled: true,
    showDragHandle: true,
    builder: (ctx) {
      return Padding(
        padding: EdgeInsets.only(
          bottom: MediaQuery.viewInsetsOf(ctx).bottom,
        ),
        child: _DeliveryPinForm(
          isar: isar,
          stallRemoteId: stallRemoteId,
          existing: existing,
        ),
      );
    },
  );
  return result == true;
}

class _DeliveryPinForm extends StatefulWidget {
  const _DeliveryPinForm({
    required this.isar,
    required this.stallRemoteId,
    this.existing,
  });

  final Isar isar;
  final String stallRemoteId;
  final UserProfile? existing;

  @override
  State<_DeliveryPinForm> createState() => _DeliveryPinFormState();
}

class _DeliveryPinFormState extends State<_DeliveryPinForm> {
  late final UserProfileRepository _profiles;
  late final TextEditingController _latCtrl;
  late final TextEditingController _lngCtrl;
  late final TextEditingController _addressCtrl;
  final _formKey = GlobalKey<FormState>();
  bool _saving = false;
  String? _error;

  @override
  void initState() {
    super.initState();
    _profiles = UserProfileRepository(widget.isar);
    final p = widget.existing;
    _latCtrl = TextEditingController(
      text: p?.pinLat != null ? p!.pinLat!.toString() : '',
    );
    _lngCtrl = TextEditingController(
      text: p?.pinLng != null ? p!.pinLng!.toString() : '',
    );
    _addressCtrl = TextEditingController(text: p?.pinAddressLabel ?? '');
  }

  @override
  void dispose() {
    _latCtrl.dispose();
    _lngCtrl.dispose();
    _addressCtrl.dispose();
    super.dispose();
  }

  Future<void> _save() async {
    if (!_formKey.currentState!.validate()) return;
    setState(() {
      _saving = true;
      _error = null;
    });
    try {
      final lat = double.parse(_latCtrl.text.trim());
      final lng = double.parse(_lngCtrl.text.trim());
      final label = _addressCtrl.text.trim();
      await _profiles.setDeliveryPin(
        stallRemoteId: widget.stallRemoteId,
        lat: lat,
        lng: lng,
        addressLabel: label.isEmpty ? null : label,
      );
      if (!mounted) return;
      Navigator.of(context).pop(true);
    } catch (e) {
      if (!mounted) return;
      setState(() {
        _saving = false;
        _error = e is StateError || e is ArgumentError
            ? e.toString().replaceFirst(RegExp(r'^(Bad state|Invalid argument): '), '')
            : 'Could not save delivery pin.';
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Padding(
        padding: const EdgeInsets.fromLTRB(24, 8, 24, 24),
        child: Form(
          key: _formKey,
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Text(
                'Delivery pin',
                style: Theme.of(context).textTheme.titleLarge,
              ),
              const SizedBox(height: 8),
              Text(
                'Orders snapshot this location for the provider. '
                'Enter coordinates until map picker ships (J4).',
                style: Theme.of(context).textTheme.bodyMedium,
              ),
              const SizedBox(height: 16),
              TextFormField(
                controller: _latCtrl,
                decoration: const InputDecoration(
                  labelText: 'Latitude',
                  border: OutlineInputBorder(),
                ),
                keyboardType: const TextInputType.numberWithOptions(
                  decimal: true,
                  signed: true,
                ),
                inputFormatters: [
                  FilteringTextInputFormatter.allow(RegExp(r'[0-9.\-]')),
                ],
                validator: (v) {
                  final n = double.tryParse(v?.trim() ?? '');
                  if (n == null) return 'Enter latitude';
                  if (n < -90 || n > 90) return 'Latitude must be −90…90';
                  return null;
                },
              ),
              const SizedBox(height: 12),
              TextFormField(
                controller: _lngCtrl,
                decoration: const InputDecoration(
                  labelText: 'Longitude',
                  border: OutlineInputBorder(),
                ),
                keyboardType: const TextInputType.numberWithOptions(
                  decimal: true,
                  signed: true,
                ),
                inputFormatters: [
                  FilteringTextInputFormatter.allow(RegExp(r'[0-9.\-]')),
                ],
                validator: (v) {
                  final n = double.tryParse(v?.trim() ?? '');
                  if (n == null) return 'Enter longitude';
                  if (n < -180 || n > 180) return 'Longitude must be −180…180';
                  return null;
                },
              ),
              const SizedBox(height: 12),
              TextFormField(
                controller: _addressCtrl,
                decoration: const InputDecoration(
                  labelText: 'Address label (optional)',
                  border: OutlineInputBorder(),
                ),
                textCapitalization: TextCapitalization.sentences,
              ),
              if (_error != null) ...[
                const SizedBox(height: 12),
                Text(
                  _error!,
                  style: TextStyle(color: Theme.of(context).colorScheme.error),
                ),
              ],
              const SizedBox(height: 16),
              FilledButton(
                onPressed: _saving ? null : _save,
                child: _saving
                    ? const SizedBox(
                        height: 20,
                        width: 20,
                        child: CircularProgressIndicator(strokeWidth: 2),
                      )
                    : const Text('Save pin'),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
