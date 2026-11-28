// Solve history and everything derived from it: personal bests, streaks, badges, head-to-head,
// records, points over time, the problem of the week.
//
// State (all under progress/, written only by the bots):
//   history/<user>.json  append-only list of events, one per problem per merged submission
//                        (tool/ci/record_submission.dart; older ones from tool/ci/backfill_history.dart)
//   records.json         record holder per tested problem (merge job; see [updateRecord])
//   weekly.json          problem of the week: current pick + archive (tool/ci/weekly.dart)
// Everything else is recomputed from these and the current results.json files on every run.
//
// Day boundaries are IST (UTC+5:30, no DST). DSA_NOW=<ISO date-time> overrides "now" (for tests).
import 'dart:convert';
import 'dart:io';
import 'dart:math';

import 'repo.dart';
import 'results.dart';

const historyDirName = 'progress/history';
const recordsFileName = 'progress/records.json';
const weeklyFileName = 'progress/weekly.json';
const weeklyDirName = 'weekly';

// ---------------------------------------------------------------------------
// Time (IST days, ISO weeks)
// ---------------------------------------------------------------------------

const istOffset = Duration(hours: 5, minutes: 30);

/// Current time in UTC; the DSA_NOW environment variable overrides it.
DateTime now() {
  final o = Platform.environment['DSA_NOW'];
  return (o == null || o.isEmpty ? DateTime.now() : DateTime.parse(o)).toUtc();
}

/// `2026-11-28T07:22:58Z`
String isoUtc(DateTime t) => '${t.toUtc().toIso8601String().split('.').first}Z';

String _2(int n) => n.toString().padLeft(2, '0');
String _ymd(DateTime d) => '${d.year.toString().padLeft(4, '0')}-${_2(d.month)}-${_2(d.day)}';
DateTime _date(String ymd) => DateTime.parse('${ymd}T00:00:00Z');

/// IST calendar day of an instant, `YYYY-MM-DD`.
String istDay(DateTime t) => _ymd(t.toUtc().add(istOffset));

String addDays(String ymd, int n) => _ymd(_date(ymd).add(Duration(days: n)));

/// UTC instant at which the IST day [ymd] starts.
DateTime istStart(String ymd) => _date(ymd).subtract(istOffset);

/// ISO week of an IST day, `2026-W48`.
String isoWeek(String ymd) {
  final d = _date(ymd);
  final thursday = d.add(Duration(days: DateTime.thursday - d.weekday));
  final week = thursday.difference(DateTime.utc(thursday.year)).inDays ~/ 7 + 1;
  return '${thursday.year}-W${_2(week)}';
}

/// Monday (IST day) of an ISO week like `2026-W48`.
String weekMonday(String week) {
  final y = int.parse(week.substring(0, 4));
  final w = int.parse(week.substring(6));
  final jan4 = DateTime.utc(y, 1, 4);
  return _ymd(jan4.subtract(Duration(days: jan4.weekday - 1)).add(Duration(days: 7 * (w - 1))));
}

String previousWeek(String week) => isoWeek(addDays(weekMonday(week), -1));

/// [start, end) of an ISO week as UTC instants.
(DateTime, DateTime) weekRange(String week) {
  final mon = weekMonday(week);
  return (istStart(mon), istStart(addDays(mon, 7)));
}

/// `23–29 Nov 2026`
String weekLabel(String week) {
  const months = ['Jan', 'Feb', 'Mar', 'Apr', 'May', 'Jun', 'Jul', 'Aug', 'Sep', 'Oct', 'Nov', 'Dec'];
  final a = _date(weekMonday(week));
  final b = a.add(const Duration(days: 6));
  return a.month == b.month
      ? '${a.day}–${b.day} ${months[b.month - 1]} ${b.year}'
      : '${a.day} ${months[a.month - 1]}${a.year == b.year ? '' : ' ${a.year}'} – ${b.day} ${months[b.month - 1]} ${b.year}';
}

