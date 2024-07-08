import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:hbsalon/presentation/onboarding/provider/customer_view_model.dart';

class TestScreen extends ConsumerWidget {
  static String get routeName => '/test_screen';
  const TestScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final customer = ref.read(customerViewModelProvider);
    return Scaffold(
      body: Image.network('https://dev-hairbe-salon.s3.ap-northeast-2.amazonaws.com/customer/generated/20240705122852_7855cb23-6e08-4878-9aa8-2398b9925d48.png?response-content-disposition=inline&X-Amz-Algorithm=AWS4-HMAC-SHA256&X-Amz-Date=20240705T032936Z&X-Amz-SignedHeaders=host&X-Amz-Expires=1800&X-Amz-Credential=AKIA35KUGTPKG56GQZ44%2F20240705%2Fap-northeast-2%2Fs3%2Faws4_request&X-Amz-Signature=bbb2075aadee05433bd4c254d5660d645519ff3e25d5472cc86bc1ec9727830d'),
    );
  }
}
