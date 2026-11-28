import 'package:dsa_practice/testing.dart';

// Constraints: 1 <= |s| <= 1e5, lowercase a-z; ch is one lowercase letter.
final suite = Suite(
  seed: 40103,
  cases: (g) => [
    Case(['geeksforgeeks', 'k']),
    Case(['geeksforgeeks', 'z']),
    Case(['a', 'a']),
    Case(['a', 'b']),
    Case(['aaaa', 'a']),
    Case(['abcde', 'e']),
    Case(['abcabc', 'c']),
    for (var i = 0; i < 30; i++) Case([g.str(g.integer(1, 40), 'abcdefgh'), g.pick(['a', 'b', 'c', 'd', 'e', 'f', 'g', 'h', 'z'])]),
    Case([g.str(100000, 'abcdefghijklmnopqrstuvwxy'), 'z'], large: true),
    Case(['${g.str(99999, 'abcdefghijklmnopqrstuvwxy')}z', 'z'], large: true),
    Case([g.str(100000), 'q'], large: true),
  ],
);
