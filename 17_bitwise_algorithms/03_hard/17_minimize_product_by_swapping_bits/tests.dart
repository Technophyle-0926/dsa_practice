import 'package:dsa_practice/testing.dart';

// No GfG practice page; article has no explicit limits. Used: 2 <= n <= 2^59 (~5.8 * 10^17), n a power of 2.
final suite = Suite(
  seed: 170317,
  cases: (g) => [
    Case([4]),
    Case([8]),
    Case([2]),
    Case([16]),
    Case([32]),
    for (var k = 6; k <= 20; k++) Case([1 << k]),
    Case([1 << 40], large: true),
    Case([1 << 59], large: true),
    Case([1 << 58], large: true),
    Case([1 << 57], large: true),
  ],
);
