/// Fixed platform quality preset catalog (DECISIONS P17 / B1).
///
/// Operator-defined once for v1 — not editable by provider or stall in-app.
/// Inventory lines and order pickers both use [QualityPreset.key].
class QualityPreset {
  const QualityPreset({
    required this.key,
    required this.label,
  });

  /// Stable machine key stored on inventory / orders (e.g. `high`).
  final String key;

  /// Human-facing label for UI pickers.
  final String label;
}

/// Locked v1 catalog — append only; do not rename keys once data exists.
abstract final class QualityPresets {
  static const high = QualityPreset(key: 'high', label: 'High');
  static const medium = QualityPreset(key: 'medium', label: 'Medium');
  static const typeB = QualityPreset(key: 'type_b', label: 'Type B');

  static const List<QualityPreset> all = [high, medium, typeB];

  static const Set<String> keys = {'high', 'medium', 'type_b'};

  static QualityPreset? byKey(String key) {
    for (final p in all) {
      if (p.key == key) return p;
    }
    return null;
  }

  static bool isValidKey(String key) => keys.contains(key);
}
