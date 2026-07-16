import 'dart:convert';

class HttpResponseLog {
  const HttpResponseLog({
    required this.statusCode,
    this.headers = const <String, String>{},
    this.body,
    required this.completedAt,
    required this.duration,
    this.errorMessage,
  });

  final int statusCode;
  final Map<String, String> headers;
  final dynamic body;
  final DateTime completedAt;
  final int duration;
  final String? errorMessage;

  bool get isSuccess =>
      errorMessage == null && statusCode >= 200 && statusCode < 400;

  bool get isRedirect => statusCode >= 300 && statusCode < 400;

  bool get isClientError => statusCode >= 400 && statusCode < 500;

  bool get isServerError => statusCode >= 500;

  bool get isSlow => duration > 1000;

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
      'statusCode': statusCode,
      'headers': headers,
      'body': body,
      'completedAt': completedAt.toIso8601String(),
      'duration': duration,
      'errorMessage': errorMessage,
    };
  }

  HttpResponseLog copyWith({
    int? statusCode,
    Map<String, String>? headers,
    dynamic body,
    DateTime? completedAt,
    int? duration,
    String? errorMessage,
  }) {
    return HttpResponseLog(
      statusCode: statusCode ?? this.statusCode,
      headers: headers ?? this.headers,
      body: body ?? this.body,
      completedAt: completedAt ?? this.completedAt,
      duration: duration ?? this.duration,
      errorMessage: errorMessage ?? this.errorMessage,
    );
  }

  String toPrettyJson() {
    return const JsonEncoder.withIndent('  ').convert({
      'statusCode': statusCode,
      'headers': headers,
      'body': body,
      'duration': duration,
      'completedAt': completedAt.toIso8601String(),
      'errorMessage': errorMessage,
    });
  }

  static String _formatBytes(int bytes) {
    if (bytes <= 0) return '0 B';
    if (bytes < 1024) return '$bytes B';
    if (bytes < 1024 * 1024) return '${(bytes / 1024).toStringAsFixed(2)} KB';
    return '${(bytes / (1024 * 1024)).toStringAsFixed(2)} MB';
  }
}
