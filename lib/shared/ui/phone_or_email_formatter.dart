import 'package:flutter/services.dart';

enum PhoneOrEmailKind { email, phone, unknown }

class PhoneOrEmailFormatter extends TextInputFormatter {
  const PhoneOrEmailFormatter();

  static PhoneOrEmailKind detectKind(String value) {
    final trimmed = value.trim();
    if (trimmed.isEmpty) {
      return PhoneOrEmailKind.unknown;
    }
    if (trimmed.contains('@') || RegExp('[A-Za-z]').hasMatch(trimmed)) {
      return PhoneOrEmailKind.email;
    }
    if (RegExp(r'^[\d+\s()\-]+$').hasMatch(trimmed)) {
      return PhoneOrEmailKind.phone;
    }
    return PhoneOrEmailKind.unknown;
  }

  static String normalizeForAuth(String value) {
    final trimmed = value.trim();
    return switch (detectKind(trimmed)) {
      PhoneOrEmailKind.phone => trimmed.replaceAll(RegExp(r'[^\d+]'), ''),
      PhoneOrEmailKind.email || PhoneOrEmailKind.unknown => trimmed,
    };
  }

  @override
  TextEditingValue formatEditUpdate(
    TextEditingValue oldValue,
    TextEditingValue newValue,
  ) {
    final text = newValue.text;
    final kind = detectKind(text);

    if (kind != PhoneOrEmailKind.phone) {
      return newValue;
    }

    final digits = text.replaceAll(RegExp(r'\D'), '');
    if (digits.isEmpty) {
      return newValue.copyWith(text: text.startsWith('+') ? '+' : '');
    }

    final formatted = _formatPhone(digits, keepPlus: text.trimLeft().startsWith('+'));
    return TextEditingValue(
      text: formatted,
      selection: TextSelection.collapsed(offset: formatted.length),
    );
  }

  /// Formats as `+X XXX XXX XX XX` (intl-friendly grouping).
  static String _formatPhone(String digits, {required bool keepPlus}) {
    final buffer = StringBuffer();
    var index = 0;

    if (keepPlus || digits.length > 10) {
      buffer.write('+');
    }

    // Country code: first 1–3 digits when overall length suggests intl number.
    var countryLen = 1;
    if (digits.startsWith('374')) {
      countryLen = 3;
    } else if (digits.startsWith('7') || digits.startsWith('8')) {
      countryLen = 1;
    } else if (digits.length > 10) {
      countryLen = digits.length > 12 ? 3 : 1;
    }

    if (digits.length <= 10 && !keepPlus) {
      countryLen = 0;
    }

    if (countryLen > 0) {
      final end = countryLen.clamp(0, digits.length);
      buffer.write(digits.substring(0, end));
      index = end;
      if (index < digits.length) {
        buffer.write(' ');
      }
    }

    // Remaining: groups of 3 / 3 / 2 / 2
    const groups = [3, 3, 2, 2];
    for (final group in groups) {
      if (index >= digits.length) {
        break;
      }
      final end = (index + group).clamp(0, digits.length);
      buffer.write(digits.substring(index, end));
      index = end;
      if (index < digits.length) {
        buffer.write(' ');
      }
    }

    if (index < digits.length) {
      buffer.write(digits.substring(index));
    }

    return buffer.toString().trimRight();
  }
}
