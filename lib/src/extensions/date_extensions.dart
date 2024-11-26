import 'package:intl/intl.dart';

const appDisplayDateFormat = "dd MMM yyyy";
const requestDateFormat = "yyyy-MM-dd";

extension DateX on DateTime {
  String format({String? dateFormat}) {
    final formatter = DateFormat(dateFormat ?? 'dd MMM yyyy hh:mm a');

    return formatter.format(this);
  }

  String displayFormat() {
    final formatter = DateFormat(appDisplayDateFormat);

    return formatter.format(this);
  }

  String requestFormat() {
    final formatter = DateFormat(requestDateFormat);
    return formatter.format(this);
  }
}

extension DateStrX on String? {
  String formatDate({
    String inputDateFormat = appDisplayDateFormat,
    String dateFormat = "E, d MMM yyyy",
  }) {
    if (this == null || this!.isEmpty) return "";

    var inputFormat = DateFormat(inputDateFormat);
    final parsedDateTime = inputFormat.tryParse(this!);
    if (parsedDateTime != null) {
      return DateFormat(dateFormat).format(parsedDateTime);
    }
    return "";
  }
}
