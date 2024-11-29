import 'package:taskit/src/data/models/error/api_error.dart';

import 'error_codes.dart';

class ErrorParser {
  ErrorParser._();

  static List<Issue> parse(dynamic errorResponse) {
    if (errorResponse is ApiError) {
      return errorResponse.issues;
    }

    return [
      Issue(
        code: ErrorCodes.unknown,
        message: "Error Occurred :${errorResponse.toString()}",
      ),
    ];
  }

  static String parseAsSingleMessage(dynamic error) {
    final issues = parse(error);
    if (issues.isEmpty) {
      return "";
    }

    final buffer = StringBuffer();

    for (final issue in issues) {
      buffer.write(issue.code);
      buffer.write("\n");
    }

    return buffer.toString();
  }
}
