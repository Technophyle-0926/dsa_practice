import 'package:dsa_practice/testing.dart';

// Constraints: 1 <= x <= 15 (statement), 1 <= y <= 10^5 (used). Elements must lie in 1..2^x - 1.
// Several answers are valid: the checker verifies length, range and the xor rule.
bool _valid(List<Object?> args, Object? result) {
  final x = args[0] as int, y = args[1] as int;
  if (result is! List<int>) return false;
  final best = y >= (1 << x) ? (1 << x) - 1 : (1 << (x - 1)) - 1;
  if (best == 0) return result.length == 1 && result[0] == -1;
  if (result.length != best) return false;
  final prefixes = <int>{0};
  var p = 0;
  for (final e in result) {
    if (e < 1 || e >= (1 << x)) return false;
    p ^= e;
    if (prefixes.contains(p) || prefixes.contains(p ^ y)) return false;
    prefixes.add(p);
  }
  return true;
}

final suite = Suite(
  seed: 170225,
  check: _valid,
  cases: (g) => [
    Case([3, 5]),
    Case([1, 1]),
    Case([1, 2]),
    Case([1, 100000]),
    Case([2, 1]),
    Case([2, 2]),
    Case([2, 3]),
    Case([2, 4]),
    Case([3, 7]),
    Case([3, 8]),
    Case([4, 15]),
    Case([7, 127]),
    Case([7, 128]),
    for (var i = 0; i < 25; i++) Case([g.integer(1, 7), g.integer(1, 300)]),
    Case([15, 5], large: true),
    Case([15, 32767], large: true),
    Case([15, 32768], large: true),
    Case([15, 100000], large: true),
  ],
);
