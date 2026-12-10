/// Small formatting helpers shared by the presentation layer.
class Money {
  const Money._();

  /// 2800 -> "2,800"
  static String amount(num value) {
    final rounded = value.round();
    final digits = rounded.abs().toString();
    final buffer = StringBuffer();
    for (var i = 0; i < digits.length; i++) {
      if (i > 0 && (digits.length - i) % 3 == 0) buffer.write(',');
      buffer.write(digits[i]);
    }
    return '${rounded < 0 ? '-' : ''}$buffer';
  }

  /// 2800 -> "EGP 2,800"
  static String egp(num value) => 'EGP ${amount(value)}';

  /// "EGP 12,000" for totals; keeps design copy in one place.
  static String total(num value) => egp(value);
}

class Validators {
  const Validators._();

  static String? email(String? value) {
    final v = (value ?? '').trim();
    if (v.isEmpty) return 'Enter your email address';
    final ok = RegExp(r'^[\w.\-+]+@[\w\-]+\.[\w.\-]+$').hasMatch(v);
    return ok ? null : 'Enter a valid email address';
  }

  static String? password(String? value) {
    final v = value ?? '';
    if (v.isEmpty) return 'Enter your password';
    if (v.length < 8) return 'Minimum 8 characters';
    return null;
  }

  static String? required(String? value, String label) {
    if ((value ?? '').trim().isEmpty) return 'Enter your $label';
    return null;
  }
}
