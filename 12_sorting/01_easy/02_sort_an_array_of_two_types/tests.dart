import 'package:dsa_practice/testing.dart';

// Constraints (GfG Segregate 0s and 1s): 1 <= arr.length <= 1e6, arr[i] in {0, 1}.
final suite = Suite(
  seed: 120102,
  cases: (g) => [
    Case([<int>[0, 1, 0, 1, 0, 0, 1, 1, 1, 0]]),
    Case([<int>[1, 0, 1, 1, 1, 1, 1, 0, 0, 0]]),
    Case([<int>[0]]),
    Case([<int>[1]]),
    Case([<int>[0, 0, 0]]),
    Case([<int>[1, 1, 1]]),
    Case([<int>[1, 0]]),
    Case([<int>[0, 1]]),
    Case([<int>[1, 1, 0, 0]]),
    for (var i = 0; i < 25; i++) Case([g.ints(g.integer(1, 40), 0, 1)]),
    Case([g.ints(1000000, 0, 1)], large: true),
    Case([List<int>.generate(1000000, (i) => i < 500000 ? 1 : 0)], large: true),
    Case([List<int>.generate(1000000, (i) => i.isEven ? 1 : 0)], large: true),
  ],
);
