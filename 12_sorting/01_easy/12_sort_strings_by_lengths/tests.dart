import 'package:dsa_practice/testing.dart';

const _letters = 'abcdefghijklmnopqrstuvwxyzABCDEFGHIJKLMNOPQRSTUVWXYZ';

// Constraints: 1 <= n <= 1e5, 1 <= |arr[i]| <= 50, letters a-z / A-Z. Ties keep their original order.
final suite = Suite(
  seed: 120112,
  cases: (g) {
    List<String> words(int n, int maxLen) => [for (var i = 0; i < n; i++) g.str(g.integer(1, maxLen), _letters)];
    return [
      Case([<String>['GeeksforGeeks', 'I', 'from', 'am']]),
      Case([<String>['You', 'are', 'beautiful', 'looking']]),
      Case([<String>['a']]),
      Case([<String>['abc', 'xyz', 'def', 'ghi']]),
      Case([<String>['aaa', 'aaa', 'b', 'aaa']]),
      Case([<String>['abcd', 'abc', 'ab', 'a']]),
      Case([<String>['a', 'ab', 'abc', 'abcd']]),
      Case([<String>['zz', 'y', 'xx', 'w', 'vv', 'u']]),
      Case([<String>['B', 'a', 'A', 'b']]),
      for (var i = 0; i < 15; i++) Case([words(g.integer(1, 12), 4)]),
      for (var i = 0; i < 10; i++) Case([words(g.integer(33, 120), 3)]),
      for (var i = 0; i < 5; i++) Case([words(g.integer(1, 30), 50)]),
      Case([words(100000, 50)], large: true),
      Case([words(100000, 3)], large: true),
      Case([
        [for (var i = 0; i < 100000; i++) g.str(50 - i * 49 ~/ 99999, _letters)]
      ], large: true),
    ];
  },
);
