import 'package:flutter/material.dart';

import '../utils/logger_formatter.dart';

class LoggerMethodChip extends StatelessWidget {
  const LoggerMethodChip({super.key, required this.method});

  final String method;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
      decoration: BoxDecoration(
        color: LoggerFormatter.methodColor(method),
        borderRadius: BorderRadius.circular(6),
      ),
      child: Text(
        method.toUpperCase(),
        style: const TextStyle(
          color: Colors.white,
          fontSize: 12,
          fontWeight: FontWeight.bold,
        ),
      ),
    );
  }
}

typedef LoggerMethodTag = LoggerMethodChip;
