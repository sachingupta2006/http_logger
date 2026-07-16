import 'package:flutter/material.dart';

class LoggerServerWarning extends StatelessWidget {
  const LoggerServerWarning({
    super.key,
    required this.slowCount,
    required this.total,
  });

  final int slowCount;
  final int total;

  @override
  Widget build(BuildContext context) {
    if (total == 0) {
      return const SizedBox.shrink();
    }

    final ratio = slowCount / total;

    if (ratio <= 0.4) {
      return const SizedBox.shrink();
    }

    return Container(
      margin: const EdgeInsets.all(12),
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: Colors.red.shade50,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(
          color: Colors.red.shade300,
        ),
      ),
      child: Row(
        children: [
          Icon(
            Icons.warning_amber,
            color: Colors.red.shade700,
          ),
          const SizedBox(width: 10),
          Expanded(
            child: Text(
              "$slowCount of $total requests are slow.\n"
              "Server may be experiencing delays.",
              style: TextStyle(
                color: Colors.red.shade700,
                fontWeight: FontWeight.w600,
              ),
            ),
          ),
        ],
      ),
    );
  }
}