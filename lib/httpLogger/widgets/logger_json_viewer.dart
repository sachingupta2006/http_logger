import 'package:flutter/material.dart';

import '../utils/logger_formatter.dart';

class LoggerJsonViewer extends StatelessWidget {
  const LoggerJsonViewer({
    super.key,
    required this.title,
    required this.data,
    this.onCopy,
  });

  final String title;

  final dynamic data;

  final ValueChanged<String>? onCopy;

  @override
  Widget build(BuildContext context) {
    final json = LoggerFormatter.prettyJson(data);

    return Container(
      margin: const EdgeInsets.symmetric(vertical: 6),

      decoration: BoxDecoration(
        color: Colors.grey.shade900,

        borderRadius: BorderRadius.circular(10),
      ),

      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,

        children: [
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),

            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,

              children: [
                Text(
                  title,

                  style: const TextStyle(
                    color: Colors.white,

                    fontWeight: FontWeight.bold,
                  ),
                ),

                IconButton(
                  icon: const Icon(Icons.copy, color: Colors.white),

                  onPressed: () {
                    onCopy?.call(json);
                  },
                ),
              ],
            ),
          ),

          const Divider(height: 1, color: Colors.white24),

          Padding(
            padding: const EdgeInsets.all(12),

            child: SelectableText(
              json,

              style: const TextStyle(
                color: Colors.white70,

                fontSize: 13,

                fontFamily: "monospace",
              ),
            ),
          ),
        ],
      ),
    );
  }
}
