// 6. Fraction to Recurring Decimal
// Problem: ../README.md
// Author: Cosmic-Dev01

/// Required signature: keep the name and parameters, the leaderboard calls it.
/// Note: Format: "-" only if the value is negative, the integer part, then "." and the fractional digits only if there are any; the repeating part goes in parentheses. Examples: 4/2 → "2", 0/5 → "0", -1/6 → "-0.1(6)", 50/22 → "2.(27)".
String fractionRecurringDecimal(int a, int b) {
  if (b == 0) throw ArgumentError('Denominator b must not be zero.');
  if (a == 0) return '0';

  final isNegative = (a < 0) ^ (b < 0);
  final num = a.abs();
  final den = b.abs();

  final integerPart = num ~/ den;
  var rem = num % den;
  final prefix = isNegative ? '-$integerPart' : '$integerPart';
  if (rem == 0) return prefix;

  final seenAt = <int, int>{};
  final digits = <String>[];

  while (rem != 0) {
    final repeatAt = seenAt[rem];
    if (repeatAt != null) {
      return '$prefix.${digits.sublist(0, repeatAt).join()}(${digits.sublist(repeatAt).join()})';
    }
    seenAt[rem] = digits.length;
    rem *= 10;
    digits.add((rem ~/ den).toString());
    rem %= den;
  }

  return '$prefix.${digits.join()}';
}

void main() {
  print(fractionRecurringDecimal(1, 2)); // expected: "0.5"
}
