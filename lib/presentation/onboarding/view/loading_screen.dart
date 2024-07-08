import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:hbsalon/presentation/common/test_screen.dart';
import 'package:hbsalon/presentation/consultation/view/home_screen.dart';
import 'package:hbsalon/presentation/onboarding/provider/customer_view_model.dart';
import 'package:hbsalon/presentation/ui/color/hb_color.dart';
import 'package:loading_animation_widget/loading_animation_widget.dart';

class LoadingScreen extends ConsumerStatefulWidget {
  static String get routeName => '/loading';

  const LoadingScreen({super.key});

  @override
  ConsumerState<LoadingScreen> createState() => _LoadingScreenState();
}

class _LoadingScreenState extends ConsumerState<LoadingScreen> {
  bool _isReady = false;

  @override
  void initState() {
    super.initState();
    _initialize();
  }

  Future<void> _initialize() async {
    await Future.delayed(const Duration(milliseconds: 500));
    setState(() {
      _isReady = true;
    });
    ref.read(customerViewModelProvider.notifier).registerCustomer();
  }

  @override
  Widget build(BuildContext context) {
    if(!_isReady){
      return PopScope(canPop: false, child: Scaffold(backgroundColor: Colors.black, body: Container()));
    }
    return PopScope(
      canPop: false,
      child: Scaffold(
        backgroundColor: Colors.black,
        body: Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              LoadingAnimationWidget.fourRotatingDots(color: Colors.white, size: 80.0),
              const SizedBox(height: 30.0),
              const Text(
                '조금만 기다려 주세요',
                style: TextStyle(
                  color: Colors.white,
                  fontSize: 20.0,
                  fontWeight: FontWeight.w500,
                ),
              ),
              const SizedBox(height: 5.0),
              Text(
                '앱을 종료하거나 다른 앱으로 전환하지 마세요',
                style: TextStyle(
                  color: HbColor.deepDarkGrey,
                  fontSize: 15.0,
                  fontWeight: FontWeight.w400,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
