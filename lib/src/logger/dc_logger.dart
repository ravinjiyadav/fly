import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:logger/logger.dart';

final _logger = Logger(
  printer: PrettyPrinter(
    methodCount: 0,
    errorMethodCount: 5,
    lineLength: 50,
    colors: true,
    printEmojis: true,
    dateTimeFormat: DateTimeFormat.dateAndTime,
  ),
);

void _log(Level level, String msg, {Object? error, StackTrace? stackTrace}) {
  if (!kDebugMode) {
    return;
  }
  final message = msg.toString();
  final pattern = RegExp('.{1,800}'); // 800 is the size of each chunk
  switch (level) {
    case Level.debug:
      pattern.allMatches(message).forEach((match) =>
          _logger.d(match.group(0), error: error, stackTrace: stackTrace));
      break;
    case Level.warning:
      pattern.allMatches(message).forEach((match) =>
          _logger.w(match.group(0), error: error, stackTrace: stackTrace));
      break;
    case Level.error:
      pattern.allMatches(message).forEach((match) =>
          _logger.e(match.group(0), error: error, stackTrace: stackTrace));
      break;
    case Level.info:
      pattern.allMatches(message).forEach((match) =>
          _logger.i(match.group(0), error: error, stackTrace: stackTrace));
      break;
    case Level.trace:
      pattern.allMatches(message).forEach((match) =>
          _logger.t(match.group(0), error: error, stackTrace: stackTrace));
      break;
    case Level.fatal:
      pattern.allMatches(message).forEach((match) =>
          _logger.f(match.group(0), error: error, stackTrace: stackTrace));
      break;
    case Level.off:
      pattern.allMatches(message).forEach((match) =>
          _logger.i(match.group(0), error: error, stackTrace: stackTrace));
      break;

    default:
  }
}

logD(dynamic message, {Object? error, StackTrace? stackTrace}) {
  _log(Level.debug, message.toString(), error: error, stackTrace: stackTrace);
}

logW(dynamic message, {Object? error, StackTrace? stackTrace}) {
  _log(Level.warning, message, error: error, stackTrace: stackTrace);
}

logI(dynamic message, {Object? error, StackTrace? stackTrace}) {
  _log(Level.info, message, error: error, stackTrace: stackTrace);
}

logE(dynamic message, {Object? error, StackTrace? stackTrace}) {
  _log(Level.error, message, error: error, stackTrace: stackTrace);
  crashErrorLogger(error: error, stackTrace: stackTrace);
}

logWidgetBuild(BuildContext context) {
  logD("Flutter building : ${context.describeElement("")}");
}

ReportError _reportError = _defaultReportError;

void _defaultReportError({Object? error, StackTrace? stackTrace}) {}

ReportError get crashErrorLogger => _reportError;

set errorLogger(ReportError newLogger) {
  _reportError = newLogger;
}

typedef ReportError = void Function({Object? error, StackTrace? stackTrace});
