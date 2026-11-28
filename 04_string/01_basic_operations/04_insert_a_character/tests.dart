import 'package:dsa_practice/testing.dart';

const _letters = 'abcdefghijklmnopqrstuvwxyzABCDEFGHIJKLMNOPQRSTUVWXYZ';
const _chars = '${_letters}0123456789!@#\$%&*-_';

// Constraints: 0 <= |s| <= 1e5, English letters; c is one character (letter, digit or symbol);
// 0 <= pos <= |s| (pos = |s| appends).
final suite = Suite(
  seed: 40104,
  cases: (g) => [
    Case(['Geeks', 'A', 3]),
    Case(['HelloWorld', '!', 5]),
    Case(['Geeks', 'A', 0]),
    Case(['Geeks', 'A', 5]),
    Case(['', 'x', 0]),
    Case(['a', 'b', 0]),
    Case(['a', 'b', 1]),
    Case(['aaaa', 'a', 2]),
    for (var i = 0; i < 30; i++)
      () {
        final s = g.str(g.integer(0, 30), _letters);
        return Case([s, g.str(1, _chars), g.integer(0, s.length)]);
      }(),
    Case([g.str(100000, _letters), '#', 50000], large: true),
    Case([g.str(100000, _letters), 'Z', 0], large: true),
    Case([g.str(99999, _letters), '7', 99999], large: true),
  ],
);
