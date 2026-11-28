import 'package:dsa_practice/testing.dart';

// Constraints chosen (no GfG practice page): a, b are 32-bit signed ints, -2^31 <= a, b <= 2^31 - 1;
// overflow = the sum falls outside [-2^31, 2^31 - 1].
const int minI = -2147483648;
const int maxI = 2147483647;

final suite = Suite(
  seed: 170110,
  cases: (g) => [
    Case([1000000000, 1000000000]),
    Case([-2000000000, -500000000]),
    Case([-100, 100]),
    Case([0, 0]),
    Case([maxI, 0]),
    Case([maxI, 1]),
    Case([maxI, -1]),
    Case([minI, 0]),
    Case([minI, -1]),
    Case([minI, 1]),
    Case([maxI, minI]),
    Case([maxI, maxI]),
    Case([minI, minI]),
    Case([1073741824, 1073741823]),
    Case([1073741824, 1073741824]),
    Case([-1073741824, -1073741824]),
    Case([-1073741824, -1073741825]),
    Case([-1, 0]),
    for (var i = 0; i < 10; i++) Case([g.integer(-1000, 1000), g.integer(-1000, 1000)]),
    for (var i = 0; i < 20; i++) Case([g.integer(minI, maxI), g.integer(minI, maxI)]),
    Case([maxI, maxI], large: true),
    Case([minI, -1], large: true),
    Case([maxI - 5, 5], large: true),
  ],
);
