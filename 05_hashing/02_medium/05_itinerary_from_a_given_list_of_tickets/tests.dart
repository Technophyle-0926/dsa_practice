import 'package:dsa_practice/testing.dart';

// Constraints chosen (no GfG practice page; standard): 1 <= tickets.length <= 5*10^4, city names are
// distinct strings of letters and spaces, the route is a single non-cyclic path.

/// Tickets of a random route through [n] + 1 distinct cities, shuffled.
List<List<String>> _route(Gen g, int n, int nameLen) {
  final names = <String>{};
  while (names.length < n + 1) {
    final s = g.str(1, 'ABCDEFGHIJKLMNOPQRSTUVWXYZ') + g.str(g.integer(0, nameLen), 'abcdefghijklmnopqrstuvwxyz ');
    names.add(s);
  }
  final cities = names.toList()..shuffle(g.r);
  final t = [for (var i = 0; i < n; i++) <String>[cities[i], cities[i + 1]]]..shuffle(g.r);
  return t;
}

final suite = Suite(
  seed: 50205,
  cases: (g) => [
    Case([
      <List<String>>[
        ['Chennai', 'Bangalore'],
        ['Bombay', 'Delhi'],
        ['Goa', 'Chennai'],
        ['Delhi', 'Goa'],
      ]
    ]),
    Case([
      <List<String>>[
        ['New York', 'Chicago'],
        ['Denver', 'San Francisco'],
        ['Chicago', 'Denver'],
        ['San Francisco', 'Los Angeles'],
      ]
    ]),
    Case([
      <List<String>>[
        ['A', 'B'],
      ]
    ]),
    Case([
      <List<String>>[
        ['B', 'A'],
        ['A', 'C'],
      ]
    ]),
    Case([
      <List<String>>[
        ['C', 'D'],
        ['B', 'C'],
        ['A', 'B'],
      ]
    ]),
    for (var i = 0; i < 30; i++) Case([_route(g, g.integer(1, 15), 6)]),
    Case([_route(g, 50000, 10)], large: true),
    Case([_route(g, 50000, 3)], large: true),
  ],
);