// ---------------------------------------------------------------------------
// History
// ---------------------------------------------------------------------------

class SolveEvent {
  final String at; // ISO UTC
  final String problem;
  final String status; // a result status, or "solved" / "unimplemented" for problems without tests
  final int? timeUs;
  final num? memoryMb;
  final num? points;
  final String kind; // submit | backfill

  SolveEvent(this.at, this.problem, this.status, this.timeUs, this.memoryMb, this.points, this.kind);

  DateTime get time => DateTime.parse(at);

  /// Passing (tested) or done (untested / reading item).
  bool get isSolve => status == 'pass' || status == 'solved';

  factory SolveEvent.fromJson(Map<String, Object?> j) => SolveEvent(
        j['at'] as String,
        j['problem'] as String,
        j['status'] as String,
        (j['timeUs'] as num?)?.toInt(),
        j['memoryMb'] as num?,
        j['points'] as num?,
        (j['kind'] as String?) ?? 'submit',
      );

  Map<String, Object?> toJson() => {
        'at': at,
        'problem': problem,
        'status': status,
        'timeUs': timeUs,
        'memoryMb': memoryMb,
        'points': points == null ? null : double.parse(points!.toStringAsFixed(2)),
        'kind': kind,
      };
}

File historyFile(String user) => File('${repoRoot.path}/$historyDirName/$user.json');

/// Events of one user, oldest first.
List<SolveEvent> loadHistory(String user) {
  final f = historyFile(user);
  if (!f.existsSync()) return [];
  try {
    final list = (jsonDecode(f.readAsStringSync()) as List).cast<Map>();
    final events = [for (final e in list) SolveEvent.fromJson(e.cast<String, Object?>())];
    return _sorted(events);
  } catch (e) {
    stderr.writeln('Warning: could not read ${f.path}: $e');
    return [];
  }
}

List<SolveEvent> _sorted(List<SolveEvent> events) {
  final indexed = events.indexed.toList()
    ..sort((a, b) {
      final c = a.$2.time.compareTo(b.$2.time);
      return c != 0 ? c : a.$1.compareTo(b.$1);
    });
  return [for (final e in indexed) e.$2];
}

/// Every user's history (users with a history file).
Map<String, List<SolveEvent>> loadAllHistory() {
  final dir = Directory('${repoRoot.path}/$historyDirName');
  if (!dir.existsSync()) return {};
  final out = <String, List<SolveEvent>>{};
  for (final f in dir.listSync().whereType<File>()) {
    final name = f.uri.pathSegments.last;
    if (!name.endsWith('.json')) continue;
    final user = name.substring(0, name.length - 5);
    out[user] = loadHistory(user);
  }
  return out;
}

/// Writes [events] as the user's whole history (one event per line, so diffs stay readable).
void saveHistory(String user, List<SolveEvent> events) {
  final f = historyFile(user)..parent.createSync(recursive: true);
  final lines = _sorted(events).map((e) => '  ${jsonEncode(e.toJson())}').join(',\n');
  f.writeAsStringSync(events.isEmpty ? '[]\n' : '[\n$lines\n]\n');
}

/// Event for [user]'s current state of [p] (after results were applied), or null if there is no
/// finished solution file.
SolveEvent? eventFor(Problem p, ProblemStanding st, String user, String at, String kind) {
  final file = p.solutionFile(user);
  if (!file.existsSync()) return null;
  if (!st.implemented.contains(user)) return SolveEvent(at, p.path, 'unimplemented', null, null, null, kind);
  if (!st.tested) return SolveEvent(at, p.path, 'solved', null, null, null, kind);
  final r = st.results[user];
  if (r == null) return SolveEvent(at, p.path, 'pending', null, null, null, kind);
  final pass = r['status'] == 'pass';
  return SolveEvent(at, p.path, r['status'] as String, pass ? (r['timeUs'] as num?)?.toInt() : null,
      pass ? r['memoryMb'] as num? : null, st.points[user] ?? 0, kind);
}

