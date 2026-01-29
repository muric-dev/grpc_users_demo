import 'package:flutter/material.dart';
import 'package:grpc_users_demo/app/features/users/presentation/widgets/user_list_item.dart';
import 'package:grpc_users_demo/core/constants/gaps.dart';

/// Users list screen.
class UsersPage extends StatelessWidget {
  /// Creates the users page.
  const UsersPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Flutter gRPC Users')),
      body: ListView.separated(
        // TODO: Replace the hardcoded count with real data once the gRPC pagination flow is wired in.
        itemCount: 10,
        padding: EdgeInsets.symmetric(vertical: 24),
        separatorBuilder: (context, index) => gapH16,
        itemBuilder: (_, index) => UserListItem(id: index),
      ),
    );
  }
}
