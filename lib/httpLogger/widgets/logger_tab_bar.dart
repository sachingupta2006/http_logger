import 'package:flutter/material.dart';

class LoggerTabBar extends StatelessWidget implements PreferredSizeWidget {
  const LoggerTabBar({
    super.key,
    required this.controller,
    required this.logsCount,
    required this.watchlistCount,
  });

  final TabController controller;
  final int logsCount;
  final int watchlistCount;

  @override
  Size get preferredSize => const Size.fromHeight(kToolbarHeight);

  @override
  Widget build(BuildContext context) {
    return Material(
      color: Colors.transparent,
      child: TabBar(
        controller: controller,
        indicatorColor: Colors.blue,
        labelColor: Colors.blue,
        unselectedLabelColor: Colors.grey,
        tabs: [
          Tab(text: 'Logs ($logsCount)'),
          Tab(text: 'Watchlist ($watchlistCount)'),
        ],
      ),
    );
  }
}
