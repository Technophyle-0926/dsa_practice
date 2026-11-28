import 'package:dsa_practice/testing.dart';

// Constraints (GfG): 1 <= |s| <= 10^5, s contains only '{' and '}'.

String _balanced(Gen g, int pairs) {
  final sb = StringBuffer();
  var open = 0, left = pairs;
  while (left > 0 || open > 0) {
    if (left > 0 && (open == 0 || g.coin())) {
      sb.write('{');
      open++;
      left--;
    } else {
      sb.write('}');
      open--;
    }
  }
  return sb.toString();
}

final suite = Suite(
  seed: 40409,
  cases: (g) => [
    Case(['}{{}}{{{']),
    Case(['{{']),
    Case(['{{}{{{}{{}}{{']),
    Case(['{']),
    Case(['}']),
    Case(['{}']),
    Case(['}{']),
    Case(['}}']),
    Case(['}}}}']),
    Case(['{{{{']),
    Case(['}}}{{{']),
    Case(['{{{}']),
    Case(['{}{}{}']),
    for (var i = 0; i < 20; i++) Case([g.str(g.integer(1, 14), '{}')]),
    for (var i = 0; i < 6; i++) Case([g.str(2 * g.integer(1, 7), '{}')]),
    for (var i = 0; i < 4; i++) Case([_balanced(g, g.integer(1, 7))]),
    Case([g.str(100000, '{}')], large: true),
    Case([g.str(99999, '{}')], large: true),
    Case(['${'}' * 50000}${'{' * 50000}'], large: true),
    Case([_balanced(g, 50000)], large: true),
  ],
);
