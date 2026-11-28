import 'package:dsa_practice/testing.dart';

// Constraints (GfG practice): 1 <= arr.length <= 10^5, 1 <= arr[i] <= 10^6;
// exactly one value occurs an odd number of times.
List<int> build(Gen g, int distinct, int maxCount, int hi) {
  final vals = g.distinctInts(distinct, 1, hi);
  final out = <int>[];
  for (var i = 0; i < vals.length; i++) {
    var c = 2 * g.integer(1, maxCount ~/ 2);
    if (i == 0) c = c - 1;
    for (var j = 0; j < c; j++) {
      out.add(vals[i]);
    }
  }
  return out..shuffle(g.r);
}

final suite = Suite(
  seed: 170106,
  cases: (g) => [
    Case([<int>[1, 2, 3, 2, 3, 1, 3]]),
    Case([<int>[5, 7, 2, 7, 5, 2, 5]]),
    Case([<int>[1]]),
    Case([<int>[1000000]]),
    Case([<int>[4, 4, 4]]),
    Case([<int>[9, 9, 9, 9, 9]]),
    Case([<int>[2, 2, 1]]),
    Case([<int>[1, 2, 2]]),
    Case([<int>[1000000, 1, 1000000]]),
    Case([<int>[3, 3, 3, 1, 1, 1, 1]]),
    for (var i = 0; i < 15; i++) Case([build(g, g.integer(1, 5), 6, 10)]),
    for (var i = 0; i < 15; i++) Case([build(g, g.integer(1, 20), 4, 1000000)]),
    Case([build(g, 50000, 2, 1000000)], large: true),
    Case([[for (var i = 0; i < 99999; i++) i < 50000 ? i + 1 : i - 49999]], large: true),
    Case([build(g, 1000, 100, 1000000)], large: true),
    Case([[for (var i = 0; i < 99999; i++) i.isEven ? 1000000 : 1]], large: true),
  ],
);
