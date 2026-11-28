import 'package:dsa_practice/testing.dart';

// Constraints (no GfG practice page; standard): 1 <= n <= 10^5 words, each 1..10 lowercase letters a-z.
// Output order is fixed by the note (groups by first appearance, words in input order).

final suite = Suite(
  seed: 50217,
  cases: (g) => [
    Case([
      <String>['may', 'student', 'students', 'dog', 'studentssess', 'god', 'cat', 'act', 'tab', 'bat', 'flow',
        'wolf', 'lambs', 'amy', 'yam', 'balms', 'looped', 'poodle'],
    ]),
    Case([<String>['a']]),
    Case([<String>['abc', 'def', 'ghi']]),
    Case([<String>['aaa', 'a', 'aa']]),
    Case([<String>['ab', 'ba', 'ab', 'aab', 'bba']]),
    Case([<String>['abc', 'ab', 'abcd', 'cba', 'ba', 'dcba']]),
    Case([<String>['z', 'y', 'zy', 'yz', 'zzz', 'yyy']]),
    for (var i = 0; i < 12; i++)
      Case([List<String>.generate(g.integer(1, 10), (_) => g.str(g.integer(1, 4), 'abc'))]),
    for (var i = 0; i < 12; i++)
      Case([List<String>.generate(g.integer(5, 60), (_) => g.str(g.integer(1, 8), 'abcdef'))]),
    for (var i = 0; i < 6; i++)
      Case([List<String>.generate(g.integer(5, 40), (_) => g.str(g.integer(1, 10)))]),
    Case([List<String>.generate(100000, (_) => g.str(g.integer(1, 10)))], large: true),
    Case([List<String>.generate(100000, (_) => g.str(g.integer(1, 10), 'abcdefgh'))], large: true),
    Case([List<String>.generate(100000, (_) => g.str(10, 'abcdefghijklmn'))], large: true),
  ],
);
