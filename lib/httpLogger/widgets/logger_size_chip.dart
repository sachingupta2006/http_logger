import 'package:flutter/material.dart';

import '../utils/logger_formatter.dart';

class LoggerSizeChip extends StatelessWidget {
  const LoggerSizeChip({
    super.key,
    required this.bytes,
    required this.label,
    this.icon = Icons.storage_outlined,
  });

  final int bytes;
  final String label;
  final IconData icon;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(
        horizontal: 7,
        vertical: 4,
      ),
      decoration: BoxDecoration(
        color: Colors.blue.withValues(alpha: 0.1),
        borderRadius: BorderRadius.circular(6),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          const Icon(
            Icons.storage_outlined,
            size: 13,
            color: Colors.blue,
          ),
          const SizedBox(width: 3),
          Text(
            "$label ${LoggerFormatter.formatBytes(bytes)}",
            style: const TextStyle(
              color: Colors.blue,
              fontSize: 11,
              fontWeight: FontWeight.w600,
            ),
          ),
        ],
      ),
    );
  }
}