import 'dart:convert';

class HttpRequestLog {
  const HttpRequestLog({
    required this.method,
    required this.url,
    this.headers = const <String, String>{},
    this.body,
    required this.timestamp,
  });

  final String method;
  final String url;
  final Map<String, String> headers;
  final dynamic body;
  final DateTime timestamp;

  Uri get uri => Uri.tryParse(url) ?? Uri();

  String get host => uri.host.isEmpty ? 'unknown' : uri.host;

  String get scheme => uri.scheme.isEmpty ? 'https' : uri.scheme;

  String get endpoint => uri.path.isEmpty ? '/' : uri.path;

  Map<String, String> get queryParameters => uri.queryParameters;

  String get query => uri.hasQuery ? '?${uri.query}' : '';

  int get sizeInBytes {
    final payload = body ?? {};
    try {
      return utf8.encode(jsonEncode(payload)).length;
    } catch (_) {
      return utf8.encode(payload.toString()).length;
    }
  }

  double get sizeInKb => sizeInBytes / 1024;

  String get sizeLabel => _formatBytes(sizeInBytes);

  Map<String, dynamic> toMap() {
    return {
      'method': method,
      'url': url,
      'headers': headers,
      'body': body,
      'timestamp': timestamp.toIso8601String(),
    };
  }

  HttpRequestLog copyWith({
    String? method,
    String? url,
    Map<String, String>? headers,
    dynamic body,
    DateTime? timestamp,
  }) {
    return HttpRequestLog(
      method: method ?? this.method,
      url: url ?? this.url,
      headers: headers ?? this.headers,
      body: body ?? this.body,
      timestamp: timestamp ?? this.timestamp,
    );
  }

  String toPrettyJson() {
    return const JsonEncoder.withIndent('  ').convert({
      'method': method,
      'url': url,
      'headers': headers,
      'body': body,
      'timestamp': timestamp.toIso8601String(),
    });
  }

  static String _formatBytes(int bytes) {
    if (bytes <= 0) return '0 B';
    if (bytes < 1024) return '$bytes B';
    if (bytes < 1024 * 1024) return '${(bytes / 1024).toStringAsFixed(2)} KB';
    return '${(bytes / (1024 * 1024)).toStringAsFixed(2)} MB';
  }
}
