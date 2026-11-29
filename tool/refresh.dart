// Maintainer only: refresh the dashboard (GitHub Pages) now instead of waiting for the 6-hourly run.
//
// Usage: ./dsa refresh
//
// Starts the "Pages" workflow on main through the GitHub CLI (gh). It works only for the repository owner:
// this command checks that gh is signed in as the owner, and the workflow itself skips manual runs started
// by anyone else. To keep the account's automated activity low it refuses to run again within 15 minutes.
import 'dart:convert';
import 'dart:io';

import 'src/repo.dart';

const _cooldown = Duration(minutes: 15);

Future<void> main(List<String> args) async {
  final slug = repoSlug();
  if (slug == null) {
    stderr.writeln('origin is not a GitHub repository.');
    exit(1);
  }
  final owner = slug.split('/').first;
  final me = readUser();
  if (me == null || me.toLowerCase() != owner.toLowerCase()) {
    stdout.writeln('Only the maintainer can refresh the dashboard. It updates by itself every 6 hours.');
    exit(1);
  }

  // gh must be installed and signed in as the owner.
  final ghUser = await _run('gh', ['api', 'user', '--jq', '.login']);
  if (ghUser == null) {
    stderr.writeln('The GitHub CLI (gh) is not installed or not signed in. Install it and run: gh auth login');
    exit(1);
  }
  if (ghUser.toLowerCase() != owner.toLowerCase()) {
    stderr.writeln('gh is signed in as $ghUser, not $owner. Run: gh auth login');
    exit(1);
  }

  // Cooldown, remembered on this machine.
  final stamp = File('${repoRoot.path}/.dart_tool/dsa/refresh_last');
  if (stamp.existsSync()) {
    final last = DateTime.tryParse(stamp.readAsStringSync().trim());
    if (last != null) {
      final wait = _cooldown - DateTime.now().toUtc().difference(last);
      if (!wait.isNegative) {
        stdout.writeln('The dashboard was refreshed less than ${_cooldown.inMinutes} minutes ago. '
            'Try again in ${wait.inMinutes + 1} min.');
        exit(1);
      }
    }
  }

  final started = await _run('gh', ['workflow', 'run', 'pages.yml', '--repo', slug, '--ref', 'main']);
  if (started == null) {
    stderr.writeln('Could not start the Pages workflow. Check: gh auth status');
    exit(1);
  }
  stamp.parent.createSync(recursive: true);
  stamp.writeAsStringSync(DateTime.now().toUtc().toIso8601String());
  stdout.writeln('Dashboard refresh started. It is live in about 2 minutes:\n'
      '  https://${owner.toLowerCase()}.github.io/${slug.split('/').last}/\n'
      'Progress: https://github.com/$slug/actions/workflows/pages.yml');
}

/// Runs a command; returns trimmed stdout, or null if it can't run or fails.
Future<String?> _run(String exe, List<String> args) async {
  try {
    final r = await Process.run(exe, args, runInShell: Platform.isWindows, stdoutEncoding: utf8);
    return r.exitCode == 0 ? (r.stdout as String).trim() : null;
  } on ProcessException {
    return null;
  }
}