// ---------------------------------------------------------------------------
// Records
// ---------------------------------------------------------------------------

class RecordHolder {
  final String user;
  final int timeUs;
  final String at; // when this user became the holder
  RecordHolder(this.user, this.timeUs, this.at);
  Map<String, Object?> toJson() => {'user': user, 'timeUs': timeUs, 'at': at};
}

Map<String, RecordHolder> loadRecords() {
  final f = File('${repoRoot.path}/$recordsFileName');
  if (!f.existsSync()) return {};
  try {
    final m = (jsonDecode(f.readAsStringSync()) as Map).cast<String, Object?>();
    return {
      for (final e in m.entries)
        e.key: RecordHolder((e.value as Map)['user'] as String, ((e.value as Map)['timeUs'] as num).toInt(),
            (e.value as Map)['at'] as String),
    };
  } catch (e) {
    stderr.writeln('Warning: could not read $recordsFileName: $e');
    return {};
  }
}

void saveRecords(Map<String, RecordHolder> records) {
  final keys = records.keys.toList()..sort();
  final f = File('${repoRoot.path}/$recordsFileName')..parent.createSync(recursive: true);
  f.writeAsStringSync('${const JsonEncoder.withIndent('  ').convert({for (final k in keys) k: records[k]!.toJson()})}\n');
}

int _floored(num us) => us.toInt().clamp(timeFloorUs, 1 << 40);

/// A submission takes the record only when it is at least this much faster (after the 1 ms floor).
const recordMargin = 0.95;

int? passTime(ProblemStanding st, String user) =>
    st.solvedBy(user) ? (st.results[user]?['timeUs'] as num?)?.toInt() : null;

/// Fastest current passer: lowest floored time, then whoever solved it first, then name.
String? fastestPasser(ProblemStanding st, Map<String, List<SolveEvent>> histories) {
  final passing = st.solvers.where((u) => passTime(st, u) != null).toList();
  if (passing.isEmpty) return null;
  String first(String u) =>
      histories[u]?.where((e) => e.problem == st.problem.path && e.isSolve).firstOrNull?.at ?? '9999';
  passing.sort((a, b) {
    var c = _floored(passTime(st, a)!).compareTo(_floored(passTime(st, b)!));
    if (c == 0) c = first(a).compareTo(first(b));
    return c != 0 ? c : a.toLowerCase().compareTo(b.toLowerCase());
  });
  return passing.first;
}

/// Record rule, applied by the merge job after a real submission by [submitter] on one problem:
/// - no holder yet, or the holder no longer passes: the fastest current passer becomes the holder;
/// - the holder's time follows their current (freshly re-measured) time;
/// - the submitter takes the record only if ≥5% faster than the holder (both floored at 1 ms).
/// Retests never call this, so they never change holders. Returns null when nobody passes.
RecordHolder? updateRecord(RecordHolder? current, ProblemStanding st, String submitter, String at,
    Map<String, List<SolveEvent>> histories) {
  var holder = current;
  if (holder == null || passTime(st, holder.user) == null) {
    final u = fastestPasser(st, histories);
    holder = u == null ? null : RecordHolder(u, passTime(st, u)!, at);
  } else {
    holder = RecordHolder(holder.user, passTime(st, holder.user)!, holder.at);
  }
  if (holder == null) return null;
  final mine = passTime(st, submitter);
  if (submitter != holder.user && mine != null && _floored(mine) <= recordMargin * _floored(holder.timeUs)) {
    holder = RecordHolder(submitter, mine, at);
  }
  return holder;
}

/// Stored records for tested problems, plus (not stored) the fastest current passer where a problem
/// has passers but no record yet, e.g. right after it got tests.
Map<String, RecordHolder> effectiveRecords(Map<String, ProblemStanding> standings, Map<String, RecordHolder> stored,
    Map<String, List<SolveEvent>> histories) {
  final out = <String, RecordHolder>{};
  for (final st in standings.values.where((s) => s.tested)) {
    final r = stored[st.problem.path];
    if (r != null) {
      out[st.problem.path] = r;
      continue;
    }
    final u = fastestPasser(st, histories);
    if (u == null) continue;
    final at = histories[u]?.where((e) => e.problem == st.problem.path && e.isSolve).firstOrNull?.at ??
        (st.results[u]?['tested'] as String?) ??
        isoUtc(now());
    out[st.problem.path] = RecordHolder(u, passTime(st, u)!, at);
  }
  return out;
}

