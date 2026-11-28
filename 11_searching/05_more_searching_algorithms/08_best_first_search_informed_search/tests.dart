import 'package:dsa_practice/testing.dart';

// Constraints (no GfG practice page; chosen): undirected graph, nodes 0..V-1 each appearing in some edge,
// 2 <= V <= 10^5, 1 <= E <= 2*10^5, no self-loops or parallel edges, 1 <= w <= 10^9.
// Most generated graphs use distinct weights; the tie cases (weights 1..3) check the smaller-node-first rule.
final suite = Suite(
  seed: 110508,
  cases: (g) => [
    Case([0, 9, _example]),
    Case([0, 8, _example]),
    Case([0, 0, _example]),
    Case([0, 13, _example]),
    Case([5, 11, _example]),
    Case([0, 1, <List<int>>[[0, 1, 7]]]),
    Case([1, 0, <List<int>>[[0, 1, 7]]]),
    Case([0, 2, <List<int>>[[0, 1, 7], [2, 3, 1]]]),
    Case([0, 3, <List<int>>[[0, 1, 5], [1, 2, 1], [0, 2, 9], [2, 3, 2]]]),
    Case([0, 4, <List<int>>[[0, 1, 1], [1, 2, 2], [2, 3, 3], [3, 4, 4], [0, 4, 1000000000]]]),
    Case([0, 3, <List<int>>[[0, 2, 4], [0, 1, 4], [1, 3, 1], [2, 3, 1]]]),
    for (var i = 0; i < 2; i++) _tieGraph(g, g.integer(6, 12)),
    for (var i = 0; i < 25; i++) _graph(g, g.integer(2, 15), 1000, components: g.integer(1, 2)),
    for (var i = 0; i < 10; i++) _graph(g, g.integer(10, 60), 1000000000, components: g.integer(1, 3)),
    _graph(g, 100000, 1000000000, edges: 200000, large: true),
    _graph(g, 100000, 1000000000, edges: 200000, components: 2, unreachable: true, large: true),
    _graph(g, 100000, 1000000000, edges: 99999, large: true),
  ],
);

final _example = <List<int>>[
  [0, 1, 3], [0, 2, 6], [0, 3, 5], [1, 4, 9], [1, 5, 8], [2, 6, 12], [2, 7, 14],
  [3, 8, 7], [8, 9, 5], [8, 10, 6], [9, 11, 1], [9, 12, 10], [9, 13, 2],
];

/// Random forest on [v] nodes with [components] trees (each of at least 2 nodes), plus extra edges inside components up to [edges] in total.
Case _graph(Gen g, int v, int maxW, {int? edges, int components = 1, bool unreachable = false, bool large = false}) {
  if (components > v ~/ 2) components = v ~/ 2;
  final ids = g.permutation(v);
  final comp = List<int>.filled(v, 0);
  final members = [for (var c = 0; c < components; c++) <int>[]];
  final pairs = <int>{};
  final list = <List<int>>[];
  void add(int a, int b) {
    final key = a < b ? a * v + b : b * v + a;
    if (a == b || !pairs.add(key)) return;
    list.add(g.coin() ? [a, b] : [b, a]);
  }

  for (var i = 0; i < v; i++) {
    final node = ids[i];
    final c = i < 2 * components ? i % components : g.integer(0, components - 1);
    comp[node] = c;
    if (members[c].isNotEmpty) add(node, g.pick(members[c]));
    members[c].add(node);
  }
  final total = edges ?? list.length + g.integer(0, v);
  var tries = 0;
  while (list.length < total && tries++ < 20 * total) {
    final c = g.integer(0, components - 1);
    if (members[c].length < 2) continue;
    add(g.pick(members[c]), g.pick(members[c]));
  }
  final weights = g.distinctInts(list.length, 1, maxW < 4 * list.length ? 4 * list.length : maxW);
  for (var i = 0; i < list.length; i++) {
    list[i].add(weights[i]);
  }
  list.shuffle(g.r);
  final source = g.integer(0, v - 1);
  var target = g.integer(0, v - 1);
  if (unreachable) {
    while (comp[target] == comp[source]) {
      target = g.integer(0, v - 1);
    }
  }
  return Case([source, target, list], large: large);
}

/// Small connected graph on [v] nodes with weights in 1..3 (many ties), no parallel edges.
Case _tieGraph(Gen g, int v) {
  final ids = g.permutation(v);
  final pairs = <int>{};
  final list = <List<int>>[];
  void add(int a, int b) {
    final key = a < b ? a * v + b : b * v + a;
    if (a == b || !pairs.add(key)) return;
    list.add(g.coin() ? [a, b, g.integer(1, 3)] : [b, a, g.integer(1, 3)]);
  }

  for (var i = 1; i < v; i++) {
    add(ids[i], ids[g.integer(0, i - 1)]);
  }
  for (var k = 0; k < v; k++) {
    add(g.integer(0, v - 1), g.integer(0, v - 1));
  }
  list.shuffle(g.r);
  return Case([g.integer(0, v - 1), g.integer(0, v - 1), list]);
}
