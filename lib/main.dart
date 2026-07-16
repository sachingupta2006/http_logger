import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;

import 'package:http_logger/http_logger.dart';

void main() {
  WidgetsFlutterBinding.ensureInitialized();

  // Configure logger
  HttpLogger.enabled = true;
  HttpLogger.maxLogs = 300;

  runApp(const DemoApp());
}

class DemoApp extends StatelessWidget {
  const DemoApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'HTTP Logger Demo',
      theme: ThemeData(primarySwatch: Colors.blue),
      home: const DemoHomePage(),
    );
  }
}

class DemoHomePage extends StatelessWidget {
  const DemoHomePage({super.key});

  Future<void> _fetchSample(BuildContext context) async {
    final uri = Uri.parse('https://jsonplaceholder.typicode.com/posts/1');

    HttpLogger.logRequest(method: 'GET', url: uri.toString());

    try {
      final resp = await http.get(uri);

      HttpLogger.logResponse(
        url: uri.toString(),
        statusCode: resp.statusCode,
        headers: resp.headers.map((k, v) => MapEntry(k, v)),
        body: resp.body,
      );

      if (!context.mounted) return;
      ScaffoldMessenger.of(
        context,
      ).showSnackBar(const SnackBar(content: Text('Fetched sample')));
    } catch (e) {
      HttpLogger.logError(url: uri.toString(), errorMessage: e.toString());
      if (!context.mounted) return;
      ScaffoldMessenger.of(
        context,
      ).showSnackBar(const SnackBar(content: Text('Fetch failed')));
    }
  }

  Future<void> _postSample(BuildContext context) async {
    final uri = Uri.parse('https://jsonplaceholder.typicode.com/posts');

    final body = {'title': 'hello', 'body': 'world', 'userId': '1'};

    HttpLogger.logRequest(
      method: 'POST',
      url: uri.toString(),
      headers: {'content-type': 'application/json'},
      body: body,
    );

    try {
      final resp = await http.post(uri, body: body);

      HttpLogger.logResponse(
        url: uri.toString(),
        statusCode: resp.statusCode,
        headers: resp.headers.map((k, v) => MapEntry(k, v)),
        body: resp.body,
      );

      if (!context.mounted) return;
      ScaffoldMessenger.of(
        context,
      ).showSnackBar(const SnackBar(content: Text('Posted sample')));
    } catch (e) {
      HttpLogger.logError(url: uri.toString(), errorMessage: e.toString());
      if (!context.mounted) return;
      ScaffoldMessenger.of(
        context,
      ).showSnackBar(const SnackBar(content: Text('Post failed')));
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('HTTP Logger Demo')),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            ElevatedButton(
              onPressed: () => _fetchSample(context),
              child: const Text('Fetch sample (GET)'),
            ),
            const SizedBox(height: 12),
            ElevatedButton(
              onPressed: () => _postSample(context),
              child: const Text('Post sample (POST)'),
            ),
            const SizedBox(height: 20),
            const Text(
              'Open the logger from the floating button to inspect requests.',
            ),
          ],
        ),
      ),
      floatingActionButton: const FloatingLogButton(),
    );
  }
}
