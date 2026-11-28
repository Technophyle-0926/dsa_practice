// GitHub-style activity heatmap: last 52 weeks × 7 days (IST, Monday first), cells coloured by the
// number of new solves that day. Light and dark colours via prefers-color-scheme inside the SVG.
import 'stats.dart';

const _cell = 11, _step = 14, _left = 30, _top = 18, _weeks = 52;
const _months = ['Jan', 'Feb', 'Mar', 'Apr', 'May', 'Jun', 'Jul', 'Aug', 'Sep', 'Oct', 'Nov', 'Dec'];

int _level(int n) => n <= 0 ? 0 : n == 1 ? 1 : n == 2 ? 2 : n <= 4 ? 3 : 4;

/// [solveDays]: IST day → new solves; [today]: IST day of "now".
String heatmapSvg(String user, Map<String, int> solveDays, String today) {
  final monday = weekMonday(isoWeek(today));
  final firstMonday = addDays(monday, -7 * (_weeks - 1));
  final width = _left + _weeks * _step;
  final height = _top + 7 * _step + 22;
  final b = StringBuffer()
    ..writeln('<svg xmlns="http://www.w3.org/2000/svg" width="$width" height="$height" '
        'viewBox="0 0 $width $height" role="img" aria-label="${_esc(user)}: new solves per day, last 52 weeks">')
    ..writeln('<style>'
        'text{font:10px -apple-system,BlinkMacSystemFont,"Segoe UI",Helvetica,Arial,sans-serif;fill:#57606a}'
        '.l0{fill:#ebedf0}.l1{fill:#9be9a8}.l2{fill:#40c463}.l3{fill:#30a14e}.l4{fill:#216e39}'
        '@media (prefers-color-scheme:dark){text{fill:#8b949e}'
        '.l0{fill:#161b22}.l1{fill:#0e4429}.l2{fill:#006d32}.l3{fill:#26a641}.l4{fill:#39d353}}'
        '</style>');
  // Month labels: above the first week that contains the 1st of a month.
  var lastLabel = -10;
  for (var w = 0; w < _weeks; w++) {
    for (var d = 0; d < 7; d++) {
      final day = addDays(firstMonday, 7 * w + d);
      if (day.endsWith('-01') && w - lastLabel >= 3) {
        b.writeln('<text x="${_left + w * _step}" y="${_top - 6}">${_months[int.parse(day.substring(5, 7)) - 1]}</text>');
        lastLabel = w;
      }
    }
  }
  for (final (row, name) in [(0, 'Mon'), (2, 'Wed'), (4, 'Fri')]) {
    b.writeln('<text x="0" y="${_top + row * _step + 9}">$name</text>');
  }
  var total = 0;
  for (var w = 0; w < _weeks; w++) {
    for (var d = 0; d < 7; d++) {
      final day = addDays(firstMonday, 7 * w + d);
      if (day.compareTo(today) > 0) continue;
      final n = solveDays[day] ?? 0;
      total += n;
      b.writeln('<rect class="l${_level(n)}" x="${_left + w * _step}" y="${_top + d * _step}" width="$_cell" '
          'height="$_cell" rx="2"><title>$day: $n new solve${n == 1 ? '' : 's'}</title></rect>');
    }
  }
  final y = _top + 7 * _step + 6;
  b.writeln('<text x="$_left" y="${y + 9}">$total new solve${total == 1 ? '' : 's'} in the last year</text>');
  final legendX = width - 5 * _step - 58;
  b.writeln('<text x="$legendX" y="${y + 9}">Less</text>');
  for (var i = 0; i < 5; i++) {
    b.writeln('<rect class="l$i" x="${legendX + 28 + i * _step}" y="$y" width="$_cell" height="$_cell" rx="2"/>');
  }
  b
    ..writeln('<text x="${legendX + 28 + 5 * _step + 2}" y="${y + 9}">More</text>')
    ..writeln('</svg>');
  return b.toString();
}

String _esc(String s) => s.replaceAll('&', '&amp;').replaceAll('<', '&lt;').replaceAll('"', '&quot;');
