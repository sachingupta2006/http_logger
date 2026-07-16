import 'package:flutter/material.dart';

import '../models/http_log.dart';
import 'logger_action_bar.dart';
import 'logger_duration_chip.dart';
import 'logger_method_chip.dart';
import 'logger_section.dart';
import 'logger_size_chip.dart';
import 'logger_status_chip.dart';

class LoggerLogCard extends StatelessWidget {
  const LoggerLogCard({
    super.key,
    required this.log,
    this.onCopy,
    this.onWatch,
  });

  final HttpLog log;
  final ValueChanged<String>? onCopy;
  final VoidCallback? onWatch;

  @override
  Widget build(BuildContext context) {
    final success = log.isSuccess;

    return Card(
      margin: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
      color: success ? Colors.green.shade50 : Colors.red.shade50,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      child: ExpansionTile(
        leading: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            LoggerMethodChip(method: log.method),
            const SizedBox(height: 5),
            LoggerStatusChip(statusCode: log.statusCode),
          ],
        ),
        title: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(log.host, style: const TextStyle(fontWeight: FontWeight.bold)),
            Text(log.endpoint, style: const TextStyle(color: Colors.blue)),
            if (log.query.isNotEmpty)
              Text(
                log.query,
                style: TextStyle(color: Colors.grey.shade700, fontSize: 12),
              ),
          ],
        ),
        subtitle: Wrap(
          spacing: 6,
          children: [
            if (log.hasResponse) LoggerDurationChip(duration: log.duration),
            LoggerSizeChip(label: 'Req', bytes: log.requestSize),
            LoggerSizeChip(label: 'Res', bytes: log.responseSize),
          ],
        ),
        children: [
          LoggerActionBar(
            log: log,
            onCopyUrl: onCopy,
            onCopyRequest: onCopy,
            onCopyResponse: onCopy,
            onCopyCurl: onCopy,
            onWatch: onWatch,
          ),
          LoggerSection(title: 'Request', log: log, onCopy: onCopy),
          if (log.response != null)
            LoggerSection(title: 'Response', log: log, onCopy: onCopy, showRequest: false),
        ],
      ),
    );
  }
}
