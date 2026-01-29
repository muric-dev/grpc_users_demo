import 'package:flutter/material.dart';

/// Avatar widget with a ring border.
class RingAvatar extends StatelessWidget {
  const RingAvatar({required this.id, super.key});

  final int id;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colorScheme = theme.colorScheme;

    return Container(
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        border: Border.all(
          color: colorScheme.primary.withValues(alpha: 0.2),
          width: 2,
        ),
      ),
      padding: const EdgeInsets.all(2),
      child: CircleAvatar(
        radius: 32,
        backgroundColor: colorScheme.primaryContainer,
        backgroundImage: NetworkImage('https://i.pravatar.cc/150?u=$id'),
      ),
    );
  }
}
