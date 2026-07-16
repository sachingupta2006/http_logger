import 'package:flutter/material.dart';

import '../models/http_log.dart';

import 'logger_empty_state.dart';
import 'logger_log_card.dart';


class LoggerLogList extends StatelessWidget {

  const LoggerLogList({
    super.key,
    required this.logs,
    this.onCopy,
    this.onWatch,
  });


  final List<HttpLog> logs;

  final Function(String)? onCopy;

  final Function(HttpLog)? onWatch;


  @override
  Widget build(BuildContext context) {

    if (logs.isEmpty) {
      return const LoggerEmptyState();
    }


    return ListView.builder(

      itemCount: logs.length,

      itemBuilder: (_, index) {

        final log = logs[index];


        return LoggerLogCard(
          log: log,

          onCopy: onCopy,

          onWatch: onWatch == null
              ? null
              : () => onWatch!(log),
        );
      },
    );
  }
}