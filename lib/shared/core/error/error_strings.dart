part of 'error.dart';

/// Utility class holding the string values used for title and description for the different
/// app exceptions inherited from [DemoAppException] and used throughout the application.
class ErrorStrings {
  static String get defaultErrorTitle => "Default Error Title";
  static String get defaultErrorDesc => "Default Error Description";
  static String get localDataTitle => "Local Data Error";
  static String get localDataDesc => "Local Data Error Description";
  static String get assertionErrorTitle => "Assertion Error";
  static String get assertionErrorDesc => "Assertion Error Description";
}
