import 'package:flutter/material.dart';

class LoggerInfoRow extends StatelessWidget {
  const LoggerInfoRow({
    super.key,
    required this.title,
    required this.value,
    this.copyable = false,
    this.onCopy,
  });

  final String title;
  final String value;
  final bool copyable;
  final VoidCallback? onCopy;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 4),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          SizedBox(
            width: 95,
            child: Text(
              title,
              style: const TextStyle(
                fontWeight: FontWeight.w600,
                color: Colors.black87,
              ),
            ),
          ),
          Expanded(
            child: SelectableText(
              value.isEmpty ? "-" : value,
              style: const TextStyle(
                color: Colors.black87,
              ),
            ),
          ),
          if (copyable)
            IconButton(
              visualDensity: VisualDensity.compact,
              icon: const Icon(
                Icons.copy,
                size: 18,
                color: Colors.blue,
              ),
              onPressed: onCopy,
            ),
        ],
      ),
    );
  }
}