import 'package:dsa_practice/testing.dart';

// Constraints (GfG practice): 1 <= |s| <= 15; generated strings use digits and '.' only
// (a few hand-written cases add letters). Parts with leading zeros (e.g. "01") are invalid.

String _part(Gen g) => switch (g.integer(0, 9)) {
      0 => '0',
      1 || 2 => '${g.integer(0, 9)}',
      3 || 4 => '${g.integer(10, 99)}',
      5 || 6 => '${g.integer(100, 255)}',
      7 => '${g.integer(256, 999)}',
      8 => '0${g.integer(0, 99)}',
      _ => g.pick(['', '1000', '00', '255', '256']),
    };

String _ip(Gen g) {
  final parts = g.integer(0, 4) == 0 ? g.pick([2, 3, 5]) : 4;
  var s = [for (var i = 0; i < parts; i++) _part(g)].join('.');
  if (g.coin(0.1)) s = g.coin() ? '.$s' : '$s.';
  if (s.isEmpty) s = '.';
  return s.length > 15 ? s.substring(0, 15) : s;
}

final suite = Suite(
  seed: 40306,
  cases: (g) => [
    Case(['172.16.254.1']),
    Case(['222.111.111.111']),
    Case(['5555..555']),
    Case(['0.0.0.255']),
    Case(['0.0.0.0']),
    Case(['255.255.255.255']),
    Case(['256.255.255.255']),
    Case(['255.255.255.256']),
    Case(['1.1.1.01']),
    Case(['01.1.1.1']),
    Case(['1.1.00.1']),
    Case(['1.1.1']),
    Case(['1.1.1.1.1']),
    Case(['1.1.1.1.']),
    Case(['.1.1.1.1']),
    Case(['1..1.1']),
    Case(['1.1.1.a']),
    Case(['1a.1.1.1']),
    Case(['1000.1.1.1']),
    Case(['1']),
    Case(['.']),
    Case(['...']),
    Case(['999.999.999.999']),
    Case(['100.200.250.199']),
    for (var i = 0; i < 40; i++) Case([_ip(g)]),
    Case(['255.249.200.100'], large: true),
    Case(['192.168.001.100'], large: true),
    Case(['123.045.067.089'], large: true),
  ],
);
