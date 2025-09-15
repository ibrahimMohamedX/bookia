class RegexData {
  //
  static RegExp emailRegex = RegExp(
    r"^[a-zA-Z0-9._%+-]+@[a-zA-Z0-9.-]+\.[a-zA-Z]{2,}$",
  );

  static RegExp passwordRegex = RegExp(
    r'^(?=.*[a-z])(?=.*[A-Z])(?=.*\d)(?=.*[@$!%*?&])[A-Za-z\d@$!%*?&]{8,}$',
  );

  //
  static emailvalidate(value) {
    if (value == '') {
      return 'Required Field';
    }
    if (RegexData.emailRegex.hasMatch(value) == false) {
      return 'Email format is incorrect. Example: name@example.com';
    }
    return null;
  }

  static passwordvalidate(value) {
    if (value == '') {
      return 'Required Field';
    }
    if (RegexData.passwordRegex.hasMatch(value) == false) {
      return 'Password must include uppercase, lowercase, number, and special character.';
    }
    return null;
  }
}
