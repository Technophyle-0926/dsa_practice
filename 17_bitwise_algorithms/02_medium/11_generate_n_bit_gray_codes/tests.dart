import 'package:dsa_practice/testing.dart';

// Constraints (GfG practice): 1 <= n <= 16.
// Any valid Gray code is accepted: all 2^n distinct n-bit strings, starting with n zeros, where
// consecutive strings differ in exactly one bit (the last need not wrap around to the first).
bool _valid(List<Object?> args, Object? result) {
  final n = args[0] as int;
  if (result is! List) return false;
  if (result.length != 1 << n) return false;
  final seen = <String>{};
  String? prev;
  for (final c in result) {
    if (c is! String || c.length != n) return false;
    for (var i = 0; i < n; i++) {
      final ch = c.codeUnitAt(i);
      if (ch != 0x30 && ch != 0x31) return false;
    }
    if (!seen.add(c)) return false;
    if (prev == null) {
      if (c != '0' * n) return false;
    } else {
      var diff = 0;
      for (var i = 0; i < n; i++) {
        if (c.codeUnitAt(i) != prev.codeUnitAt(i)) diff++;
      }
      if (diff != 1) return false;
    }
    prev = c;
  }
  return true;
}

final suite = Suite(
  seed: 170211,
  check: _valid,
  cases: (g) => [
    Case([2]),
    Case([3]),
    Case([1]),
    for (var n = 4; n <= 10; n++) Case([n]),
    Case([15], large: true),
    Case([16], large: true),
  ],
);
