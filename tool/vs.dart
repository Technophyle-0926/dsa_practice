// Compares you with another contributor on every tested problem you both pass.
//
// Usage:
//   dart run tool/vs.dart <user>          (./dsa vs <user>)
//
// Uses the results on your checkout (GitHub writes them after every merge; pull to refresh).
// Times under 1 ms count as 1 ms, so two times under 1 ms are a tie.
import 'dart:io';

import 'src/repo.dart';
import 'src/results.dart';
import 'src/stats.dart';

void main(List<String> args) {
  final me = requireUser();
  final problems = loadProblems();
  final standings = {for (final p in problems) p.path: ProblemStanding.of(p)};
  final users = {for (final st in standings.values) ...st.implemented}.toList()
    ..sort((a, b) => a.toLowerCase().compareTo(b.toLowerCase()));
  if (args.isEmpty || args.first.startsWith('-')) {
    stderr.writeln('Usage: $dsa vs <user>\nContributors: ${users.where((u) => u != me).join(', ')}');
    exit(64);
  }
  final other = users.where((u) => u.toLowerCase() == args.first.toLowerCase()).firstOrNull;
  if (other == null) {
    stderr.writeln('No contributor "${args.first}". Contributors: ${users.where((u) => u != me).join(', ')}');
    exit(66);
  }
  if (other == me) {
    stderr.writeln('That\'s you. Pick someone else: ${users.where((u) => u != me).join(', ')}');
    exit(64);
  }
  final h = headToHead(me, other, problems, standings);
  stdout.writeln('$me vs $other: ${h.problems.length} tested problem${h.problems.length == 1 ? '' : 's'} you both pass\n');
  if (h.problems.isEmpty) {
    stdout.writeln('Nothing to compare yet. Solve some of the same tested problems first.');
    return;
  }
  final byPath = {for (final p in problems) p.path: p};
  final rows = [
    for (final (path, a, b) in h.problems)
      [
        shortcut(byPath[path]!),
        byPath[path]!.title,
        formatMs(a),
        formatMs(b),
        switch (_cmp(a, b)) { < 0 => 'you (${ratio(a, b)})', > 0 => '$other (${ratio(a, b)})', _ => 'tie' },
      ],
  ];
  final header = ['Problem', '', 'You', other, 'Faster'];
  final widths = [for (var i = 0; i < header.length; i++) [header, ...rows].map((r) => r[i].length).reduce((x, y) => x > y ? x : y)];
  String line(List<String> r) => [for (var i = 0; i < r.length; i++) i == r.length - 1 ? r[i] : r[i].padRight(widths[i])].join('  ');
  stdout.writeln('  ${line(header)}');
  for (final r in rows) {
    stdout.writeln('  ${line(r)}');
  }
  stdout.writeln('\nYou win ${h.aWins}, $other wins ${h.bWins}, ${h.ties} tie${h.ties == 1 ? '' : 's'}.');
}

int _cmp(int a, int b) => a.clamp(timeFloorUs, 1 << 40).compareTo(b.clamp(timeFloorUs, 1 << 40));
