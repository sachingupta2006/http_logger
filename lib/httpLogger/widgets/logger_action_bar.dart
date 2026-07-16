import 'package:flutter/material.dart';

import '../models/http_log.dart';
import '../utils/logger_curl_generator.dart';

class LoggerActionBar extends StatelessWidget {
  const LoggerActionBar({
    super.key,
    required this.log,
    this.onCopy,
    this.onCopyUrl,
    this.onCopyRequest,
    this.onCopyResponse,
    this.onCopyCurl,
    this.onWatch,
  });

  final HttpLog log;
  final ValueChanged<String>? onCopy;
  final ValueChanged<String>? onCopyUrl;
  final ValueChanged<String>? onCopyRequest;
  final ValueChanged<String>? onCopyResponse;
  final ValueChanged<String>? onCopyCurl;
  final VoidCallback? onWatch;

  @override
  Widget build(BuildContext context) {
    return Wrap(
      children: [
        IconButton(
          tooltip: 'Copy URL',
          icon: const Icon(Icons.link),
          onPressed: () => (onCopyUrl ?? onCopy)?.call(log.url),
        ),
        IconButton(
          tooltip: 'Copy Request',
          icon: const Icon(Icons.upload),
          onPressed: () =>
              (onCopyRequest ?? onCopy)?.call(log.request.toPrettyJson()),
        ),
        IconButton(
          tooltip: 'Copy Response',
          icon: const Icon(Icons.download),
          onPressed: () => (onCopyResponse ?? onCopy)?.call(
            log.response?.toPrettyJson() ?? '',
          ),
        ),
        IconButton(
          tooltip: 'Copy cURL',
          icon: const Icon(Icons.terminal),
          onPressed: () =>
              (onCopyCurl ?? onCopy)?.call(LoggerCurlGenerator.generate(log)),
        ),
        if (onWatch != null)
          IconButton(
            tooltip: 'Watch',
            icon: const Icon(Icons.star_border),
            onPressed: onWatch,
          ),
      ],
    );
  }
}
