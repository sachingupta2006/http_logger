import 'package:flutter/material.dart';
import 'dart:convert';

import 'socket_logger.dart';

class SocketLoggerScreen extends StatefulWidget {
  const SocketLoggerScreen({super.key});

  @override
  State<SocketLoggerScreen> createState() => _SocketLoggerScreenState();
}

class _SocketLoggerScreenState extends State<SocketLoggerScreen> {
  String selectedFilter = 'All';
  String searchQuery = '';
  final TextEditingController _searchController = TextEditingController();

  final List<String> filters = [
    'All',
    'Sent',
    'Received',
    'LTPRequest',
    'MarketDepth',
    'Summary',
    'AutoRequest',
  ];

  Map<String, int> filterCounts = {};

  @override
  void initState() {
    super.initState();
    _updateFilterCounts();
  }

  void _updateFilterCounts() {
    final logs = SocketLogger.getLogs();
    final Map<String, int> counts = {for (var f in filters) f: 0};

    for (var log in logs) {
      final tag = (log['tag'] ?? '').toString().toLowerCase();
      final event = log['event'];

      counts['All'] = (counts['All'] ?? 0) + 1;
      if (event == 'sent') counts['Sent'] = (counts['Sent'] ?? 0) + 1;
      if (event == 'received') {
        counts['Received'] = (counts['Received'] ?? 0) + 1;
      }

      for (var f in filters) {
        if (f != 'All' && f != 'Sent' && f != 'Received') {
          if (tag.startsWith(f.toLowerCase())) {
            counts[f] = (counts[f] ?? 0) + 1;
          }
        }
      }
    }

    setState(() {
      filterCounts = counts;
    });
  }

  @override
  Widget build(BuildContext context) {
    final logs = SocketLogger.getLogs();
    final filteredLogs = logs
        .where((log) {
          final tag = (log['tag'] ?? '').toString().toLowerCase();
          final dataPreview = _getDataPreview(log['data']).toLowerCase();
          final query = searchQuery.toLowerCase();

          final matchesFilter =
              selectedFilter == 'All' ||
              (selectedFilter == 'Sent' && log['event'] == 'sent') ||
              (selectedFilter == 'Received' && log['event'] == 'received') ||
              tag.startsWith(selectedFilter.toLowerCase());

          final matchesSearch =
              tag.contains(query) || dataPreview.contains(query);

          return matchesFilter && matchesSearch;
        })
        .toList()
        .reversed
        .toList();

    return Scaffold(
      appBar: AppBar(
        title: const Text('📡 Socket Logger'),
        actions: [
          IconButton(
            onPressed: () {
              SocketLogger.clearLogs();
              setState(() {
                searchQuery = '';
                _searchController.clear();
                _updateFilterCounts();
              });
            },
            icon: const Icon(Icons.delete),
          ),
        ],
      ),
      body: Column(
        children: [
          _buildFilterChips(),
          _buildSearchBar(),
          if (searchQuery.isNotEmpty || selectedFilter != 'All')
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 4),
              child: Align(
                alignment: Alignment.centerLeft,
                child: Text(
                  '🔍 ${filteredLogs.length} result${filteredLogs.length == 1 ? '' : 's'} found',
                  style: const TextStyle(
                    fontSize: 14,
                    fontWeight: FontWeight.w500,
                  ),
                ),
              ),
            ),
          const Divider(),
          Expanded(
            child: ListView.builder(
              itemCount: filteredLogs.length,
              itemBuilder: (context, index) {
                final log = filteredLogs[index];
                final dataPreview = _getDataPreview(log['data']);
                final exchCode = log['exchCode']?.toString();
                final badge = _buildStatusBadge(log['event'], exchCode);

                return ListTile(
                  title: Row(
                    children: [
                      Expanded(
                        child: Text(
                          log['tag'] ?? '',
                          style: const TextStyle(fontWeight: FontWeight.bold),
                        ),
                      ),
                      badge,
                    ],
                  ),
                  subtitle: Text(dataPreview),
                  trailing: Column(
                    crossAxisAlignment: CrossAxisAlignment.end,
                    children: [
                      Text(
                        log['event'],
                        style: TextStyle(
                          color: log['event'] == 'sent'
                              ? Colors.blue
                              : Colors.green,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                      const SizedBox(height: 4),
                      Text(
                        _formatTimestamp(log['timestamp']),
                        style: const TextStyle(fontSize: 12),
                      ),
                    ],
                  ),
                  onTap: () => _showRawDialog(log),
                );
              },
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildStatusBadge(String event, String? exchCode) {
    if (event != 'sent' || exchCode == null) return const SizedBox();

    final handled = SocketLogger.isLtpHandled(exchCode);
    final time = SocketLogger.getResponseTime(exchCode);

    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
      decoration: BoxDecoration(
        color: handled ? Colors.green : Colors.red,
        borderRadius: BorderRadius.circular(8),
      ),
      child: Text(
        handled
            ? '✅ Success${time != null ? ' (${time.inMilliseconds}ms)' : ''}'
            : '❌ Pending',
        style: const TextStyle(fontSize: 12, color: Colors.white),
      ),
    );
  }

  Widget _buildFilterChips() {
    return SizedBox(
      height: 40,
      child: ListView.separated(
        padding: const EdgeInsets.symmetric(horizontal: 8),
        scrollDirection: Axis.horizontal,
        itemCount: filters.length,
        separatorBuilder: (_, index) => const SizedBox(width: 8),
        itemBuilder: (context, index) {
          final filter = filters[index];
          final selected = selectedFilter == filter;
          final count = filterCounts[filter] ?? 0;

          return ChoiceChip(
            label: Text('$filter ($count)'),
            selected: selected,
            onSelected: (_) {
              setState(() {
                selectedFilter = filter;
              });
            },
          );
        },
      ),
    );
  }

  Widget _buildSearchBar() {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
      child: TextField(
        controller: _searchController,
        decoration: InputDecoration(
          hintText: 'Search logs...',
          prefixIcon: const Icon(Icons.search),
          suffixIcon: searchQuery.isNotEmpty
              ? IconButton(
                  icon: const Icon(Icons.clear),
                  onPressed: () {
                    _searchController.clear();
                    setState(() {
                      searchQuery = '';
                    });
                  },
                )
              : null,
          border: OutlineInputBorder(borderRadius: BorderRadius.circular(8)),
        ),
        onChanged: (value) {
          setState(() {
            searchQuery = value.trim();
          });
        },
      ),
    );
  }

  String _getDataPreview(dynamic data) {
    try {
      if (data is List<int>) {
        return utf8.decode(
          data.where((b) => b > 31 && b < 127).toList(),
          allowMalformed: true,
        );
      } else if (data is String) {
        return data;
      }
      return data.toString();
    } catch (_) {
      return '<Binary Data>';
    }
  }

  String _formatTimestamp(String iso) {
    try {
      final dt = DateTime.parse(iso);
      return "${dt.hour.toString().padLeft(2, '0')}:${dt.minute.toString().padLeft(2, '0')}:${dt.second.toString().padLeft(2, '0')}";
    } catch (_) {
      return iso;
    }
  }

  void _showRawDialog(Map<String, dynamic> log) {
    final rawData = log['data'];
    final asHex = (rawData is List<int>)
        ? rawData.map((b) => b.toRadixString(16).padLeft(2, '0')).join(' ')
        : rawData.toString();

    showDialog(
      context: context,
      builder: (_) => AlertDialog(
        title: Text(log['tag'] ?? 'Log'),
        content: SingleChildScrollView(child: SelectableText(asHex)),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text("Close"),
          ),
        ],
      ),
    );
  }

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }
}
