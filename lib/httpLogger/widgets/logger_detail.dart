import 'package:flutter/material.dart';

import 'logger_json_viewer.dart';

class LoggerDetail extends StatelessWidget {
  const LoggerDetail({
    super.key,
    required this.title,
    required this.value,
    this.onCopy,
  });

  final String title;
  final dynamic value;
  final ValueChanged<String>? onCopy;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 12),
      child: LoggerJsonViewer(
        title: title,
        data: value,
        onCopy: onCopy,
      ),
    );
  }
}
