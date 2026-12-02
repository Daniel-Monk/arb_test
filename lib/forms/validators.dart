abstract final class Validators {
  static String? required(Object? value, Map<String, dynamic> _) {
    if (value == null) return 'This field is required';
    if (value is String && value.trim().isEmpty) {
      return 'This field is required';
    }
    return null;
  }

  static final _emailRe = RegExp(r'^[^@\s]+@[^@\s]+\.[^@\s]+$');
  static String? email(Object? value, Map<String, dynamic> _) {
    if (value is! String || value.trim().isEmpty) return null;
    return _emailRe.hasMatch(value.trim())
        ? null
        : 'Enter a valid email address';
  }
}
