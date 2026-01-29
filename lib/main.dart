import 'package:flutter/material.dart';
import 'package:grpc_users_demo/app/features/users/presentation/users_page.dart';
import 'package:grpc_users_demo/core/theme/app_theme.dart';

/// App entry point.
void main() {
  runApp(const MyApp());
}

/// Root widget for the demo application.
class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Flutter gRPC Demo',
      theme: AppTheme.light,
      darkTheme: AppTheme.dark,
      home: UsersPage(),
    );
  }
}
