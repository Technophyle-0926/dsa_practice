import 'package:dsa_practice/testing.dart';

// Constraints (article gives none; used): 1 <= n <= 10^6. Non-zero submasks in descending order (note).
final suite = Suite(
  seed: 170223,
  cases: (g) => [
    Case([5]),
    Case([25]),
    Case([1]),
    Case([2]),
    Case([3]),
    Case([7]),
    Case([1 << 19]),
    Case([1000000]),
    for (var i = 0; i < 15; i++) Case([g.integer(1, 200)]),
    for (var i = 0; i < 15; i++) Case([g.integer(1, 1000000)]),
    Case([524287], large: true),
    Case([786431], large: true),
    Case([1000000], large: true),
  ],
);
