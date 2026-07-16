class SocketLogger {
  static final List<Map<String, dynamic>> _logs = [];
  static final Map<String, DateTime> _ltpSentTimestamps = {};
  static final Map<String, DateTime> _ltpResponseTimestamps = {};

  static const int _maxLogCount = 1000;

  static void _addLog(Map<String, dynamic> log) {
    // Enforce log limit
    if (_logs.length >= _maxLogCount) {
      // _logs.removeAt(0); // Remove oldest
    }
    _logs.add(log);
  }

  static void logSent({
    required String tag,
    required dynamic data,
    String? exchCode,
  }) {
    if (exchCode != null) {
      _ltpSentTimestamps[exchCode] = DateTime.now();
    }

    _addLog({
      'event': 'sent',
      'tag': tag,
      'data': data,
      'timestamp': DateTime.now().toIso8601String(),
      'exchCode': exchCode,
    });
  }

  // static void logReceived({
  //   required String tag,
  //   required dynamic data,
  //   String? exchCode,
  // }) {
  //   if (exchCode != null) {
  //     _ltpResponseTimestamps[exchCode] = DateTime.now();
  //   }

  //   _addLog({
  //     'event': 'received',
  //     'tag': tag,
  //     'data': data,
  //     'timestamp': DateTime.now().toIso8601String(),
  //     'exchCode': exchCode,
  //   });
  // }

  static void logReceived({
    required String tag,
    required dynamic data,
    String? exchCode,
  }) {
    if (exchCode != null) {
      _ltpResponseTimestamps[exchCode] = DateTime.now();

      // Check if a 'received' log for this exchCode already exists
      bool alreadyLogged = _logs.any(
          (log) => log['event'] == 'received' && log['exchCode'] == exchCode);

      if (alreadyLogged) {
        // Update timestamp in memory but skip adding to log
        return;
      }
    }

    _addLog({
      'event': 'received',
      'tag': tag,
      'data': data,
      'timestamp': DateTime.now().toIso8601String(),
      'exchCode': exchCode,
    });
  }

  static bool isLtpHandled(String exchCode) =>
      _ltpResponseTimestamps.containsKey(exchCode);

  static Duration? getResponseTime(String exchCode) {
    if (_ltpSentTimestamps.containsKey(exchCode) &&
        _ltpResponseTimestamps.containsKey(exchCode)) {
      return _ltpResponseTimestamps[exchCode]!
          .difference(_ltpSentTimestamps[exchCode]!);
    }
    return null;
  }

  static List<Map<String, dynamic>> getLogs() => List.unmodifiable(_logs);

  static void clearLogs() {
    _logs.clear();
    _ltpSentTimestamps.clear();
    _ltpResponseTimestamps.clear();
  }
}
