import 'package:flutter/material.dart';
import 'package:isar/isar.dart';

import 'package:alu_walla/core/constants/quality_presets.dart';
import 'package:alu_walla/core/models/inventory_line.dart';
import 'package:alu_walla/core/repositories/inventory_repository.dart';

import 'widgets/inventory_line_form_dialog.dart';

/// Provider inventory list (J1) — kg + fixed [QualityPresets].
///
/// Caller must be a provider; this screen has no stall access UI.
/// Navigate from provider home:
/// ```dart
/// Navigator.of(context).push(
///   MaterialPageRoute<void>(
///     builder: (_) => InventoryScreen(
///       isar: isar,
///       providerRemoteId: profile.remoteId,
///     ),
///   ),
/// );
/// ```
class InventoryScreen extends StatefulWidget {
  const InventoryScreen({
    super.key,
    required this.isar,
    required this.providerRemoteId,
    this.actorRemoteId,
  });

  final Isar isar;

  /// Authenticated provider's remote id (profiles / auth uid).
  final String providerRemoteId;

  /// Optional actor for action logs; defaults to [providerRemoteId].
  final String? actorRemoteId;

  @override
  State<InventoryScreen> createState() => _InventoryScreenState();
}

class _InventoryScreenState extends State<InventoryScreen> {
  late final InventoryRepository _repo;
  List<InventoryLine> _lines = const [];
  bool _loading = true;
  String? _error;

  @override
  void initState() {
    super.initState();
    _repo = InventoryRepository(widget.isar);
    _load();
  }

  Future<void> _load() async {
    setState(() {
      _loading = true;
      _error = null;
    });
    try {
      final lines = await _repo.listVisible(
        providerRemoteId: widget.providerRemoteId,
      );
      if (!mounted) return;
      setState(() {
        _lines = lines;
        _loading = false;
      });
    } catch (e) {
      if (!mounted) return;
      setState(() {
        _error = 'Could not load inventory';
        _loading = false;
      });
    }
  }

  Future<void> _addLine() async {
    final result = await InventoryLineFormDialog.show(context);
    if (result == null || !mounted) return;
    await _save(
      qualityPresetKey: result.qualityPresetKey,
      kg: result.kg,
    );
  }

  Future<void> _editLine(InventoryLine line) async {
    final result = await InventoryLineFormDialog.show(
      context,
      existing: line,
    );
    if (result == null || !mounted) return;
    await _save(
      qualityPresetKey: result.qualityPresetKey,
      kg: result.kg,
      remoteId: line.remoteId,
    );
  }

  Future<void> _save({
    required String qualityPresetKey,
    required double kg,
    String? remoteId,
  }) async {
    try {
      await _repo.upsertLine(
        providerRemoteId: widget.providerRemoteId,
        qualityPresetKey: qualityPresetKey,
        kg: kg,
        remoteId: remoteId,
        actorRemoteId: widget.actorRemoteId ?? widget.providerRemoteId,
      );
      if (!mounted) return;
      await _load();
    } on ArgumentError catch (e) {
      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text(e.message ?? 'Invalid inventory line')),
      );
    } catch (_) {
      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Could not save inventory line')),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Inventory'),
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: _loading ? null : _addLine,
        tooltip: 'Add line',
        child: const Icon(Icons.add),
      ),
      body: _buildBody(context),
    );
  }

  Widget _buildBody(BuildContext context) {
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
    if (_lines.isEmpty) {
      return Center(
        child: Padding(
          padding: const EdgeInsets.all(24),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Icon(
                Icons.inventory_2_outlined,
                size: 48,
                color: Theme.of(context).colorScheme.outline,
              ),
              const SizedBox(height: 16),
              Text(
                'No inventory yet',
                style: Theme.of(context).textTheme.titleMedium,
                textAlign: TextAlign.center,
              ),
              const SizedBox(height: 8),
              Text(
                'Add a line with kilograms and a quality preset.',
                style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                      color: Theme.of(context).colorScheme.onSurfaceVariant,
                    ),
                textAlign: TextAlign.center,
              ),
            ],
          ),
        ),
      );
    }

    return RefreshIndicator(
      onRefresh: _load,
      child: ListView.separated(
        padding: const EdgeInsets.fromLTRB(16, 8, 16, 88),
        itemCount: _lines.length,
        separatorBuilder: (context, index) => const Divider(height: 1),
        itemBuilder: (context, index) {
          final line = _lines[index];
          return _InventoryLineTile(
            line: line,
            onTap: () => _editLine(line),
          );
        },
      ),
    );
  }
}

class _InventoryLineTile extends StatelessWidget {
  const _InventoryLineTile({
    required this.line,
    required this.onTap,
  });

  final InventoryLine line;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final preset = QualityPresets.byKey(line.qualityPresetKey);
    final label = preset?.label ?? line.qualityPresetKey;
    final kgText = line.kg == line.kg.roundToDouble()
        ? '${line.kg.toInt()} kg'
        : '${line.kg} kg';

    return ListTile(
      contentPadding: EdgeInsets.zero,
      title: Text(label),
      subtitle: Text(kgText),
      trailing: const Icon(Icons.edit_outlined),
      onTap: onTap,
    );
  }
}
