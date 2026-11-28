import 'package:dsa_practice/testing.dart';

// GfG constraints: 1 <= number of nodes <= 1000, 1 <= node value <= 1000.
// Trees are given in level order (null = no node). Answer: one root per duplicated shape, any order.

/// Random tree with [n] nodes in level order; [p] = chance that an open child slot gets a node.
List<int?> _tree(Gen g, int n, int maxVal, double p) {
  final out = <int?>[g.integer(1, maxVal)];
  var nodes = 1, open = 2;
  while (nodes < n) {
    open--;
    if (open == 0 || g.coin(p)) {
      out.add(g.integer(1, maxVal));
      nodes++;
      open += 2;
    } else {
      out.add(null);
    }
  }
  return out;
}

/// Path of [n] nodes where every node hangs to the left ([left]) or to the right.
List<int?> _chain(int n, int val, bool left) => <int?>[
      val,
      for (var i = 1; i < n; i++) ...(left ? <int?>[val, null] : <int?>[null, val]),
    ];

final suite = Suite(
  seed: 50313,
  unordered: true,
  cases: (g) => [
    Case([<int?>[3, 1, 1, 2, null, null, 2]]),
    Case([<int?>[1, 2, 3, 4, null, 2, 4, null, null, 4]]),
    Case([<int?>[5, 4, 6, 3, 4, null, null, null, null, 3, 6]]),
    Case([<int?>[1]]),
    Case([<int?>[1, 1]]),
    Case([<int?>[1, 1, 1]]),
    Case([<int?>[1, 2, 3]]),
    Case([<int?>[2, 1, 1]]),
    Case([<int?>[1, 2, 2, 3, null, null, 3]]),
    Case([<int?>[1, 2, 2, 3, null, 3]]),
    Case([_chain(6, 7, true)]),
    Case([_chain(5, 3, false)]),
    Case([<int?>[1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1]]),
    Case([<int?>[1000, 1000, 1000, null, 1000, 1000]]),
    for (var i = 0; i < 30; i++) Case([_tree(g, g.integer(1, 25), g.pick([1, 2, 3, 10]), g.pick([0.3, 0.6, 0.9]))]),
    Case([_tree(g, 1000, 2, 0.6)], large: true),
    Case([_tree(g, 1000, 1000, 0.5)], large: true),
    Case([_chain(1000, 1, true)], large: true),
    Case([_tree(g, 1000, 1, 0.95)], large: true),
  ],
);
