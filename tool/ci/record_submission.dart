// CI (trusted merge job), after apply_results.dart: appends one history event per problem the
// submission changed (progress/history/<user>.json) and updates the record holders of those problems
// (progress/records.json). Only the merge job runs this; Retest never does, so retests add no history
// and never change record holders. Never runs contributor code: it only reads the git diff, the
// solution files' text and the freshly applied results.json files.
//
// Usage:
//   dart run tool/ci/record_submission.dart <user> <base sha> <head sha>
import 'dart:io';

import '../src/repo.dart';
import '../src/results.dart';
import '../src/stats.dart';

void main(List<String> args) {
  if (args.length != 3) {
    stderr.writeln('Usage: dart run tool/ci/record_submission.dart <user> <base sha> <head sha>');
    exit(64);
  }
  final [user, base, head] = args;
  if (!validUser.hasMatch(user)) {
    stderr.writeln('Invalid user "$user".');
    exit(64);
  }
  final diff = git(['diff', '--name-only', base, head]).stdout as String;
  final pattern = RegExp('^(\\d\\d_[^/]+/\\d\\d_[^/]+/\\d\\d_[^/]+)/solutions/${RegExp.escape(user)}\\.(dart|md)\$');
  final changed = {
    for (final f in diff.split('\n'))
      if (pattern.firstMatch(f) case final m?) m[1]!,
  };
  final all = loadProblems();
  final at = isoUtc(now());
  final histories = loadAllHistory();
  final events = histories.putIfAbsent(user, () => []);
  final stored = loadRecords();
  var added = 0;
  for (final p in all.where((p) => changed.contains(p.path))) {
    final st = ProblemStanding.of(p);
    final e = eventFor(p, st, user, at, 'submit');
    if (e == null) continue; // file deleted
    events.add(e);
    added++;
    stdout.writeln('History: ${p.path} → ${e.status}${e.timeUs == null ? '' : ' ${formatMs(e.timeUs)}'}');
    if (!st.tested) continue;
    final before = stored[p.path];
    final after = updateRecord(before, st, user, at, histories);
    if (after == null) {
      stored.remove(p.path);
    } else {
      stored[p.path] = after;
      if (before?.user != after.user) stdout.writeln('Record: ${p.path} → ${after.user} ${formatMs(after.timeUs)}');
    }
  }
  if (added > 0) saveHistory(user, events);
  saveRecords(stored);
  stdout.writeln('$added history event(s) for $user.');
}
