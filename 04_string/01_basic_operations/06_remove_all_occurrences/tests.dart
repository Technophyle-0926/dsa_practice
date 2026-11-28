import 'package:dsa_practice/testing.dart';

// Constraints: 1 <= |s| <= 1e5, lowercase a-z; c is one lowercase letter (may be absent from s).
final suite = Suite(
  seed: 40106,
  cases: (g) => [
    Case(['geeksforgeeks', 'e']),
    Case(['geeksforgeeks', 'g']),
    Case(['geeksforgeeks', 'k']),
    Case(['geeksforgeeks', 'z']),
    Case(['a', 'a']),
    Case(['a', 'b']),
    Case(['aaaaa', 'a']),
    Case(['abababa', 'a']),
    Case(['abababa', 'b']),
    for (var i = 0; i < 30; i++) Case([g.str(g.integer(1, 40), 'abcde'), g.pick(['a', 'b', 'c', 'x'])]),
    Case([g.str(100000, 'ab'), 'a'], large: true),
    Case([g.str(100000), 'e'], large: true),
    Case([g.str(100000, 'z'), 'z'], large: true),
  ],
);
