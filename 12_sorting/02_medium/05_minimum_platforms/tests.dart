import 'package:dsa_practice/testing.dart';

// GfG constraints: 1 <= n <= 5*10^4, 0000 <= arr[i] <= dep[i] <= 2359 (valid HHMM times).

int _hhmm(int minutes) => (minutes ~/ 60) * 100 + minutes % 60;

/// [n] trains with arrival/departure times (HHMM) inside [lo, hi] minutes of the day and stays up to [maxStay] minutes.
Case _trains(Gen g, int n, {int lo = 0, int hi = 1439, int maxStay = 1439, bool large = false}) {
  final arr = <int>[], dep = <int>[];
  for (var i = 0; i < n; i++) {
    final a = g.integer(lo, hi);
    final d = g.integer(a, (a + maxStay).clamp(a, hi));
    arr.add(_hhmm(a));
    dep.add(_hhmm(d));
  }
  return Case([arr, dep], large: large);
}

final suite = Suite(
  seed: 120205,
  cases: (g) => [
    Case([<int>[1000, 935, 1100], <int>[1200, 1240, 1130]]),
    Case([<int>[900, 1235, 1100], <int>[1000, 1240, 1200]]),
    Case([<int>[900, 940, 950, 1100, 1500, 1800], <int>[910, 1200, 1120, 1130, 1900, 2000]]),
    Case([<int>[900], <int>[900]]),
    Case([<int>[0], <int>[2359]]),
    Case([<int>[900, 1000], <int>[1000, 1100]]), // departure == arrival: 2 platforms
    Case([<int>[1000, 900], <int>[1100, 1000]]),
    Case([<int>[900, 1001], <int>[1000, 1100]]),
    Case([<int>[1200, 1200, 1200], <int>[1200, 1200, 1200]]),
    Case([<int>[0, 0, 0, 0], <int>[2359, 2359, 2359, 2359]]),
    Case([<int>[0, 100, 200, 300], <int>[59, 159, 259, 359]]),
    Case([<int>[2359, 0], <int>[2359, 2359]]),
    for (var i = 0; i < 15; i++) _trains(g, g.integer(1, 12), lo: 600, hi: 660, maxStay: 20),
    for (var i = 0; i < 15; i++) _trains(g, g.integer(1, 60)),
    for (var i = 0; i < 5; i++) _trains(g, g.integer(50, 200), maxStay: 30),
    _trains(g, 50000, large: true),
    _trains(g, 50000, maxStay: 15, large: true),
    Case([List<int>.filled(50000, 1200), List<int>.filled(50000, 1200)], large: true),
  ],
);
