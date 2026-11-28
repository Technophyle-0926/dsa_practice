import 'package:dsa_practice/testing.dart';

// Constraints: 1 <= |s| <= 10^5, s consists of '0' and '1'.
final suite = Suite(
  seed: 40203,
  cases: (g) => [
    Case(['00100101']),
    Case(['1001']),
    Case(['111']),
    Case(['0']),
    Case(['1']),
    Case(['11']),
    Case(['10']),
    Case(['01']),
    Case(['0000000']),
    Case(['1111111111']),
    Case(['1000000001']),
    for (var i = 0; i < 30; i++) Case([g.str(g.integer(1, 40), g.pick(['01', '001', '011']))]),
    Case([g.str(100000, '01')], large: true),
    Case(['1' * 100000], large: true),
    Case([g.str(100000, '0000000001')], large: true),
  ],
);
