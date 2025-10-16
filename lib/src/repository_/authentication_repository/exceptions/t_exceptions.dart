import 'package:get/get.dart';

class TExceptions implements Exception {
  /// The associated error message.
  final String message;

  /// {@macro log_in_with_email_and_password_failure}
  const TExceptions([this.message = 'An unknown exception occurred.']);

  /// Create an authentication message
  /// from a firebase authentication exception code.
  factory TExceptions.fromCode(String code) {
    switch (code) {
      case 'email-already-in-use':
        return TExceptions('email-already-in-use'.tr);
      case 'invalid-email':
        return TExceptions('invalid-email'.tr);
      case 'weak-password':
        return TExceptions('weak-password'.tr);
      case 'user-disabled':
        return TExceptions('user-disabled'.tr);
      case 'user-not-found':
        return TExceptions('user-not-found'.tr);
      case 'wrong-password':
        return TExceptions('wrong-password'.tr);
      case 'too-many-requests':
        return TExceptions('too-many-requests'.tr);
      case 'invalid-argument':
        return TExceptions('invalid-argument'.tr);
      case 'invalid-password':
        return TExceptions('invalid-password'.tr);
      case 'invalid-phone-number':
        return TExceptions('invalid-phone-number'.tr);
      case 'operation-not-allowed':
        return TExceptions('operation-not-allowed'.tr);
      case 'session-cookie-expired':
        return TExceptions('session-cookie-expired'.tr);
      case 'uid-already-exists':
        return TExceptions('uid-already-exists'.tr);
      default:
        return TExceptions('unknown-exception'.tr);
    }
  }

  /// Create an authentication message from a custom error message.
  factory TExceptions.fromMessage(String message) {
    return TExceptions(message);
  }
}
