// Before: helper functions
bool isValidEmail(String s) => s.contains('@') && s.contains('.');
bool isValidPassword(String s) => s.length >= 8;

// After: an extension on String
extension StringValidation on String {
  bool get isValidEmail => contains('@') && contains('.'); // this.contains
  bool get isValidPassword => length >= 8; // this.length
}

void main() {
  const email = 'manee@kku.ac.th';
  const password = '1234';

  // Helper function: pass the string as an argument
  print(isValidEmail(email)); // true
  print(isValidPassword(password)); // false

  // Extension: call it on the string itself
  print(email.isValidEmail); // true
  print(password.isValidPassword); // false
}
