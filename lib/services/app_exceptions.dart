class AppException implements Exception {
  final String message;
  final String? prefix;

  AppException([this.message = "Something went wrong", this.prefix]);

  @override
  String toString() {
    return "$prefix$message";
  }
}

class FetchDataException extends AppException {
  FetchDataException([String message = "No Internet connection"])
    : super(message, "Error: ");
}

class BadRequestException extends AppException {
  BadRequestException([String message = "Invalid Request"])
    : super(message, "Invalid Request: ");
}

class UnauthorisedException extends AppException {
  UnauthorisedException([String message = "Unauthorised"])
    : super(message, "Unauthorised: ");
}

class InvalidInputException extends AppException {
  InvalidInputException([String message = "Invalid Input"])
    : super(message, "Invalid Input: ");
}

class TimeoutExceptionCustom extends AppException {
  TimeoutExceptionCustom([String message = "Request timed out"])
    : super(message, "Timeout: ");
}