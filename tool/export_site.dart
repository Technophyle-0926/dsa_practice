// Exports everything the dashboard (site/) shows as JSON into site/data/. site/data/ is not committed:
// the "Pages" workflow runs this on main and deploys site/.
//
// Usage:
//   dart run tool/export_site.dart [--out <dir>]      default: site/data
//
// Files (the contract the site is built against):
//   meta.json, leaderboard.json, problems.json, users/<user>.json, h2h.json, hall.json, weekly.json,
//   config.json (sign-in settings below)
import 'dart:convert';
import 'dart:io';

import 'src/repo.dart';
import 'src/stats.dart';

const repoSlug = 'Technophyle-0926/dsa_practice';

// Sign-in for the dashboard (public values, not secrets). The login worker and the GitHub OAuth app
// are described in worker/README.md.
const loginWorkerUrl = 'https://dsa-login.meet15107.workers.dev'; // no trailing slash
const oauthClientId = 'Ov23lioaR1SXfMHFIcDC';

void main(List<String> args) {
  final oi = args.indexOf('--out');
  final out = Directory(oi >= 0 && oi + 1 < args.length ? args[oi + 1] : '${repoRoot.path}/site/data');
  final snap = Snapshot.load();
  final usersDir = Directory('${out.path}/users')..createSync(recursive: true);

  void write(String name, Object? data) => File('${out.path}/$name').writeAsStringSync(jsonEncode(data));
  num? round(num? v) => v == null ? null : double.parse(v.toStringAsFixed(2));

  // meta.json
  final cats = <String, List<Problem>>{};
  for (final p in snap.problems) {
    cats.putIfAbsent(p.categoryDir, () => []).add(p);
  }
  write('meta.json', {
    'generatedAt': isoUtc(snap.at),
    'repo': repoSlug,
    'totalProblems': snap.problems.length,
    'testedProblems': snap.standings.values.where((s) => s.tested).length,
    'categories': [
      for (final e in cats.entries)
        {
          'key': e.key.substring(3),
          'name': e.value.first.category,
          'folder': e.key,
          'total': e.value.length,
          'tested': e.value.where((p) => snap.standings[p.path]!.tested).length,
        },
    ],
  });

  // leaderboard.json
  write('leaderboard.json', [
    for (final (i, u) in snap.ranked.indexed)
      {
        'user': u,
        'rank': i + 1,
        'points': round(snap.points(u)),
        'passing': snap.passing(u),
        'failing': snap.failing(u),
        'solved': snap.solved(u),
        'streak': {'current': snap.stats[u]!.currentStreak, 'longest': snap.stats[u]!.longestStreak},
        'badges': snap.stats[u]!.badges.length,
      },
  ]);

  // problems.json
  Map<String, Object?> result(Map<String, Object?>? r, num? points, {String? status}) => {
        'status': status ?? r?['status'] ?? 'pending',
        'passed': r?['passed'],
        'total': r?['total'],
        'timeUs': r?['timeUs'],
        'memoryMb': r?['memoryMb'],
        'points': round(points),
      };
  write('problems.json', [
    for (final p in snap.problems)
      () {
        final st = snap.standings[p.path]!;
        final rec = snap.records[p.path];
        return {
          'path': p.path,
          'title': p.title,
          'category': p.category,
          'level': p.level,
          'number': p.number,
          'kind': p.isConcept ? 'reading' : 'problem',
          'tested': st.tested,
          'solvedBy': st.solvers,
          'gfg': {'article': p.meta['article'], 'practice': p.meta['practice']},
          'results': {
            for (final u in st.implemented)
              u: st.tested ? result(st.results[u], st.points[u] ?? (st.results[u] == null ? null : 0)) : result(null, null, status: 'solved'),
          },
          'record': rec == null ? null : {'user': rec.user, 'timeUs': rec.timeUs},
        };
      }(),
  ]);

  // users/<user>.json
  for (final f in usersDir.listSync().whereType<File>()) {
    f.deleteSync();
  }
  for (final (i, u) in snap.ranked.indexed) {
    final s = snap.stats[u]!;
    File('${usersDir.path}/$u.json').writeAsStringSync(jsonEncode({
      'user': u,
      'points': round(snap.points(u)),
      'rank': i + 1,
      'solved': snap.solved(u),
      'passing': snap.passing(u),
      'failing': [
        for (final p in snap.problems)
          if (snap.standings[p.path]!.failingFor(u))
            {
              'path': p.path,
              'status': snap.standings[p.path]!.results[u]?['status'] ?? 'pending',
              if (_failure(snap.standings[p.path]!.results[u]) case final f?) 'failure': f,
            },
      ],
      'streak': {'current': s.currentStreak, 'longest': s.longestStreak},
      'badges': [for (final b in s.badges) b.toJson()],
      'personalBests': [
        for (final pb in s.personalBests)
          {'path': pb.path, 'bestUs': pb.bestUs, 'bestAt': pb.bestAt, 'currentUs': pb.currentUs},
      ],
      'heatmap': Map.fromEntries(s.solveDays.entries.toList()..sort((a, b) => a.key.compareTo(b.key))),
      'pointsOverTime': [for (final (d, pts) in s.pointsOverTime()) {'date': d, 'points': round(pts)}],
      'history': [for (final e in s.events) e.toJson()],
    }));
  }

  // h2h.json
  write('h2h.json', [
    for (final h in snap.pairs())
      {
        'a': h.a,
        'b': h.b,
        'shared': h.problems.length,
        'aWins': h.aWins,
        'bWins': h.bWins,
        'ties': h.ties,
        'problems': [for (final (path, a, b) in h.problems) {'path': path, 'aUs': a, 'bUs': b}],
      },
  ]);

  // hall.json
  write('hall.json', {
    'records': [
      for (final p in snap.problems)
        if (snap.records[p.path] case final r?) {'path': p.path, 'user': r.user, 'timeUs': r.timeUs},
    ],
    'champions': [
      for (final c in snap.champions()) {'week': c.week, 'users': c.users, 'points': round(c.points)},
    ],
  });

  // weekly.json
  final weeklyDir = Directory('${repoRoot.path}/$weeklyDirName');
  final summaries = weeklyDir.existsSync()
      ? (weeklyDir.listSync().whereType<File>().where((f) => f.path.endsWith('.md')).toList()
        ..sort((a, b) => b.path.compareTo(a.path)))
      : <File>[];
  write('weekly.json', {
    'current': snap.weekly.current?.toJson(),
    'archive': [
      for (final a in snap.weekly.archive) {...a.toJson(), 'solvedBy': snap.potwSolvers(a)},
    ],
    'summaries': [
      for (final f in summaries)
        () {
          final name = f.uri.pathSegments.last;
          return {
            'week': name.substring(0, name.length - 3),
            'file': '$weeklyDirName/$name',
            'markdown': f.readAsStringSync(),
          };
        }(),
    ],
  });

  // config.json
  write('config.json', {'loginWorkerUrl': loginWorkerUrl, 'oauthClientId': oauthClientId});

  stdout.writeln('Exported ${snap.problems.length} problems and ${snap.ranked.length} contributor(s) to ${out.path}.');
}

/// Details of a failing result, as far as results.json has them: {case, large, input, output, message}.
Map<String, Object?>? _failure(Map<String, Object?>? r) {
  if (r == null) return null;
  final f = (r['failure'] as Map?)?.cast<String, Object?>() ?? const {};
  final out = <String, Object?>{
    'case': f['case'] ?? r['case'],
    if (f.containsKey('large')) 'large': f['large'],
    if (f['input'] ?? r['input'] case final v?) 'input': v,
    if (f['output'] case final v?) 'output': v,
    if (r['message'] case final v?) 'message': v,
  };
  out.removeWhere((k, v) => v == null);
  return out.isEmpty ? null : out;
}
