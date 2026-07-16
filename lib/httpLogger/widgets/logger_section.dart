import 'package:flutter/material.dart';

import '../models/http_log.dart';
import 'logger_json_viewer.dart';

class LoggerSection extends StatelessWidget {
  const LoggerSection({
    super.key,
    required this.title,
    required this.log,
    this.onCopy,
    this.showRequest = true,
  });

  final String title;
  final HttpLog log;
  final ValueChanged<String>? onCopy;
  final bool showRequest;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const SizedBox(height: 8),
        Text(
          title,
          style: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
        ),
        if (showRequest) ...[
          LoggerJsonViewer(
            title: 'Headers',
            data: log.request.headers,
            onCopy: onCopy,
          ),
          LoggerJsonViewer(
            title: 'Body',
            data: log.request.body ?? {},
            onCopy: onCopy,
          ),
        ],
        if (!showRequest && log.response != null) ...[
          LoggerJsonViewer(
            title: 'Headers',
            data: log.response!.headers,
            onCopy: onCopy,
          ),
          LoggerJsonViewer(
            title: 'Body',
            data: log.response!.body ?? {},
            onCopy: onCopy,
          ),
        ],
      ],
    );
  }
}
