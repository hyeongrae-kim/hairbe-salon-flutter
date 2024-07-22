import 'package:flutter/material.dart';

class SplashScreen extends StatelessWidget {
  static String get routeName => '/';

  const SplashScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return const Scaffold(
      backgroundColor: Colors.black,
      body: Center(
        child: CircularProgressIndicator(color: Colors.white),
      ),
    );
  }
}