// ---------------------------------------------------------------------------
// Problem of the week
// ---------------------------------------------------------------------------

class WeeklyPick {
  final String week;
  final String path;
  final String title;
  WeeklyPick(this.week, this.path, this.title);
  Map<String, Object?> toJson() => {'week': week, 'path': path, 'title': title};
  factory WeeklyPick.fromJson(Map j) => WeeklyPick(j['week'] as String, j['path'] as String, j['title'] as String);
}

class WeeklyState {
  WeeklyPick? current;
  final List<WeeklyPick> archive; // newest first, excludes current
  WeeklyState(this.current, this.archive);

  List<WeeklyPick> get all => [if (current != null) current!, ...archive];

  static WeeklyState load() {
    final f = File('${repoRoot.path}/$weeklyFileName');
    if (!f.existsSync()) return WeeklyState(null, []);
    try {
      final j = jsonDecode(f.readAsStringSync()) as Map;
      return WeeklyState(j['current'] == null ? null : WeeklyPick.fromJson(j['current'] as Map),
          [for (final a in (j['archive'] as List? ?? [])) WeeklyPick.fromJson(a as Map)]);
    } catch (e) {
      stderr.writeln('Warning: could not read $weeklyFileName: $e');
      return WeeklyState(null, []);
    }
  }

  void save() {
    final f = File('${repoRoot.path}/$weeklyFileName')..parent.createSync(recursive: true);
    f.writeAsStringSync('${const JsonEncoder.withIndent('  ').convert({
          'current': current?.toJson(),
          'archive': [for (final a in archive) a.toJson()],
        })}\n');
  }
}

/// Reproducible pick for [week]: a tested problem nobody passes (seeded by the week), otherwise one
/// of the least-solved tested problems.
Problem? pickOfWeek(String week, List<Problem> problems, Map<String, ProblemStanding> standings) {
  final tested = problems.where((p) => standings[p.path]!.tested).toList();
  if (tested.isEmpty) return null;
  final seed = int.parse(week.substring(0, 4)) * 100 + int.parse(week.substring(6));
  final rnd = Random(seed);
  final unsolved = tested.where((p) => standings[p.path]!.solvers.isEmpty).toList();
  if (unsolved.isNotEmpty) return unsolved[rnd.nextInt(unsolved.length)];
  final fewest = tested.map((p) => standings[p.path]!.solvers.length).reduce(min);
  final least = tested.where((p) => standings[p.path]!.solvers.length == fewest).toList();
  return least[rnd.nextInt(least.length)];
}

// ---------------------------------------------------------------------------
// Per-user derived stats
// ---------------------------------------------------------------------------

class Badge {
  final String id;
  final String name;
  final String earnedAt; // IST day
  Badge(this.id, this.name, this.earnedAt);
  Map<String, Object?> toJson() => {'id': id, 'name': name, 'earnedAt': earnedAt};
}

class PersonalBest {
  final String path;
  final int bestUs;
  final String bestAt;
  final int? currentUs; // null when not passing now
  PersonalBest(this.path, this.bestUs, this.bestAt, this.currentUs);

  /// Current time is >5% worse than the best (after the 1 ms floor), or it doesn't pass any more.
  bool get slowerNow => currentUs == null || _floored(currentUs!) * recordMargin > _floored(bestUs);
}

