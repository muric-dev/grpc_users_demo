import 'package:flutter/material.dart';
import 'package:grpc_users_demo/app/features/users/presentation/widgets/ring_avatar.dart';
import 'package:grpc_users_demo/core/constants/gaps.dart';

/// Displays a single user row with avatar, name, and ID.
class UserListItem extends StatelessWidget {
  /// Creates a [UserListItem].
  const UserListItem({super.key, required this.id});

  final int id;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colorScheme = theme.colorScheme;

    return Card(
      margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
      elevation: 0,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(16),
        side: BorderSide(
          color: colorScheme.outlineVariant.withValues(alpha: 0.2),
        ),
      ),
      clipBehavior: Clip.antiAlias,
      color: colorScheme.surface,
      child: Padding(
          padding: const EdgeInsets.all(12.0),
          child: Row(
            children: [
              // TODO: Implement real id
              RingAvatar(id: id),
              gapW16,
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      // TODO: Implement real name
                      'John Doe',
                      style: theme.textTheme.titleLarge?.copyWith(
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    const SizedBox(height: 4),
                    Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 8,
                        vertical: 2,
                      ),
                      decoration: BoxDecoration(
                        color: colorScheme.tertiaryContainer.withValues(
                          alpha: 0.5,
                        ),
                        borderRadius: BorderRadius.circular(8),
                      ),
                      child: Text(
                        // TODO: Implement real id
                        'ID: $id',
                        style: theme.textTheme.labelMedium?.copyWith(
                          color: colorScheme.onTertiaryContainer,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ],
        ),
      ),
    );
  }
}
