import 'dart:convert';

import 'package:flutter/material.dart';

class LoggerFormatter {
  LoggerFormatter._();

  static String formatBytes(int bytes) {
    if (bytes <= 0) {
      return "0 KB";
    }

    if (bytes < 1024) {
      return "$bytes B";
    }

    if (bytes < 1024 * 1024) {
      return "${(bytes / 1024).toStringAsFixed(2)} KB";
    }

    return "${(bytes / (1024 * 1024)).toStringAsFixed(2)} MB";
  }

  static Color durationColor(int milliseconds) {
    if (milliseconds < 200) {
      return Colors.green;
    }

    if (milliseconds < 800) {
      return Colors.yellow.shade800;
    }

    if (milliseconds < 1500) {
      return Colors.orange;
    }

    return Colors.red;
  }

  static Color statusColor(int? statusCode) {
    if (statusCode == null) {
      return Colors.grey;
    }

    if (statusCode >= 200 && statusCode < 300) {
      return Colors.green;
    }

    if (statusCode >= 300 && statusCode < 400) {
      return Colors.blue;
    }

    if (statusCode >= 400 && statusCode < 500) {
      return Colors.orange;
    }

    if (statusCode >= 500) {
      return Colors.red;
    }

    return Colors.grey;
  }

  static Color methodColor(String method) {
    switch (method.toUpperCase()) {
      case "GET":
        return Colors.green;

      case "POST":
        return Colors.blue;

      case "PUT":
      case "PATCH":
        return Colors.orange;

      case "DELETE":
        return Colors.red;

      default:
        return Colors.grey;
    }
  }

  static String prettyJson(dynamic value) {
    try {
      if (value is String) {
        value = value.trim();

        value = value.isEmpty ? {} : value;
      }

      if (value is String) {
        return const JsonEncoder.withIndent("  ").convert(jsonDecode(value));
      }

      return const JsonEncoder.withIndent("  ").convert(value);
    } catch (_) {
      return value.toString();
    }
  }
}
