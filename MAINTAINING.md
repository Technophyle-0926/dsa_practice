# Maintaining

Notes for the repo owner: one-time GitHub setup, how the automation works, and routine tasks.

## How submissions flow

```
friend: ./dsa submit
   │  pushes <friend>/solutions
   ▼
"Submission" workflow  (runs from the friend's branch, NO secrets)
   │  branch is <pusher>/solutions? only solutions/<pusher>.* changed? analyzer clean?
   │  ✗ → run fails, GitHub emails the friend, nothing is merged
   ▼ ✓
"Merge submission" workflow  (workflow_run: always the version on main, environment main-writer)
   │  job "test" (no secrets): repeats every check with main's scripts, then runs the tests of the
   │     submitted problems for EVERY contributor (fair timing) → result files as an artifact
   │  job "merge" (main-writer): validates the result files, merges into main (failing solutions too),
   │     records history + record holders (tool/ci/record_submission.dart),
   │     runs tool/progress.dart, pushes with the deploy key
   │  deletes <friend>/solutions on GitHub (only if nothing newer was pushed to it)
   ▼
main updated: solutions + results.json + history + records + PROGRESS.md + LEADERBOARD.md +
              HALL_OF_FAME.md + progress/<user>.md (+ heatmap) + READMEs
   ▼
"Pages" workflow (every 6 hours, only if something changed): exports site/data/*.json and deploys the dashboard
```

*Retest* runs the same test → merge split when tests or the harness change on `main`, or when you start it
from the Actions tab (optionally for some problem folders only).

