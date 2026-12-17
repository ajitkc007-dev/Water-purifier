abstract final class Validators {
  static String? required(String? v) => (v == null || v.trim().isEmpty) ? 'Required' : null;
  static String? email(String? v) =>
      RegExp(r'^[^@\s]+@[^@\s]+\.[^@\s]+$').hasMatch(v?.trim() ?? '') ? null : 'Enter a valid email';
  static String? password(String? v) => (v?.length ?? 0) >= 6 ? null : 'Minimum 6 characters';
  static String? phone(String? v) =>
      RegExp(r'^[6-9]\d{9}$').hasMatch(v?.trim() ?? '') ? null : 'Enter a 10-digit mobile number';
}