/// Day runs: longest, current (alive if the last day is [today] or the day before), and the day each
/// length in [milestones] was first reached.
(int, int, Map<int, String>) streaks(Iterable<String> days, String today, {List<int> milestones = const [7, 30]}) {
  final sorted = days.toSet().toList()..sort();
  var longest = 0, run = 0;
  String? prev;
  final reached = <int, String>{};
  for (final d in sorted) {
    run = prev != null && addDays(prev, 1) == d ? run + 1 : 1;
    longest = max(longest, run);
    for (final m in milestones) {
      if (run >= m) reached.putIfAbsent(m, () => d);
    }
    prev = d;
  }
  final current = prev != null && (prev == today || addDays(prev, 1) == today) ? run : 0;
  return (current, longest, reached);
}

class UserStats {
  final String user;
  final List<SolveEvent> events;

  /// First solve (first pass ever / done) per problem.
  final Map<String, SolveEvent> firstSolves;

  /// New solves per IST day.
  final Map<String, int> solveDays;
  final int currentStreak;
  final int longestStreak;
  final List<Badge> badges;
  final List<PersonalBest> personalBests;

  UserStats._(this.user, this.events, this.firstSolves, this.solveDays, this.currentStreak, this.longestStreak,
      this.badges, this.personalBests);

  factory UserStats.of(String user, List<SolveEvent> events, List<Problem> problems,
      Map<String, ProblemStanding> standings, Map<String, RecordHolder> records, WeeklyState weekly, DateTime at) {
    final firstSolves = <String, SolveEvent>{};
    for (final e in events) {
      if (e.isSolve) firstSolves.putIfAbsent(e.problem, () => e);
    }
    final solveDays = <String, int>{};
    for (final e in firstSolves.values) {
      solveDays.update(istDay(e.time), (n) => n + 1, ifAbsent: () => 1);
    }
    final (current, longest, reached) = streaks(solveDays.keys, istDay(at));

    final badges = <Badge>[];
    final solveOrder = firstSolves.values.toList()..sort((a, b) => a.time.compareTo(b.time));
    if (solveOrder.isNotEmpty) badges.add(Badge('first_solve', 'First solve', istDay(solveOrder.first.time)));
    for (final n in [10, 50, 100, 250]) {
      if (solveOrder.length >= n) badges.add(Badge('solved_$n', '$n solved', istDay(solveOrder[n - 1].time)));
    }
    final byCat = <String, List<Problem>>{};
    for (final p in problems) {
      byCat.putIfAbsent(p.categoryDir, () => []).add(p);
    }
    for (final e in byCat.entries) {
      if (e.value.every((p) => firstSolves.containsKey(p.path))) {
        final last = e.value.map((p) => firstSolves[p.path]!.time).reduce((a, b) => a.isAfter(b) ? a : b);
        badges.add(Badge('category_${e.key.substring(3)}', '${e.value.first.category} complete', istDay(last)));
      }
    }
    final holds = records.values.where((r) => r.user == user).map((r) => r.at).toList()..sort();
    for (final n in [1, 5, 25]) {
      if (holds.length >= n) badges.add(Badge('fastest_$n', 'Fastest on $n', istDay(DateTime.parse(holds[n - 1]))));
    }
    for (final m in reached.entries) {
      badges.add(Badge('streak_${m.key}', '${m.key}-day streak', m.value));
    }
    for (final pick in weekly.all) {
      final s = firstSolves[pick.path];
      if (s == null) continue;
      final (from, to) = weekRange(pick.week);
      if (!s.time.isBefore(from) && s.time.isBefore(to)) {
        badges.add(Badge('potw_${pick.week}', 'Problem of the week ${pick.week}', istDay(s.time)));
      }
    }
    badges.sort((a, b) {
      final c = a.earnedAt.compareTo(b.earnedAt);
      return c != 0 ? c : a.id.compareTo(b.id);
    });

    final best = <String, SolveEvent>{};
    for (final e in events) {
      if (e.status != 'pass' || e.timeUs == null) continue;
      final b = best[e.problem];
      if (b == null || e.timeUs! < b.timeUs!) best[e.problem] = e;
    }
    final pbs = <PersonalBest>[
      for (final p in problems)
        if (best[p.path] != null && standings[p.path]!.tested)
          PersonalBest(p.path, best[p.path]!.timeUs!, best[p.path]!.at, passTime(standings[p.path]!, user)),
    ];
    return UserStats._(user, events, firstSolves, solveDays, current, longest, badges, pbs);
  }