*Weekly* runs every Monday at 09:07 IST (backup run 12:13 IST) (and from the Actions tab): see [Weekly](#weekly-workflow) below.

Manual runs (Actions → *Run workflow*) of *Retest*, *Weekly*, *Pages* and *Update progress* only do
something when started by the repository owner; for anyone else the job is skipped. Scheduled and
push-triggered runs are not affected.

`Update progress` runs when you push to `main` yourself (e.g. after changing a `problem.json`) and
regenerates progress tables and README signature sections.

### Commit identity

`./dsa submit` commits as `<user> <ID+user@users.noreply.github.com>` (the id is looked up once from the
public GitHub API and cached in `.dart_tool/dsa/github_id`), ignoring the computer's git settings.
`tool/ci/check_submission.sh` (Submission and the Merge job's re-check) rejects any submitted commit,
merges included, whose author or committer isn't the pusher's no-reply address. Logs show names only.
If a friend's branch on GitHub already contains such commits (pushed with plain git), it can't be fixed
by them (force pushes and deletions of `*/solutions` are blocked): delete the branch on GitHub
(Branches page → trash icon), then they run `./dsa submit` again.

### Why it is built this way (security)

Anyone with write access can push a branch containing their *own* workflow file, and such a workflow can
read **repository** secrets. So:

- the deploy key is an **environment** secret in `main-writer`, and that environment only allows the
  `main` branch: a workflow running from someone's branch cannot use it;
- the merge runs via `workflow_run`, which always uses the workflow file from `main`, and it re-runs all
  checks with `main`'s scripts, so a tampered "Submission" workflow on a branch can't sneak anything in;
- contributor code runs only in the "test" job, which has no secrets and a read-only token; the job
  that holds the key never runs it and only accepts validated result data (known problems and users,
  known fields, sane values). A contributor could still fake their *own* test result from inside their
  code; preventing that needs heavy sandboxing and isn't worth it among friends;
- the ruleset stops everyone except the deploy key and you from pushing to `main`.

## One-time GitHub setup

Do these in order (Settings = the repository's Settings tab).

1. **Create the deploy key** (lets the bot push to the protected `main`):
   ```sh
   ssh-keygen -t ed25519 -f progress_key -N "" -C dsa-practice-bot
   ```
   - Settings → Deploy keys → **Add deploy key**: title `dsa-practice-bot`, paste `progress_key.pub`,
     tick **Allow write access**.

2. **Create the environment and put the private key in it**:
   - Settings → Environments → **New environment** → name `main-writer`.
   - Deployment branches and tags → **Selected branches and tags** → add rule → `main`.
   - Environment secrets → **Add secret** → name `PROGRESS_DEPLOY_KEY`, value = contents of `progress_key`.
   - Do **not** add it as a repository secret. Then delete `progress_key` and `progress_key.pub` locally.
   - Do this *before* step 3: if a workflow that names `main-writer` runs first, GitHub creates the
     environment automatically with no branch restriction.

3. **Merge the `contributors-setup` branch into `main`** (before the ruleset exists, you can push directly):
   ```sh
   git checkout main && git merge contributors-setup && git push
   ```
   This triggers *Update progress* once; it should finish green.

4. **Allow the actions used**: Settings → Actions → General → Actions permissions → allow all actions,
   or "Allow … and select non-…" with `actions/checkout@*` and `dart-lang/setup-dart@*`.

5. **Protect `main`**: Settings → Rules → Rulesets → **New branch ruleset**
   - Name `protect-main`, Enforcement status **Active**.
   - Bypass list → add **Deploy keys** and the **Repository admin** role (you).
   - Target branches → **Include default branch**.
   - Rules: **Restrict updates**, **Restrict deletions**, **Block force pushes**. Nothing else
     (no pull-request or status-check rules; the bot does the checking).

6. **Check it works**:
   - Actions → *Update progress* → **Run workflow** on `main` → it should finish green.
   - From your own clone: `./dsa user Technophyle-0926`, `./dsa next`,
     solve it, `./dsa submit`, then `./dsa status` after a minute.
     You should see your name in `PROGRESS.md`.

7. **Invite friends**: Settings → Collaborators → **Add people** (role: Write). Send them `CONTRIBUTING.md`.

Friends get an email when their submission fails, as long as GitHub's default
"Notifications → Actions → failed workflows" setting is on.

## History, records, weekly (Phase 3)

All of this is derived from a few bot-written files plus the current `results.json` files; nothing else
is stored. Day boundaries are IST (UTC+5:30, hard-coded).

- **`progress/history/<user>.json`**: append-only list of events
  `{at, problem, status, timeUs, memoryMb, points, kind}`. The merge job adds one event (`kind: "submit"`)
  per problem a submission changed, using the freshly applied results (`solved` / `unimplemented` for
  problems without tests). *Retest* never adds events. Personal bests, streaks, heatmaps, badges, points
  over time and champions of the week are all computed from it. `points` is the score at merge time, so
  "points gained" counts your own submissions; others getting faster later doesn't show up as a loss.
- **`progress/records.json`**: record holder per tested problem (`{user, timeUs, at}`), maintained by the
  merge job (`updateRecord` in `tool/src/stats.dart`): a submission takes the record only if it is at
  least 5% faster than the holder's freshly re-measured time (1 ms floor); the holder's time follows
  their current time; if the holder no longer passes, the fastest current passer takes over at the next
  submission of that problem. Retests never change holders. Problems with passers but no record yet show
  the fastest passer (not stored).
- **`progress/weekly.json`** + **`weekly/<YYYY>-W<ww>.md`**: see below.
- **Backfill** (done once, output committed): `dart run tool/ci/backfill_history.dart` (`--dry-run` to
  preview) builds history from `git log --first-parent` of every solution file (first finished version =
  solve date, later ones = resubmits, `kind: "backfill"`) with today's status/points, and initialises
  `records.json`. It is idempotent; re-running it adds nothing.
- Testing locally: `DSA_NOW=2026-12-07T03:30:00Z dart run tool/ci/weekly.dart` (any tool) pretends it is
  that time.

### Weekly workflow

`weekly.yml` (Monday 03:37 UTC = 09:07 IST, backup 12:13 IST, or Actions → *Weekly* → Run workflow), environment
`main-writer`, same retry/push pattern as the other bot workflows:

1. `tool/ci/weekly.dart` picks this week's **problem of the week** (reproducible: seeded by the ISO week;
   a tested problem nobody passes, otherwise one of the least-solved) into `progress/weekly.json`, and
   writes `weekly/<last week>.md` (top movers, new solves, new records, streaks, badges, last week's
   pick and who solved it, this week's pick). Re-running in the same week keeps both.
2. `tool/progress.dart` refreshes README.md (problem of the week + links between the
   `<!-- weekly:start/end -->` markers), LEADERBOARD.md and HALL_OF_FAME.md; push with the deploy key.
3. No GitHub issue is opened (kept off to keep the account's automated activity low). To share a
   summary, link to its file in `weekly/`; `dart run tool/ci/weekly.dart --issue-body <file>` still
   writes a version with absolute links if you want to post one by hand.

### Dashboard (GitHub Pages)

`site/` holds the static dashboard; `tool/export_site.dart` writes its data to `site/data/*.json`
(git-ignored). `pages.yml` runs every 6 hours, on pushes to `main` that touch `site/`, and from the
Actions tab: it checks out `main`, exports the data and deploys `site/`. A scheduled run deploys only
when the fingerprint of the site and data differs from the live `data/version.txt`, so quiet periods
cause no deployments. The dashboard can therefore lag a merge by up to 6 hours; run *Pages* from the
Actions tab, or run `./dsa refresh` (owner only, needs `gh auth login`, at most every 15 minutes), to update it immediately. The sign-in settings (login worker URL, OAuth
client id; public values) are constants at the top of `tool/export_site.dart`, see `worker/README.md`.

One-time setup:

- Settings → Pages → Build and deployment → Source: **GitHub Actions**.
- Settings → Environments → `github-pages` (created by the above): keep its deployment branch rule
  at `main`.
- If actions are restricted (Settings → Actions → General), also allow `actions/configure-pages`,
  `actions/upload-pages-artifact` and `actions/deploy-pages`.
- Settings → Actions → General → Workflow permissions can stay read-only: `weekly.yml` asks for
  `issues: write` itself.

## Routine tasks

- **Fix or change a signature**: edit `function` / `example` in the problem's `problem.json` and push to
  `main`. *Update progress* re-renders the README's signature section. Existing solution files are not
  changed; tell whoever already solved it.
- **A friend's submission failed and they're stuck**: open the failed run under Actions; the error says why
  (wrong files, analyzer error, or username capitalisation).
- **Someone changed their GitHub username**: they run `./dsa user <new>`, which renames
  their files, then `submit`. Their old files stay on `main` under the old name until you delete them.
- **Remove a contributor**: Settings → Collaborators. Their solutions stay; delete their files from `main`
  if wanted (progress updates on the next run).

## Tests

Each tested problem has, in this repo:

- `tests.dart`: the generator for its cases (README examples, edge cases, random small cases, a few
  large timed cases), plus the answer mode: exact, `unordered`, `resultArg` (in-place) or a `check`er
  for problems with several valid answers;
- `expected.json`: fingerprints of the correct answers (never the answers);
- `results.json`: everyone's latest result, written by GitHub.

The correct answers come from **reference solutions** kept out of this public repo, in
`~/Dev/Personal/dsa_practice_reference` (also pushed to the private repo `dsa_practice_reference`),
with the same folder layout: `reference.dart` (efficient, using the approach the course teaches),
`brute.dart` (simple, independent) and `alt_*.dart` (other reasonable solutions a learner might write:
hashing vs sorting, recursive vs iterative, Dart built-ins).

- **Add or change tests**: edit `tests.dart`, then `dart run tool/lock_tests.dart <problem>` (needs the
  reference repo next to this one, or `--ref <dir>`). It runs the reference on every case, checks the
  brute force agrees on all small cases, and rewrites `expected.json`. Then it grades every
  `alt_*.dart` like a contributor's solution on all cases: each must pass within the time and memory
  limits, which proves the large cases are fair to every sensible approach. A reference that averages
  over 1 s per large case is flagged. Run it on a quiet machine: under heavy load timings are inflated
  and the flags are noise. Push the changed files to `main`; *Retest* re-runs those problems for everyone.
- **A friend says a test is wrong**: run their solution and the reference on the failing case
  (`./dsa test` shows the input) and compare.
- **Limits**: 30 s per solution locally and 60 s on GitHub in total, 256 MB extra memory (per problem
  via `memoryLimitMb` in `tests.dart`).
- **Retest everything** (e.g. after changing the harness): Actions → *Retest* → Run workflow.

The workflows also use `actions/upload-artifact` and `actions/download-artifact`; if you restricted
actions in Settings → Actions, allow those too.

## Signatures: known caveats (relevant for the leaderboard)

- Signatures were generated by script and reviewed by AI agents against each problem statement. Most are
  solid; a few examples were reconstructed where the statement's example was an image.
- Some problems accept several correct answers (any valid arrangement/path/cut); their notes say so.
  Their `tests.dart` uses a `check`er instead of fingerprints.
- Circular / looped / intersecting linked-list problems need the test harness to build the cycle after
  `ListNode.fromList`; their notes describe it.
- Ternary-tree problems encode the tree as `List<List<int>>` (`[val, left, mid, right]`, -1 = none).
- Failing solutions are **merged but marked as failing** and don't count.
