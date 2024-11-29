import 'package:dio/dio.dart';

class AppException implements Exception {
  AppException(this._message, this._prefix);

  factory AppException.error(String message) = ApiErrorException;

  factory AppException.notifyEmpty(String message) = ApiEmptyException;

  factory AppException.noInternet({RequestOptions? requestOptions}) =
      NoInternetException;

  final String _message;
  final String _prefix;

  @override
  String toString() {
    return '$_prefix$_message';
  }
}

class NoInternetException extends AppException {
  NoInternetException({this.requestOptions})
      : super('No Internet connection', 'Error: ');
  RequestOptions? requestOptions;
}

class ApiEmptyException extends AppException {
  ApiEmptyException(String message) : super(message, 'Empty Exception : ');
}

class ApiErrorException extends AppException {
  ApiErrorException(String message) : super(message, 'Api Error : ');
}

class FetchDataException extends AppException {
  FetchDataException(String message)
      : super(message, 'Error During Communication: ');
}

class BadRequestException extends AppException {
  BadRequestException(String message) : super(message, 'Invalid Request: ');
}

class UnauthorisedException extends AppException {
  UnauthorisedException(String message) : super(message, 'Unauthorised: ');
}

class InvalidInputException extends AppException {
  InvalidInputException(String message) : super(message, 'Invalid Input: ');
}

class RequestCanceledException extends AppException {
  RequestCanceledException() : super('', 'Request Cancelled :');
}
