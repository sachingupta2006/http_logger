import 'package:flutter_test/flutter_test.dart';

import 'package:http_logger/http_logger.dart';

void main() {
  test('logs request and response through the public logger service', () {
    HttpLogger.clearLogs();
    HttpLogger.enabled = true;
    HttpLogger.maxLogs = 50;

    HttpLogger.logRequest(
      method: 'GET',
      url: 'https://api.example.com/v1/items',
      headers: {'x-test': '1'},
      body: {'page': 1},
    );

    expect(HttpLogger.logs.length, 1);
    final pending = HttpLogger.logs.first;
    expect(pending.isPending, isTrue);
    expect(pending.host, 'api.example.com');
    expect(pending.endpoint, '/v1/items');

    HttpLogger.logResponse(
      url: 'https://api.example.com/v1/items',
      statusCode: 200,
      headers: {'content-type': 'application/json'},
      body: {'items': []},
    );

    final completed = HttpLogger.logs.first;
    expect(completed.hasResponse, isTrue);
    expect(completed.isSuccess, isTrue);
    expect(completed.responseSize, greaterThan(0));
    expect(completed.duration, greaterThanOrEqualTo(0));
  });
}
