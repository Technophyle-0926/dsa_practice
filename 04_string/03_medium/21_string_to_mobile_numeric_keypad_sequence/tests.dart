import 'package:dsa_practice/testing.dart';

// Constraints (GfG practice, assumed): 1 <= |s| <= 1e5, characters 'A'-'Z' and ' '.
const _chars = 'ABCDEFGHIJKLMNOPQRSTUVWXYZ ';

final suite = Suite(
  seed: 40321,
  cases: (g) => [
    Case(['GFG']),
    Case(['HEY U']),
    Case(['A']),
    Case([' ']),
    Case(['   ']),
    Case(['ABCDEFGHIJKLMNOPQRSTUVWXYZ']),
    Case(['SZ']),
    Case(['GEEKSFORGEEKS']),
    Case([' HELLO WORLD ']),
    Case(['ZZZZ']),
    for (var i = 0; i < 25; i++) Case([g.str(g.integer(1, 30), _chars)]),
    Case([g.str(100000, _chars)], large: true),
    Case(['Z' * 100000], large: true),
    Case([g.str(100000, 'SZ ')], large: true),
  ],
);
