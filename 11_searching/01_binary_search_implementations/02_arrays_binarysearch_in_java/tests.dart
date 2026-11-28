import 'package:dsa_practice/testing.dart';

// Constraints (no GfG practice page; standard): 0 <= n <= 10^6, arr sorted ascending, -10^9 <= arr[i], key <= 10^9.
// Like Java, when key occurs several times any of its indices is accepted.
final suite = Suite(
  seed: 110102,
  check: _valid,
  cases: (g) => [
    Case([<int>[10, 15, 20, 22, 35], 22]),
    Case([<int>[10, 15, 20, 22, 35], 40]),
    Case([<int>[10, 15, 20, 22, 35], 5]),
    Case([<int>[10, 15, 20, 22, 35], 17]),
    Case([<int>[10, 15, 20, 22, 35], 10]),
    Case([<int>[10, 15, 20, 22, 35], 35]),
    Case([<int>[], 7]),
    Case([<int>[7], 7]),
    Case([<int>[7], 3]),
    Case([<int>[7], 9]),
    Case([<int>[3, 3, 3, 3], 3]),
    Case([<int>[3, 3, 3, 3], 2]),
    Case([<int>[3, 3, 3, 3], 4]),
    Case([<int>[-5, -3, -3, 0, 2], -3]),
    Case([<int>[-5, -3, -3, 0, 2], -4]),
    Case([<int>[-1000000000, 0, 1000000000], 1000000000]),
    Case([<int>[-1000000000, 0, 1000000000], -1000000000]),
    for (var i = 0; i < 25; i++) Case([g.sortedInts(g.integer(0, 30), -15, 15), g.integer(-17, 17)]),
    for (var i = 0; i < 10; i++) Case([g.sortedInts(g.integer(1, 40), -1000000000, 1000000000), g.integer(-1000000000, 1000000000)]),
    Case([g.sortedInts(1000000, -1000000000, 1000000000), g.integer(-1000000000, 1000000000)], large: true),
    Case([g.sortedInts(1000000, 0, 10), 5], large: true),
    Case([g.sortedInts(1000000, 0, 1000000000), 1000000001], large: true),
  ],
);

bool _valid(List<Object?> args, Object? result) {
  final arr = args[0] as List<int>, key = args[1] as int;
  if (result is! int) return false;
  if (result >= 0) return result < arr.length && arr[result] == key;
  final ip = -result - 1;
  if (ip > arr.length) return false;
  if (ip > 0 && arr[ip - 1] >= key) return false;
  if (ip < arr.length && arr[ip] <= key) return false;
  return true;
}
