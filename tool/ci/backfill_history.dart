// One-off (maintainer): builds progress/history/<user>.json from git history for submissions made
// before history was recorded, and initialises progress/records.json. Commit the output.
//
// For every solution file, each first-parent commit on the current branch that changed it while it
// was finished becomes an event (kind "backfill"): the first one is the solve date, later ones are
// resubmits. Old results aren't in git in a usable form, so every event takes the user's CURRENT
// status and points; only the latest one carries the current time and memory (so personal bests start
// from today's times). Commits after the user's first recorded "submit" event for that problem are
// skipped (the merge job already recorded those).
//
// Idempotent: events already present (same problem and time) are not added again, and existing
// records are kept.
//
// Usage:
//   dart run tool/ci/backfill_history.dart            write the files
//   dart run tool/ci/backfill_history.dart --dry-run  only print what would be added
import 'dart:io';

import '../src/repo.dart';
import '../src/results.dart';
import '../src/stats.dart';

void main(List<String> args) {
  final dry = args.contains('--dry-run');
  final problems = loadProblems();
  final standings = {for (final p in problems) p.path: ProblemStanding.of(p)};
  final histories = loadAllHistory();
  final changedUsers = <String>{};
  var added = 0;

  for (final p in problems) {
    final dir = p.solutionsDir;
    if (!dir.existsSync()) continue;
    final ext = p.isConcept ? 'md' : 'dart';
    for (final f in dir.listSync().whereType<File>()) {
      final name = f.uri.pathSegments.last;
      if (!name.endsWith('.$ext') || name.startsWith('_')) continue;
      final user = name.substring(0, name.length - ext.length - 1);
      if (!validUser.hasMatch(user)) continue;
      final rel = '${p.path}/solutions/$name';
      final log = (git(['log', '--first-parent', '--reverse', '--format=%H %cI', '--', rel]).stdout as String)
          .split('\n')
          .where((l) => l.trim().isNotEmpty)
          .map((l) => l.split(' '));
      final commits = <(String, String)>[];
      for (final [sha, date] in log) {
        final shown = git(['show', '$sha:$rel'], check: false);
        if (shown.exitCode != 0) continue; // deleted in this commit
        final text = shown.stdout as String;
        final done = p.isConcept ? !text.contains(notesPlaceholder) : !text.contains('UnimplementedError');
        if (done) commits.add((sha, isoUtc(DateTime.parse(date))));
      }
      if (commits.isEmpty) continue;

      final events = histories.putIfAbsent(user, () => []);
      final firstSubmit = events.where((e) => e.problem == p.path && e.kind == 'submit').firstOrNull?.at;
      final st = standings[p.path]!;
      final current = eventFor(p, st, user, '', 'backfill');
      for (final (i, (_, at)) in commits.indexed) {
        if (firstSubmit != null && DateTime.parse(at).compareTo(DateTime.parse(firstSubmit)) >= 0) continue;
        if (events.any((e) => e.problem == p.path && e.at == at)) continue;
        final latest = i == commits.length - 1;
        // Finished back then but not now (placeholder put back): solved if untested, unknown if tested.
        final status = current!.status == 'unimplemented' ? (st.tested ? 'pending' : 'solved') : current.status;
        final e = SolveEvent(at, p.path, status, latest ? current.timeUs : null, latest ? current.memoryMb : null,
            current.points, 'backfill');
        events.add(e);
        changedUsers.add(user);
        added++;
        stdout.writeln('$user  $at  ${p.path}  ${e.status}${e.timeUs == null ? '' : ' ${formatMs(e.timeUs)}'}');
      }
    }
  }

  // Records: initialise problems that have passers but no record yet.
  final stored = loadRecords();
  final effective = effectiveRecords(standings, stored, histories);
  final newRecords = effective.keys.where((k) => !stored.containsKey(k)).toList();
  for (final k in newRecords) {
    stdout.writeln('Record  $k  ${effective[k]!.user} ${formatMs(effective[k]!.timeUs)}');
  }
  if (dry) {
    stdout.writeln('Dry run: $added event(s) and ${newRecords.length} record(s) would be added.');
    return;
  }
  for (final u in changedUsers) {
    saveHistory(u, histories[u]!);
  }
  if (newRecords.isNotEmpty || !File('${repoRoot.path}/$recordsFileName').existsSync()) {
    saveRecords({...stored, for (final k in newRecords) k: effective[k]!});
  }
  stdout.writeln('Added $added event(s) for ${changedUsers.length} user(s), ${newRecords.length} record(s).');
}
