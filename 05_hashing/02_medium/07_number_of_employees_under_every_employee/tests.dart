import 'package:dsa_practice/testing.dart';

// Constraints chosen (no GfG practice page; standard): 1 <= arr.length <= 5*10^4, names are distinct
// non-empty strings, exactly one CEO (reports to himself), the hierarchy is a tree of depth <= 2000.

/// Rows [employee, manager] for a tree where node i's manager is parent(i) < i (node 0 is the CEO).
List<List<String>> _org(Gen g, int n, int Function(int i) parent, {bool letters = false}) {
  final names = <String>{};
  if (letters) {
    names.addAll(([for (var c = 0; c < 26; c++) String.fromCharCode(65 + c)]..shuffle(g.r)).take(n));
  }
  while (names.length < n) {
    names.add(g.str(g.integer(3, 8)));
  }
  final name = names.toList()..shuffle(g.r);
  final rows = [for (var i = 0; i < n; i++) <String>[name[i], name[i == 0 ? 0 : parent(i)]]]..shuffle(g.r);
  return rows;
}

final suite = Suite(
  seed: 50207,
  cases: (g) => [
    Case([
      <List<String>>[
        ['A', 'C'],
        ['B', 'C'],
        ['C', 'F'],
        ['D', 'E'],
        ['E', 'F'],
        ['F', 'F'],
      ]
    ]),
    Case([
      <List<String>>[
        ['A', 'A'],
      ]
    ]),
    Case([
      <List<String>>[
        ['A', 'B'],
        ['B', 'B'],
      ]
    ]),
    Case([
      <List<String>>[
        ['D', 'C'],
        ['C', 'B'],
        ['B', 'A'],
        ['A', 'A'],
      ]
    ]),
    Case([
      <List<String>>[
        ['X', 'Z'],
        ['Y', 'Z'],
        ['W', 'Z'],
        ['Z', 'Z'],
      ]
    ]),
    for (var i = 0; i < 20; i++) Case([_org(g, g.integer(1, 15), (i) => g.integer(0, i - 1), letters: true)]),
    for (var i = 0; i < 10; i++) Case([_org(g, g.integer(10, 60), (i) => g.integer(i ~/ 2, i - 1))]),
    Case([_org(g, 50000, (i) => g.integer(0, i - 1))], large: true),
    Case([_org(g, 50000, (i) => 0)], large: true),
    Case([_org(g, 50000, (i) => i < 2000 ? i - 1 : g.integer(0, 1999))], large: true),
  ],
);