  /// Points according to history at instant [t]: each problem's points from its latest event.
  double pointsAt(DateTime t) {
    final latest = <String, num>{};
    for (final e in events) {
      if (e.time.isAfter(t)) break;
      latest[e.problem] = e.points ?? 0;
    }
    return latest.values.fold<double>(0, (a, b) => a + b);
  }

  /// End-of-day points for every IST day that has events.
  List<(String, double)> pointsOverTime() {
    final days = <String>{for (final e in events) istDay(e.time)}.toList()..sort();
    return [for (final d in days) (d, pointsAt(istStart(addDays(d, 1)).subtract(const Duration(microseconds: 1))))];
  }

  /// Problems first solved in [from, to).
  List<SolveEvent> solvesBetween(DateTime from, DateTime to) => [
        for (final e in firstSolves.values)
          if (!e.time.isBefore(from) && e.time.isBefore(to)) e,
      ]..sort((a, b) => a.time.compareTo(b.time));
}

// ---------------------------------------------------------------------------
// Head-to-head
// ---------------------------------------------------------------------------

class HeadToHead {
  final String a, b;
  final List<(String, int, int)> problems; // path, a time, b time (raw µs)
  HeadToHead(this.a, this.b, this.problems);

  int get aWins => problems.where((p) => _floored(p.$2) < _floored(p.$3)).length;
  int get bWins => problems.where((p) => _floored(p.$2) > _floored(p.$3)).length;
  int get ties => problems.length - aWins - bWins;
}

HeadToHead headToHead(String a, String b, List<Problem> problems, Map<String, ProblemStanding> standings) {
  final shared = <(String, int, int)>[];
  for (final p in problems) {
    final st = standings[p.path]!;
    if (!st.tested) continue;
    final ta = passTime(st, a), tb = passTime(st, b);
    if (ta != null && tb != null) shared.add((p.path, ta, tb));
  }
  return HeadToHead(a, b, shared);
}

/// "1.8×": how many times slower the slower one is (after the 1 ms floor).
String ratio(int aUs, int bUs) {
  final fa = _floored(aUs), fb = _floored(bUs);
  final r = max(fa, fb) / min(fa, fb);
  return '${r.toStringAsFixed(r >= 10 ? 0 : 1)}×';
}

// ---------------------------------------------------------------------------
// Snapshot: everything the generators need, computed once
// ---------------------------------------------------------------------------

class Champion {
  final String week;
  final List<String> users;
  final double points;
  Champion(this.week, this.users, this.points);
}

class Snapshot {
  final DateTime at;
  final List<Problem> problems;
  final Map<String, ProblemStanding> standings;

  /// Contributors (anyone with a finished solution file), by points then name.
  final List<String> ranked;
  final Map<String, List<SolveEvent>> histories;
  final Map<String, RecordHolder> records;
  final WeeklyState weekly;
  final Map<String, UserStats> stats;

  Snapshot._(this.at, this.problems, this.standings, this.ranked, this.histories, this.records, this.weekly, this.stats);

  factory Snapshot.load({DateTime? at, List<Problem>? problems, Map<String, ProblemStanding>? standings}) {
    final t = at ?? now();
    final ps = problems ?? loadProblems();
    final sts = standings ?? {for (final p in ps) p.path: ProblemStanding.of(p)};
    final histories = loadAllHistory();
    final records = effectiveRecords(sts, loadRecords(), histories);
    final weekly = WeeklyState.load();
    final users = {for (final st in sts.values) ...st.implemented}.toList();
    double pts(String u) => sts.values.fold<double>(0, (a, st) => a + (st.points[u] ?? 0));
    final totals = {for (final u in users) u: pts(u)};
    users.sort((a, b) {
      final c = totals[b]!.compareTo(totals[a]!);
      return c != 0 ? c : a.toLowerCase().compareTo(b.toLowerCase());
    });
    final stats = {
      for (final u in users) u: UserStats.of(u, histories[u] ?? const [], ps, sts, records, weekly, t),
    };
    return Snapshot._(t, ps, sts, users, histories, records, weekly, stats);
  }

