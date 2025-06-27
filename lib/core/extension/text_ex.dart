extension StringEx on String {
  bool get isValidEmail {
    // Simple and widely accepted email regex
    final RegExp emailRegex = RegExp(
      r"^[a-zA-Z0-9.a-zA-Z0-9!#$%&'*+/=?^_`{|}~-]+@[a-zA-Z0-9.-]+\.[a-zA-Z]{2,}$",
    );
    return emailRegex.hasMatch(this);
  }

  bool get isValidPassword {
    // Password must be at least 8 characters long, contain at least one uppercase letter, one lowercase letter, one digit, and one special character
    final RegExp passwordRegex = RegExp(
      r'^(?=.*[a-z])(?=.*[A-Z])(?=.*\d)(?=.*[@$!%*?&])[A-Za-z\d@$!%*?&]{8,}$',
    );
    return passwordRegex.hasMatch(this);
  }

  bool isValidEgyptianPhone() {
    final pattern = r'^(?:\+20|0020|0)?1[0125][0-9]{8}$';
    return RegExp(pattern).hasMatch(this);
  }
}
