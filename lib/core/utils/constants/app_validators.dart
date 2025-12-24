class AppValidators {
  AppValidators._();

  static String? email(String? value) {
    if (value == null || value.isEmpty) return "Email is required";
    if (value.length > 254) return "Email must not exceed 254 characters";
    if (!RegExp(r'^[a-zA-Z0-9._%+-]+@[a-zA-Z0-9.-]+\.[a-zA-Z]{2,}$').hasMatch(value)) return "Please enter a valid email address";
    return null;
  }

  static String? phoneNumberCode(value) {
    if (value == null || value.trim().isEmpty) return "Country code is required";
    if (value.length > 4) return "Country code must not exceed 4 characters";
    if (!RegExp(r'^\+\d{1,3}$').hasMatch(value)) return "Enter a valid country code (e.g. +1, +20, +971)";
    return null;
  }

  static String? phoneNumber(value) {
    if (value == null || value.trim().isEmpty) return "Phone number is required";
    if (!RegExp(r'^\d+$').hasMatch(value)) return "Phone number must contain digits only";
    if (value.length < 6) return "Phone number is too short";
    if (value.length > 12) return "Phone number is too long";
    return null;
  }

  static String? text(value, {required String label}) {
    if (value == null || value.trim().isEmpty) return "$label is required";
    if (value.length < 3) return "$label must be at least 2 characters";
    if (value.length > 50) return "$label must not exceed 50 characters";
    if (!RegExp(r'^[a-zA-Z ]+$').hasMatch(value)) return "$label must contain letters only";
    return null;
  }

  static String? name(value, {required String label, bool isArabic = false}) {
    final regex = isArabic ? RegExp(r'^[\u0600-\u06FF ]+$') : RegExp(r'^[a-zA-Z]+$');
    if (value == null || value.trim().isEmpty) return "$label is required";
    if (value.length < 2) return "$label must be at least 2 characters";
    if (value.length > 50) return "$label must not exceed 50 characters";
    if (!regex.hasMatch(value)) return "$label contains invalid characters";
    return null;
  }

  static String? password(String? value, {required String label, Function(String?)? confirmCondition}) {
    if (value == null || value.isEmpty) return "$label is required";
    if (value.length < 8) return "$label must be at least 8 characters";
    if (value.length > 24) return "$label must not exceed 24 characters";
    if (!RegExp(r'[0-9]').hasMatch(value)) return "$label must contain at least one number";
    if (!RegExp(r'[A-Z]').hasMatch(value)) return "$label must contain at least one uppercase letter";
    if (!RegExp(r'[a-z]').hasMatch(value)) return "$label must contain at least one lowercase letter";
    if (!RegExp(r'[!@#$%^&*(),.?":{}|<>]').hasMatch(value)) return "$label must contain at least one special character";
    if (confirmCondition != null && confirmCondition(value)) return "Confirm password not match";
    return null;
  }
}
