import 'package:flutter/material.dart';

class AppTagItem {
  const AppTagItem({
    required this.icon,
    required this.label,
  });

  final IconData icon;
  final String label;
}

class AppTagWrap extends StatelessWidget {
  const AppTagWrap({
    super.key,
    required this.items,
  });

  final List<AppTagItem> items;

  @override
  Widget build(BuildContext context) {
    return Wrap(
      spacing: 8,
      runSpacing: 8,
      children: items
          .map(
            (item) => Chip(
              avatar: Icon(item.icon, size: 18),
              label: Text(item.label),
            ),
          )
          .toList(),
    );
  }
}
