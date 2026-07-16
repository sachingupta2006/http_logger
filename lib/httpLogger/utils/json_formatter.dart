import 'dart:convert';

class JsonFormatter {
  JsonFormatter._();

  static String pretty(dynamic data) {
    if (data == null) return '';

    try {
      dynamic decoded = data;

      if (decoded is String) {
        decoded = jsonDecode(decoded);
      }

      return const JsonEncoder.withIndent('  ').convert(decoded);
    } catch (_) {
      return data.toString();
    }
  }

  static bool isJson(dynamic data) {
    if (data == null) return false;

    try {
      if (data is String) {
        jsonDecode(data);
      }
      return true;
    } catch (_) {
      return false;
    }
  }
}