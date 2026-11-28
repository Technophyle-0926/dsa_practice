import 'package:dsa_practice/testing.dart';

// Constraints used (GfG practice): 16-bit unsigned n, 1 <= n < 2^16, 1 <= d <= 10^5 (d may exceed 16).
final suite = Suite(
  seed: 170205,
  cases: (g) => [
    Case([28, 2]),
    Case([29, 2]),
    Case([11, 10]),
    Case([1, 1]),
    Case([1, 15]),
    Case([1, 16]),
    Case([65535, 7]),
    Case([32768, 1]),
    Case([32768, 17]),
    Case([12345, 32]),
    Case([12345, 100000]),
    Case([40000, 99999]),
    for (var i = 0; i < 25; i++) Case([g.integer(1, 65535), g.integer(1, 20)]),
    for (var i = 0; i < 8; i++) Case([g.integer(1, 65535), g.integer(1, 100000)]),
    Case([65535, 100000], large: true),
    Case([g.integer(1, 65535), 99999], large: true),
    Case([g.integer(1, 65535), g.integer(1, 100000)], large: true),
  ],
);
