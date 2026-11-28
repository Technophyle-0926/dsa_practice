import 'package:dsa_practice/testing.dart';

// Constraints chosen (standard for this problem): 1 <= |s| <= 10^5, s is a valid encryption
// (odd length 2n - 1) using hex digits 0-9 and uppercase A-F.

const _hex = '0123456789ABCDEF';

/// Encrypts [plain] with the cipher from the statement (column-wise XOR of all right shifts).
String _encrypt(String plain) {
  final n = plain.length;
  final v = [for (var i = 0; i < n; i++) _hex.indexOf(plain[i])];
  final pre = List<int>.filled(n + 1, 0);
  for (var i = 0; i < n; i++) {
    pre[i + 1] = pre[i] ^ v[i];
  }
  final out = StringBuffer();
  for (var j = 0; j < 2 * n - 1; j++) {
    final hi = j < n ? j : n - 1, lo = j - n + 1 > 0 ? j - n + 1 : 0;
    out.write(_hex[pre[hi + 1] ^ pre[lo]]);
  }
  return out.toString();
}

final suite = Suite(
  seed: 170308,
  cases: (g) => [
    Case(['A1D0A1D']),
    Case(['653CAE8DA8EDB426052']),
    Case([_encrypt('0')]),
    Case([_encrypt('F')]),
    Case([_encrypt('00')]),
    Case([_encrypt('FF')]),
    Case([_encrypt('0000000')]),
    Case([_encrypt('FFFFFFF')]),
    Case([_encrypt('0123456789ABCDEF')]),
    Case([_encrypt('AAAAAAAAAA')]),
    for (var i = 0; i < 30; i++) Case([_encrypt(g.str(g.integer(1, 30), g.pick([_hex, '0F', '05AF'])))]),
    Case([_encrypt(g.str(50000, _hex))], large: true),
    Case([_encrypt(g.str(50000, 'F'))], large: true),
    Case([_encrypt(g.str(49999, _hex))], large: true),
  ],
);
