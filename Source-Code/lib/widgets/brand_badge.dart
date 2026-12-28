import 'package:flutter/material.dart';

class BrandBadge extends StatelessWidget {
  const BrandBadge({
    super.key,
    required this.icon,
    this.size = 28,
  });

  final IconData icon;
  final double size;

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;

    return Container(
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: colorScheme.primaryContainer,
        borderRadius: BorderRadius.circular(14),
      ),
      child: Icon(
        icon,
        size: size,
        color: colorScheme.onPrimaryContainer,
      ),
    );
  }
}
