import 'package:dsa_practice/testing.dart';

// Constraints (no GfG practice page; standard): 1 <= n <= 10^6, arr unsorted, -10^9 <= arr[i], key <= 10^9.
// When key occurs several times, any of its indices is accepted.
final suite = Suite(
  seed: 110501,
  check: _valid,
  cases: (g) => [
    Case([<int>[10, 20, 180, 30, 60, 50, 110, 100, 70], 180]),
    Case([<int>[10, 20, 180, 30, 60, 50, 110, 100, 70], 70]),
    Case([<int>[10, 20, 180, 30, 60, 50, 110, 100, 70], 10]),
    Case([<int>[10, 20, 180, 30, 60, 50, 110, 100, 70], 25]),
    Case([<int>[7], 7]),
    Case([<int>[7], 3]),
    Case([<int>[5, 7], 7]),
    Case([<int>[5, 7], 5]),
    Case([<int>[5, 7], 6]),
    Case([<int>[3, 3, 3, 3], 3]),
    Case([<int>[3, 3, 3, 3], 4]),
    Case([<int>[4, -2, 9, -2, 4], -2]),
    Case([<int>[4, -2, 9, -2, 4], 4]),
    Case([<int>[1, 2, 3, 2, 1], 1]),
    Case([<int>[-1000000000, 1000000000, 0], 1000000000]),
    Case([<int>[-1000000000, 1000000000, 0], -1000000000]),
    for (var i = 0; i < 20; i++) _random(g, g.integer(1, 30), 20),
    for (var i = 0; i < 15; i++) _random(g, g.integer(1, 40), 1000000000),
    _random(g, 1000000, 1000000000, large: true, present: false),
    Case([[...g.ints(999999, -1000000000, 999999999)], 1000000000], large: true),
    Case([[...g.ints(999999, -1000000000, 999999999), 1000000000], 1000000000], large: true),
  ],
);

Case _random(Gen g, int n, int m, {bool large = false, bool? present}) {
  final arr = g.ints(n, -m, m);
  final key = (present ?? g.coin()) ? g.pick(arr) : g.integer(-m, m);
  return Case([arr, key], large: large);
}

bool _valid(List<Object?> args, Object? result) {
  final arr = args[0] as List<int>, key = args[1] as int;
  if (result is! int) return false;
  if (result == -1) return !arr.contains(key);
  return result >= 0 && result < arr.length && arr[result] == key;
}
