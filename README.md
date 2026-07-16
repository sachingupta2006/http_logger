# http_logger

A lightweight, reusable Flutter HTTP debugging package for inspecting requests and responses without pulling in a heavy app state solution.

## Features

- Request and response logging
- Pending request support
- Status, method, and duration chips
- Search, filters, sorting, and watchlist
- Copy URL, request JSON, response JSON, headers, and cURL
- Slow API warnings and response statistics
- Pure Flutter implementation with no GetX/Provider/Riverpod dependency

## Installation

Add the package to your project:

```yaml
dependencies:
  http_logger:
    path: ../http_logger
```

## Setup

Import the package and push the logger screen whenever you want to inspect traffic:

```dart
import 'package:http_logger/http_logger.dart';

void openLogger(BuildContext context) {
  Navigator.of(context).push(
    MaterialPageRoute(builder: (_) => const HttpLoggerScreen()),
  );
}
```

## Enable and disable logging

```dart
HttpLogger.enabled = true;
HttpLogger.maxLogs = 300;

HttpLogger.setEnabled(false);
```

## Integration with http package

```dart
import 'package:http/http.dart' as http;
import 'package:http_logger/http_logger.dart';

Future<void> fetchProducts() async {
  final uri = Uri.parse('https://api.example.com/v1/products');

  HttpLogger.logRequest(method: 'GET', url: uri.toString());

  try {
    final response = await http.get(uri);

    HttpLogger.logResponse(
      url: uri.toString(),
      statusCode: response.statusCode,
      headers: response.headers.map((key, value) => MapEntry(key, value)),
      body: response.body,
    );
  } catch (error) {
    HttpLogger.logError(url: uri.toString(), errorMessage: error.toString());
  }
}
```

## Example usage

```dart
HttpLogger.logRequest(
  method: 'POST',
  url: 'https://api.example.com/v1/auth',
  headers: {'content-type': 'application/json'},
  body: {'email': 'demo@example.com'},
);

HttpLogger.logResponse(
  url: 'https://api.example.com/v1/auth',
  statusCode: 201,
  body: {'token': 'abc'},
);
```

## Configuration options

- `HttpLogger.enabled`: toggle logging on or off
- `HttpLogger.maxLogs`: cap the number of retained logs
- `HttpLogger.setEnabled(bool)`: convenience toggle
- `HttpLogger.setMaxLogs(int)`: resize retention safely

## Customization

The UI is composed from small reusable widgets under `lib/httpLogger/widgets`, so you can customize cards, chips, filters, and sections without modifying the whole package.

## Screenshots

- Placeholder: mobile log list
- Placeholder: request/response detail view

## Troubleshooting

- If nothing appears, make sure `HttpLogger.enabled` is `true`.
- If a response is not attached to a request, use the same URL when calling `logResponse`.
- For very large payloads, use a smaller `maxLogs` value.