  double points(String u) => standings.values.fold<double>(0, (a, st) => a + (st.points[u] ?? 0));
  int passing(String u) => standings.values.where((st) => st.tested && st.solvedBy(u)).length;
  int failing(String u) => standings.values.where((st) => st.failingFor(u)).length;
  int solved(String u) => standings.values.where((st) => st.solvedBy(u)).length;

  Problem? problem(String path) => problems.where((p) => p.path == path).firstOrNull;

  /// One entry per pair of contributors (alphabetical within a pair).
  List<HeadToHead> pairs() {
    final us = [...ranked]..sort((a, b) => a.toLowerCase().compareTo(b.toLowerCase()));
    return [
      for (var i = 0; i < us.length; i++)
        for (var j = i + 1; j < us.length; j++) headToHead(us[i], us[j], problems, standings),
    ];
  }

  /// Champion of every finished ISO week since the first event: most points gained (from history).
  /// Newest first; weeks where nobody gained points are skipped.
  List<Champion> champions() {
    final all = stats.values.expand((s) => s.events).toList();
    if (all.isEmpty) return [];
    final first = all.map((e) => e.time).reduce((a, b) => a.isBefore(b) ? a : b);
    final thisWeek = isoWeek(istDay(at));
    final out = <Champion>[];
    for (var w = isoWeek(istDay(first)); w != thisWeek; w = isoWeek(addDays(weekMonday(w), 7))) {
      final c = championOf(w);
      if (c != null) out.add(c);
    }
    return out.reversed.toList();
  }

  /// Points gained by each contributor in [week] (from history), highest first; only gains > 0.
  List<(String, double)> gains(String week) {
    final (from, to) = weekRange(week);
    final out = <(String, double)>[];
    for (final s in stats.values) {
      final g = s.pointsAt(to.subtract(const Duration(microseconds: 1))) -
          s.pointsAt(from.subtract(const Duration(microseconds: 1)));
      if (double.parse(g.toStringAsFixed(1)) > 0) out.add((s.user, g));
    }
    out.sort((a, b) {
      final c = b.$2.compareTo(a.$2);
      return c != 0 ? c : a.$1.toLowerCase().compareTo(b.$1.toLowerCase());
    });
    return out;
  }

  Champion? championOf(String week) {
    final g = gains(week);
    if (g.isEmpty) return null;
    final top = g.first.$2.toStringAsFixed(1);
    return Champion(week, [for (final e in g) if (e.$2.toStringAsFixed(1) == top) e.$1], double.parse(top));
  }

  /// Contributors who first solved the pick of [week] during that week.
  List<String> potwSolvers(WeeklyPick pick) {
    final (from, to) = weekRange(pick.week);
    return [
      for (final s in stats.values)
        if (s.firstSolves[pick.path] case final e? when !e.time.isBefore(from) && e.time.isBefore(to)) s.user,
    ]..sort((a, b) => a.toLowerCase().compareTo(b.toLowerCase()));
  }
}

/// `Array Basic 5. Reverse an Array`
String problemName(Problem p) => '${p.category} ${p.level} ${p.number}. ${p.title}';

String formatPoints(num p) => p.toStringAsFixed(1);

String badgeIcon(String id) => switch (id) {
      'first_solve' => '🌱',
      _ when id.startsWith('solved_') => '🎯',
      _ when id.startsWith('category_') => '📚',
      _ when id.startsWith('fastest_') => '⚡',
      _ when id.startsWith('streak_') => '🔥',
      _ when id.startsWith('potw_') => '🗓️',
      _ => '🏅',
    };
