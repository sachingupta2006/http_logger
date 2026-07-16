import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import 'http_logger.dart';

import '../models/http_log.dart';

import '../widgets/logger_filter_dropdown.dart';
import '../widgets/logger_log_list.dart';
import '../widgets/logger_search_bar.dart';
import '../widgets/logger_server_warning.dart';
import '../widgets/logger_sort_dropdown.dart';
import '../widgets/logger_stats.dart';
import '../widgets/logger_tab_bar.dart';

class HttpLoggerScreen extends StatefulWidget {
  const HttpLoggerScreen({super.key});

  @override
  State<HttpLoggerScreen> createState() => _HttpLoggerScreenState();
}

class _HttpLoggerScreenState extends State<HttpLoggerScreen>
    with SingleTickerProviderStateMixin {
  late final TabController _tabController;

  final TextEditingController _searchController = TextEditingController();

  final List<HttpLog> _watchlist = [];

  String _search = '';

  String _filter = 'All';

  String _sort = 'Latest';

  static const int _slowThreshold = 1000;

  @override
  void initState() {
    super.initState();

    _tabController = TabController(length: 2, vsync: this);
  }

  @override
  void dispose() {
    _searchController.dispose();
    _tabController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return AnimatedBuilder(
      animation: HttpLogger.notifier,
      builder: (context, _) {
        final logs = _applyFilters(HttpLogger.logs);

        final watchlist = _applyFilters(_watchlist);

        final slowApis = HttpLogger.logs
            .where((e) => e.duration > _slowThreshold)
            .length;

        return Scaffold(
          backgroundColor: Colors.grey.shade100,

          appBar: AppBar(
            title: const Text('HTTP Logger'),

            actions: [
              IconButton(
                icon: const Icon(Icons.delete_outline),
                onPressed: _clearLogs,
              ),
            ],

            bottom: LoggerTabBar(
              controller: _tabController,
              logsCount: HttpLogger.logs.length,
              watchlistCount: _watchlist.length,
            ),
          ),

          body: TabBarView(
            controller: _tabController,
            children: [
              Column(
                children: [
                  Padding(
                    padding: const EdgeInsets.all(12),
                    child: Column(
                      children: [
                        LoggerSearchBar(
                          controller: _searchController,
                          onChanged: (value) {
                            setState(() {
                              _search = value;
                            });
                          },
                        ),

                        const SizedBox(height: 10),

                        Row(
                          children: [
                            Expanded(
                              child: LoggerFilterDropdown(
                                value: _filter,
                                onChanged: (value) {
                                  setState(() {
                                    _filter = value;
                                  });
                                },
                              ),
                            ),

                            const SizedBox(width: 10),

                            Expanded(
                              child: LoggerSortDropdown(
                                value: _sort,
                                onChanged: (value) {
                                  setState(() {
                                    _sort = value;
                                  });
                                },
                              ),
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),

                  LoggerStats(logs: logs),

                  LoggerServerWarning(
                    slowCount: slowApis,
                    total: HttpLogger.logs.length,
                  ),

                  Expanded(
                    child: LoggerLogList(
                      logs: logs,
                      onCopy: _copy,
                      onWatch: _addToWatchlist,
                    ),
                  ),
                ],
              ),

              LoggerLogList(
                logs: watchlist,
                onCopy: _copy,
                onWatch: _removeFromWatchlist,
              ),
            ],
          ),
        );
      },
    );
  }

  List<HttpLog> _applyFilters(List<HttpLog> source) {
    final List<HttpLog> logs = List<HttpLog>.from(source);

    // Search
    if (_search.trim().isNotEmpty) {
      final query = _search.toLowerCase();

      logs.retainWhere((log) {
        return log.url.toLowerCase().contains(query) ||
            log.host.toLowerCase().contains(query) ||
            log.endpoint.toLowerCase().contains(query) ||
            log.method.toLowerCase().contains(query) ||
            log.statusCode.toString().contains(query);
      });
    }

    // Filter
    switch (_filter) {
      case 'Success':
        logs.retainWhere((e) => e.isSuccess);
        break;

      case 'Failed':
        logs.retainWhere((e) => e.isFailed);
        break;

      default:
        break;
    }

    // Sort
    switch (_sort) {
      case 'Latest':
        logs.sort((a, b) => b.request.timestamp.compareTo(a.request.timestamp));
        break;

      case 'Oldest':
        logs.sort((a, b) => a.request.timestamp.compareTo(b.request.timestamp));
        break;

      case 'Slowest':
        logs.sort((a, b) => b.duration.compareTo(a.duration));
        break;

      case 'Fastest':
        logs.sort((a, b) => a.duration.compareTo(b.duration));
        break;

      case 'Largest Response':
        logs.sort((a, b) => b.responseSize.compareTo(a.responseSize));
        break;

      case 'Smallest Response':
        logs.sort((a, b) => a.responseSize.compareTo(b.responseSize));
        break;
    }

    return logs;
  }

  void _addToWatchlist(HttpLog log) {
    setState(() {
      if (!_watchlist.contains(log)) {
        _watchlist.add(log);
      }
    });
  }

  void _removeFromWatchlist(HttpLog log) {
    setState(() {
      _watchlist.remove(log);
    });
  }

  void _copy(String value) {
    Clipboard.setData(ClipboardData(text: value));

    if (!mounted) return;

    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text('Copied'), duration: Duration(seconds: 1)),
    );
  }

  void _clearLogs() {
    HttpLogger.clearLogs();

    setState(() {
      _watchlist.clear();
      _searchController.clear();
      _search = '';
      _filter = 'All';
      _sort = 'Latest';
    });
  }
}
