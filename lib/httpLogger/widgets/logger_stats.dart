import 'package:flutter/material.dart';

import '../models/http_log.dart';
import '../utils/logger_formatter.dart';

class LoggerStats extends StatelessWidget {
  const LoggerStats({
    super.key,
    required this.logs,
  });

  final List<HttpLog> logs;

  @override
  Widget build(BuildContext context) {
    final success = logs.where((e) => e.isSuccess).length;

    final failed = logs.where((e) => e.isFailed).length;

    final slow = logs.where((e) => e.isSlow).length;

    final completed =
        logs.where((e) => e.hasResponse).toList();

    final averageDuration = completed.isEmpty
        ? 0
        : completed
                .map((e) => e.duration)
                .reduce((a, b) => a + b) ~/
            completed.length;

    final largestResponse = logs.isEmpty
        ? 0
        : logs
            .map((e) => e.responseSize)
            .reduce(
              (a, b) => a > b ? a : b,
            );

    final largestRequest = logs.isEmpty
        ? 0
        : logs
            .map((e) => e.requestSize)
            .reduce(
              (a, b) => a > b ? a : b,
            );

    return Container(
      padding: const EdgeInsets.all(12),
      color: Colors.blue.shade50,
      child: Wrap(
        spacing: 18,
        runSpacing: 10,
        children: [
          _Stat(
            title: "Total",
            value: logs.length.toString(),
            color: Colors.blue,
          ),

          _Stat(
            title: "Success",
            value: success.toString(),
            color: Colors.green,
          ),

          _Stat(
            title: "Failed",
            value: failed.toString(),
            color: Colors.red,
          ),

          _Stat(
            title: "Slow",
            value: slow.toString(),
            color: Colors.orange,
          ),

          _Stat(
            title: "Avg",
            value: "$averageDuration ms",
            color: LoggerFormatter.durationColor(
              averageDuration,
            ),
          ),

          _Stat(
            title: "Max Response",
            value: LoggerFormatter.formatBytes(
              largestResponse,
            ),
            color: Colors.purple,
          ),

          _Stat(
            title: "Max Request",
            value: LoggerFormatter.formatBytes(
              largestRequest,
            ),
            color: Colors.teal,
          ),
        ],
      ),
    );
  }
}


class _Stat extends StatelessWidget {
  const _Stat({
    required this.title,
    required this.value,
    required this.color,
  });

  final String title;
  final String value;
  final Color color;

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        Text(
          title,
          style: TextStyle(
            color: color,
            fontSize: 12,
            fontWeight: FontWeight.bold,
          ),
        ),

        const SizedBox(height: 2),

        Text(
          value,
          style: const TextStyle(
            fontSize: 15,
            fontWeight: FontWeight.bold,
          ),
        ),
      ],
    );
  }
}