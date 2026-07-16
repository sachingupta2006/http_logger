import 'package:flutter/material.dart';

import '../utils/logger_formatter.dart';

class LoggerStatusChip extends StatelessWidget {
  const LoggerStatusChip({super.key, required this.statusCode});

  final int? statusCode;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
      decoration: BoxDecoration(
        color: LoggerFormatter.statusColor(statusCode),
        borderRadius: BorderRadius.circular(6),
      ),
      child: Text(
        statusCode?.toString() ?? '-',
        style: const TextStyle(
          color: Colors.white,
          fontSize: 12,
          fontWeight: FontWeight.bold,
        ),
      ),
    );
  }
}

typedef LoggerStatusTag = LoggerStatusChip;
