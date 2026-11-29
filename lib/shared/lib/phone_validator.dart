class PhoneValidator {
  static String normalize(String value) {
    return value.replaceAll(RegExp(r'[^0-9+]'), '');
  }

  static bool isValid(String value) {
    final phone = normalize(value);

    return RegExp(r'^\+7\d{10}$').hasMatch(phone);
  }

  static String format(String phone) {
    final digits = phone.replaceAll(RegExp(r'\D'), '');

    if (digits.length != 11) return phone;

    final normalized = digits.startsWith('8')
        ? '7${digits.substring(1)}'
        : digits;

    return '+${normalized[0]} '
        '(${normalized.substring(1, 4)}) '
        '${normalized.substring(4, 7)}-'
        '${normalized.substring(7, 9)}-'
        '${normalized.substring(9, 11)}';
  }
}
