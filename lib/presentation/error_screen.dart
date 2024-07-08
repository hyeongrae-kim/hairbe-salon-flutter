import 'package:flutter/material.dart';

class ErrorScreen extends StatelessWidget {
  static String get routeName => '/error_screen';

  const ErrorScreen({super.key});

  @override
  Widget build(BuildContext context) {
    const String errorText = '';
    final screenW = MediaQuery.sizeOf(context).width;

    return const Scaffold(
      body: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
           Center(
             child: Text(
              '에러가 발생하였습니다',
              textAlign: TextAlign.center,
              style: TextStyle(
                fontSize: 28.0,
                fontWeight: FontWeight.w700,
              ),
                       ),
           ),
          SizedBox(height: 12.0),
          Text(
            errorText,
            textAlign: TextAlign.center,
            style: TextStyle(
              fontSize: 15.0,
              fontWeight: FontWeight.w400,
            ),
          ),
          // Padding(
          //   padding: const EdgeInsets.symmetric(vertical: 20.0),
          //   child: Image.asset(
          //     'asset/img/error_image.png',
          //     width: screenW / 4,
          //     fit: BoxFit.fitWidth,
          //   ),
          // ),
        ],
      ),
    );
  }
}
