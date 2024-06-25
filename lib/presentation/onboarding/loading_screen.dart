import 'package:flutter/material.dart';

class LoadingScreen extends StatelessWidget {
  static String get routeName => '/loading';

  const LoadingScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return const Scaffold(
      backgroundColor: Colors.black,
      body: Center(
        child: Column(
          children: [
            Text('hello', style: TextStyle(color: Colors.white),)
          ],
        ),
      ),
    );
  }
}
