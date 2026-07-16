import '../models/http_log.dart';

class LoggerCurlGenerator {
  LoggerCurlGenerator._();

  static String generate(HttpLog log) {
    final buffer = StringBuffer();

    buffer.write('curl -X ${log.method.toUpperCase()} ');

    buffer.write("'${log.url}'");

    log.request.headers.forEach((key, value) {
      buffer.write(" \\\n  -H '$key: $value'");
    });

    if (log.request.body != null) {
      buffer.write(" \\\n  -d '${_formatBody(log.request.body)}'");
    }

    return buffer.toString();
  }

  static String _formatBody(dynamic body) {
    if (body is String) {
      return body;
    }

    return body.toString();
  }
}
