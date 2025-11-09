

import 'package:starlyte/resource/app_strings/app_strings.dart';

abstract class AppException implements Exception {
  final String message;
  final int? code;

  const AppException(this.message, [this.code]);

  @override
  String toString() => '$runtimeType: $message';
}


class AppNoInternetException extends AppException {
  const AppNoInternetException([super.message = AppStrings.noInternetConnection]);
}

class AppTimeoutException extends AppException {
  const AppTimeoutException([super.message = AppStrings.requestTimeOut]);
}

class AppHttpRequestException extends AppException {
  const AppHttpRequestException(super.message, [super.statusCode]);
}

class AppUnknownException extends AppException {
  const AppUnknownException([super.message = AppStrings.somethingWentWrong]);
}