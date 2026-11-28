import 'package:dsa_practice/testing.dart';

// GfG constraints: 1 <= a1.length == a2.length <= 10^6, a1[i], a2[i] are 0 or 1.
final suite = Suite(
  seed: 50306,
  cases: (g) => [
    Case([<int>[0, 1, 0, 0, 0, 0], <int>[1, 0, 1, 0, 0, 1]]),
    Case([<int>[0, 1, 0, 1, 1, 1, 1], <int>[1, 1, 1, 1, 1, 0, 1]]),
    Case([<int>[0, 0, 0], <int>[1, 1, 1]]),
    Case([<int>[0], <int>[0]]),
    Case([<int>[1], <int>[0]]),
    Case([<int>[1, 1, 1], <int>[1, 1, 1]]),
    Case([<int>[1, 0], <int>[0, 1]]),
    for (var i = 0; i < 30; i++)
      (() {
        final n = g.integer(1, 40);
        return Case([g.ints(n, 0, 1), g.ints(n, 0, 1)]);
      })(),
    for (var i = 0; i < 5; i++)
      (() {
        final n = g.integer(1, 40);
        return Case([[for (var j = 0; j < n; j++) g.coin(0.8) ? 1 : 0], [for (var j = 0; j < n; j++) g.coin(0.2) ? 1 : 0]]);
      })(),
    Case([g.ints(1000000, 0, 1), g.ints(1000000, 0, 1)], large: true),
    Case([List<int>.filled(1000000, 1), [for (var j = 0; j < 1000000; j++) j.isEven ? 1 : 0]], large: true),
    Case([[for (var j = 0; j < 1000000; j++) g.coin(0.7) ? 1 : 0], [for (var j = 0; j < 1000000; j++) g.coin(0.3) ? 1 : 0]], large: true),
  ],
);
