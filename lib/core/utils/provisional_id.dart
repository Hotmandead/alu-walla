import 'dart:math';

/// Provisional client ids until Supabase assigns / confirms remote UUIDs.
String newProvisionalId([String prefix = 'local']) {
  final now = DateTime.now().toUtc().microsecondsSinceEpoch;
  final rand = Random.secure().nextInt(1 << 32).toRadixString(16);
  return '${prefix}_${now}_$rand';
}
