# DSA Practice (Dart)

Practising the [GeeksforGeeks DSA Tutorial](https://www.geeksforgeeks.org/dsa/dsa-tutorial-learn-data-structures-and-algorithms/) problems in Dart, together. Every contributor keeps their own solutions and progress.

📊 **[Dashboard](https://technophyle-0926.github.io/dsa_practice/)** · **[Progress](PROGRESS.md)** ·
**[Leaderboard](LEADERBOARD.md)**

<!-- weekly:start -->
🗓️ **Problem of the week (2026-W49):** [Searching Hard 6. K’th Smallest/Largest in Unsorted](11_searching/04_hard/06_kth_smallest_largest_in_unsorted/README.md): `./dsa start searching hard 6` · solved this week by Technophyle-0926

🏆 **[Hall of Fame](HALL_OF_FAME.md)** (records, champions of the week) · 📰 Weekly summary: [2026-W48](weekly/2026-W48.md) ([all](weekly/))
<!-- weekly:end -->

## Quick start

```sh
dart pub get
./dsa user <your-github-username>   # once

./dsa next              # opens your next problem (or: next array / next array easy)
./dsa start array basic 5   # or a specific one (also: start reverse array)
./dsa run               # run your solution
./dsa test              # test it (problems with tests: Array so far)
./dsa submit            # sends your solutions; GitHub checks + merges them (~1 min)
./dsa status            # merged? passed?
./dsa me                # your progress, points, streak and badges (LEADERBOARD.md has everyone's)
./dsa vs <friend>       # you vs a friend, problem by problem
```

Short forms: `n`, `s`, `r`, `t`, `sub`, `st`, `p`, `v` (`./dsa help` lists them). On Windows use `dsa next` or
`.\dsa next`. All commands: **[COMMANDS.md](COMMANDS.md)**.

New here? Read **[CONTRIBUTING.md](CONTRIBUTING.md)**.

## Structure

```
<NN>_<category>/                 e.g. 03_array
  README.md                      all problems + who solved them
  <NN>_<subcategory>/            00_basics (reading), then basic / easy / medium / hard / topics
    <NN>_<problem>/
      README.md                  statement, examples, function signature, GfG links
      problem.json               metadata + the function signature (used by tools)
      solutions/
        <github-username>.dart   one file per contributor (.md notes for reading items)
lib/ds.dart                      ListNode, DListNode, TreeNode helpers
tool/dsa.dart + ./dsa           the `./dsa` command (see COMMANDS.md)
tool/start.dart                  creates your solution file from the signature
tool/next.dart                   opens your next unsolved problem
tool/submit.dart                 sends your solutions; GitHub checks and merges them automatically
tool/progress.dart               builds PROGRESS.md, LEADERBOARD.md, HALL_OF_FAME.md, progress/<user>.md
                                 (+ heatmap SVGs) and the "Solved by" columns
tool/vs.dart                     ./dsa vs: head-to-head with another contributor
tool/export_site.dart            JSON for the dashboard (site/, deployed to GitHub Pages)
progress/history/<user>.json     everyone's submission history (written by GitHub)
progress/records.json            record holder per tested problem (written by GitHub)
progress/weekly.json             problem of the week (written by the Monday workflow)
weekly/<YYYY>-W<ww>.md           weekly summaries
```

The **[dashboard](https://technophyle-0926.github.io/dsa_practice/)** shows the same data with charts:
leaderboard, problems, each contributor's heatmap, points over time, personal bests and badges.
It refreshes every few hours (the pages in this repo update right after each merge).

## Categories (1048 problems)

| # | Category | Subcategories | Problems |
|---|---|---|---|
| 1 | [Logic Building](01_logic_building/README.md) | 4 | 50 |
| 2 | [Analysis of Algorithms](02_analysis_of_algorithms/README.md) | 4 | 13 |
| 3 | [Array](03_array/README.md) | 6 | 52 |
| 4 | [String](04_string/README.md) | 5 | 53 |
| 5 | [Hashing](05_hashing/README.md) | 4 | 54 |
| 6 | [Linked List](06_linked_list/README.md) | 5 | 58 |
| 7 | [Stack](07_stack/README.md) | 4 | 47 |
| 8 | [Queue](08_queue/README.md) | 4 | 21 |
| 9 | [Tree](09_tree/README.md) | 10 | 68 |
| 10 | [Graph](10_graph/README.md) | 4 | 85 |
| 11 | [Searching](11_searching/README.md) | 6 | 46 |
| 12 | [Sorting](12_sorting/README.md) | 4 | 53 |
| 13 | [Recursion](13_recursion/README.md) | 11 | 77 |
| 14 | [Greedy](14_greedy/README.md) | 10 | 77 |
| 15 | [Graph Algorithms](15_graph_algorithms/README.md) | 9 | 85 |
| 16 | [Dynamic Programming](16_dynamic_programming/README.md) | 6 | 77 |
| 17 | [Bitwise Algorithms](17_bitwise_algorithms/README.md) | 4 | 70 |
| 18 | [Segment Tree](18_segment_tree/README.md) | 4 | 35 |
| 19 | [Binary Indexed Tree](19_binary_indexed_tree/README.md) | 2 | 9 |
| 20 | [Trie](20_trie/README.md) | 2 | 15 |
| 21 | [Sqrt Decomposition](21_sqrt_decomposition/README.md) | 2 | 3 |
