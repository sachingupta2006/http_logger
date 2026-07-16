import 'package:flutter/foundation.dart';

import '../models/http_log.dart';
import '../models/http_request.dart';
import '../models/http_response.dart';

class HttpLoggerNotifier extends ChangeNotifier {
  void refresh() {
    notifyListeners();
  }
}

class HttpLogger {
  HttpLogger._();

  static final HttpLoggerNotifier notifier = HttpLoggerNotifier();
  static final List<HttpLog> _logs = [];

  static bool enabled = true;
  static int maxLogs = 500;

  static List<HttpLog> get logs => List.unmodifiable(_logs.reversed.toList());

  static void logRequest({
    required String method,
    required String url,
    Map<String, String>? headers,
    dynamic body,
  }) {
    if (!enabled) return;

    if (_logs.length >= maxLogs) {
      _logs.removeAt(0);
    }

    _logs.add(
      HttpLog(
        request: HttpRequestLog(
          method: method,
          url: url,
          headers: headers ?? const <String, String>{},
          body: body,
          timestamp: DateTime.now(),
        ),
      ),
    );

    notifier.refresh();
  }

  static void logResponse({
    required String url,
    required int statusCode,
    dynamic body,
    Map<String, String>? headers,
    String? errorMessage,
  }) {
    if (!enabled) return;

    for (int i = _logs.length - 1; i >= 0; i--) {
      final log = _logs[i];

      if (log.url == url && !log.hasResponse) {
        final completedAt = DateTime.now();

        _logs[i] = log.copyWith(
          response: HttpResponseLog(
            statusCode: statusCode,
            headers: headers ?? const <String, String>{},
            body: body,
            completedAt: completedAt,
            duration: completedAt
                .difference(log.request.timestamp)
                .inMilliseconds,
            errorMessage: errorMessage,
          ),
        );

        notifier.refresh();
        return;
      }
    }
  }

  static void logError({
    required String url,
    required String errorMessage,
    int? statusCode,
    Map<String, String>? headers,
    dynamic body,
  }) {
    logResponse(
      url: url,
      statusCode: statusCode ?? 0,
      body: body,
      headers: headers,
      errorMessage: errorMessage,
    );
  }

  static void clearLogs() {
    _logs.clear();
    notifier.refresh();
  }

  static void remove(HttpLog log) {
    _logs.remove(log);
    notifier.refresh();
  }

  static void setEnabled(bool value) {
    enabled = value;
    if (!enabled) {
      _logs.clear();
    }
    notifier.refresh();
  }

  static void setMaxLogs(int value) {
    maxLogs = value < 1 ? 1 : value;
    while (_logs.length > maxLogs) {
      _logs.removeAt(0);
    }
    notifier.refresh();
  }
}
