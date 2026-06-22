import 'dart:io';

import 'package:cryptography/cryptography.dart';
import 'package:equatable/equatable.dart';

part 'error_strings.dart';

class AppError extends Equatable {
  final String title;
  final String description;
  final Exception exception;
  final String? errorMessage;

  const AppError({required this.title, required this.description, required this.exception, this.errorMessage});

  @override
  List<Object?> get props => [title, description, exception];

  factory AppError.fromException(Object error) {
    final exception = AppException.generate(error);

    final appError = AppError(
      title: exception.getTitle(exception as ExceptionDataMixin) ?? "",
      description: exception.getDescription(exception as ExceptionDataMixin) ?? "",
      exception: exception,
      errorMessage: exception.errorMessage ?? exception.getDescription(exception as ExceptionDataMixin),
    );

    return appError;
  }

  @override
  String toString() {
    return 'AppError(title: $title, description: $description, exception: $exception, errorMessage: $errorMessage)';
  }
}

class AppException implements Exception {
  final String? errorMessage;

  AppException([this.errorMessage]);

  static AppException generate(dynamic error) {
    if (error is AppException) return error;

    if(error is SecretBoxAuthenticationError) {
      return InvalidPasswordException();
    }

    final String? errorMessage = _extractMessage(error);

    return DefaultException(errorMessage);
  }

  static String? _extractMessage(dynamic error) {
    return error?.toString();
  }

  String? getTitle(ExceptionDataMixin exceptionData) {
    return exceptionData.title();
  }

  String? getDescription(ExceptionDataMixin exceptionData) {
    return exceptionData.description();
  }
}

mixin ExceptionDataMixin {
  String? title();

  String? description();
}

final class DefaultException extends AppException with ExceptionDataMixin {
  DefaultException([super.errorMessage]);

  @override
  String? title() => ErrorStrings.defaultErrorTitle;

  @override
  String? description() => ErrorStrings.defaultErrorDesc;

  @override
  String toString() {
    return ErrorStrings.defaultErrorTitle;
  }
}

final class AssertionErrorException extends AppException with ExceptionDataMixin {
  AssertionErrorException([super.errorMessage]);

  @override
  String? title() => ErrorStrings.assertionErrorTitle;

  @override
  String? description() => ErrorStrings.assertionErrorDesc;

  @override
  String toString() => ErrorStrings.assertionErrorTitle;
}

final class LocalDataException extends AppException with ExceptionDataMixin {
  LocalDataException([super.errorMessage]);

  @override
  String? title() => ErrorStrings.localDataTitle;

  @override
  String? description() => ErrorStrings.localDataDesc;

  @override
  String toString() => ErrorStrings.localDataTitle;
}

final class InvalidPasswordException extends AppException with ExceptionDataMixin {
  InvalidPasswordException([super.errorMessage]);

  @override
  String? title() => "Invalid Password";

  @override
  String? description() => "The password that was entered does not match the master password.";

  @override
  String toString() => "Invalid Password";
}