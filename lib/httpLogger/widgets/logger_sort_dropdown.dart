import 'package:flutter/material.dart';

class LoggerSortDropdown extends StatelessWidget {
  const LoggerSortDropdown({
    super.key,
    required this.value,
    required this.onChanged,
  });

  final String value;
  final ValueChanged<String> onChanged;

  static const sorts = [
    "Latest",
    "Oldest",
    "Slowest",
    "Fastest",
    "Largest Response",
    "Smallest Response",
  ];

  @override
  Widget build(BuildContext context) {
    return DropdownButtonHideUnderline(
      child: DropdownButton<String>(
        value: value,
        icon: const Icon(Icons.sort),
        items: sorts
            .map(
              (item) => DropdownMenuItem(
                value: item,
                child: Text(item),
              ),
            )
            .toList(),
        onChanged: (value) {
          if (value != null) {
            onChanged(value);
          }
        },
      ),
    );
  }
}