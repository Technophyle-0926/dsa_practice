import 'package:dsa_practice/testing.dart';

// Constraints (no GfG practice page; standard): 0 <= n <= 10^6, list sorted ascending (descending when
// descending is true), -10^9 <= list[i], key <= 10^9. Like Java, when key occurs several times any of its
// indices is accepted. Insertion point = index of the first element that comes after key in the list's order.
final suite = Suite(
  seed: 110104,
  check: _valid,
  cases: (g) => [
    Case([<int>[1, 2, 3, 10, 20], 10, false]),
    Case([<int>[20, 10, 3, 2, 1], 10, true]),
    Case([<int>[1, 2, 3, 10, 20], 5, false]),
    Case([<int>[20, 10, 3, 2, 1], 5, true]),
    Case([<int>[1, 2, 3, 10, 20], 0, false]),
    Case([<int>[1, 2, 3, 10, 20], 25, false]),
    Case([<int>[20, 10, 3, 2, 1], 0, true]),
    Case([<int>[20, 10, 3, 2, 1], 25, true]),
    Case([<int>[20, 10, 3, 2, 1], 20, true]),
    Case([<int>[20, 10, 3, 2, 1], 1, true]),
    Case([<int>[], 7, false]),
    Case([<int>[], 7, true]),
    Case([<int>[7], 7, true]),
    Case([<int>[7], 3, true]),
    Case([<int>[7], 9, true]),
    Case([<int>[7], 3, false]),
    Case([<int>[3, 3, 3, 3], 3, false]),
    Case([<int>[3, 3, 3, 3], 3, true]),
    Case([<int>[3, 3, 3, 3], 2, true]),
    Case([<int>[3, 3, 3, 3], 4, true]),
    Case([<int>[2, 0, -3, -3, -5], -3, true]),
    Case([<int>[1000000000, 0, -1000000000], -1000000000, true]),
    for (var i = 0; i < 30; i++) _random(g, g.integer(0, 30), -15, 15, g.coin()),
    for (var i = 0; i < 10; i++) _random(g, g.integer(1, 40), -1000000000, 1000000000, g.coin()),
    Case([g.sortedInts(1000000, -1000000000, 1000000000), g.integer(-1000000000, 1000000000), false], large: true),
    Case([g.sortedInts(1000000, -1000000000, 1000000000).reversed.toList(), g.integer(-1000000000, 1000000000), true], large: true),
    Case([g.sortedInts(1000000, 0, 10).reversed.toList(), 5, true], large: true),
  ],
);

Case _random(Gen g, int n, int lo, int hi, bool desc) {
  final list = g.sortedInts(n, lo, hi);
  return Case([desc ? list.reversed.toList() : list, g.integer(lo - 2, hi + 2), desc]);
}

bool _valid(List<Object?> args, Object? result) {
  final list = args[0] as List<int>, key = args[1] as int, desc = args[2] as bool;
  int cmp(int a, int b) => desc ? b.compareTo(a) : a.compareTo(b);
  if (result is! int) return false;
  if (result >= 0) return result < list.length && list[result] == key;
  final ip = -result - 1;
  if (ip > list.length) return false;
  if (ip > 0 && cmp(list[ip - 1], key) >= 0) return false;
  if (ip < list.length && cmp(list[ip], key) <= 0) return false;
  return true;
}
