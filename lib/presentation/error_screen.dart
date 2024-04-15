import 'package:flutter/material.dart';

class ErrorScreen extends StatelessWidget {
  static String get routeName => '/error_screen';

  const ErrorScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return const Scaffold(
      body: Center(
        child: Text('error screen'),
      ),
    );
  }
}
