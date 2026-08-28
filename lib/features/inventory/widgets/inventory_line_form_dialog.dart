import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import 'package:alu_walla/core/constants/quality_presets.dart';
import 'package:alu_walla/core/models/inventory_line.dart';

/// Add or edit a single inventory line (kg + fixed quality preset).
///
/// Returns a [InventoryLineFormResult] on save, or `null` if cancelled.
class InventoryLineFormDialog extends StatefulWidget {
  const InventoryLineFormDialog({
    super.key,
    this.existing,
  });

  /// When non-null, dialog is in edit mode.
  final InventoryLine? existing;

  static Future<InventoryLineFormResult?> show(
    BuildContext context, {
    InventoryLine? existing,
  }) {
    return showDialog<InventoryLineFormResult>(
      context: context,
      builder: (ctx) => InventoryLineFormDialog(existing: existing),
    );
  }

  @override
  State<InventoryLineFormDialog> createState() =>
      _InventoryLineFormDialogState();
}

class InventoryLineFormResult {
  const InventoryLineFormResult({
    required this.qualityPresetKey,
    required this.kg,
  });

  final String qualityPresetKey;
  final double kg;
}

class _InventoryLineFormDialogState extends State<InventoryLineFormDialog> {
  final _formKey = GlobalKey<FormState>();
  late final TextEditingController _kgController;
  String? _presetKey;
  String? _formError;

  bool get _isEdit => widget.existing != null;

  @override
  void initState() {
    super.initState();
    final existing = widget.existing;
    _presetKey = existing?.qualityPresetKey;
    _kgController = TextEditingController(
      text: existing != null ? _formatKg(existing.kg) : '',
    );
  }

  @override
  void dispose() {
    _kgController.dispose();
    super.dispose();
  }

  static String _formatKg(double kg) {
    if (kg == kg.roundToDouble()) return kg.toInt().toString();
    return kg.toString();
  }

  void _submit() {
    setState(() => _formError = null);
    if (!_formKey.currentState!.validate()) return;

    final preset = _presetKey;
    if (preset == null || !QualityPresets.isValidKey(preset)) {
      setState(() => _formError = 'Select a quality preset');
      return;
    }

    final kg = double.tryParse(_kgController.text.trim());
    if (kg == null) {
      setState(() => _formError = 'Enter a valid kg amount');
      return;
    }

    // Add: must be positive. Edit: allow 0 to deplete (auto-hide).
    if (_isEdit) {
      if (kg < 0) {
        setState(() => _formError = 'Kg cannot be negative');
        return;
      }
    } else if (kg <= 0) {
      setState(() => _formError = 'Kg must be greater than zero');
      return;
    }

    Navigator.of(context).pop(
      InventoryLineFormResult(qualityPresetKey: preset, kg: kg),
    );
  }

  @override
  Widget build(BuildContext context) {
    return AlertDialog(
      title: Text(_isEdit ? 'Edit inventory line' : 'Add inventory line'),
      content: Form(
        key: _formKey,
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            DropdownButtonFormField<String>(
              initialValue: _presetKey,
              decoration: const InputDecoration(
                labelText: 'Quality',
                border: OutlineInputBorder(),
              ),
              items: [
                for (final p in QualityPresets.all)
                  DropdownMenuItem(value: p.key, child: Text(p.label)),
              ],
              onChanged: (v) => setState(() {
                _presetKey = v;
                _formError = null;
              }),
              validator: (v) {
                if (v == null || !QualityPresets.isValidKey(v)) {
                  return 'Quality is required';
                }
                return null;
              },
            ),
            const SizedBox(height: 16),
            TextFormField(
              controller: _kgController,
              decoration: InputDecoration(
                labelText: 'Kilograms',
                border: const OutlineInputBorder(),
                helperText: _isEdit
                    ? 'Set to 0 to remove from active list'
                    : null,
              ),
              keyboardType: const TextInputType.numberWithOptions(
                decimal: true,
              ),
              inputFormatters: [
                FilteringTextInputFormatter.allow(RegExp(r'[0-9.]')),
              ],
              validator: (raw) {
                final text = raw?.trim() ?? '';
                if (text.isEmpty) return 'Kg is required';
                final kg = double.tryParse(text);
                if (kg == null) return 'Enter a valid number';
                if (_isEdit) {
                  if (kg < 0) return 'Kg cannot be negative';
                } else if (kg <= 0) {
                  return 'Kg must be greater than zero';
                }
                return null;
              },
            ),
            if (_formError != null) ...[
              const SizedBox(height: 12),
              Text(
                _formError!,
                style: TextStyle(color: Theme.of(context).colorScheme.error),
              ),
            ],
          ],
        ),
      ),
      actions: [
        TextButton(
          onPressed: () => Navigator.of(context).pop(),
          child: const Text('Cancel'),
        ),
        FilledButton(
          onPressed: _submit,
          child: Text(_isEdit ? 'Save' : 'Add'),
        ),
      ],
    );
  }
}
