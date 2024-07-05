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
      body: Image.file(File(customer.customerPhoto!)),
    );
  }
}
