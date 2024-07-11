import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:hbsalon/data/repository/view_repository_impl.dart';
import 'package:hbsalon/domain/repository/view_repository.dart';
import 'package:hbsalon/presentation/consultation/provider/home_state_provider.dart';
import 'package:hbsalon/presentation/consultation/view/home_screen.dart';
import 'package:hbsalon/presentation/onboarding/provider/customer_view_model.dart';
import 'package:hbsalon/presentation/onboarding/provider/loading_state_provider.dart';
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
  Timer? _timer;

  @override
  void initState() {
    super.initState();
    _initialize();
  }

  @override
  void dispose() {
    _timer?.cancel();
    super.dispose();
  }

  Future<void> _initialize() async {
    await Future.delayed(const Duration(milliseconds: 500));
    setState(() {
      _isReady = true;
    });
    ref.read(loadingStateProvider.notifier).update((state) => false);
    int eta = await ref.read(customerViewModelProvider.notifier).registerCustomer();
    _startTimeout(60);
  }

  void _startTimeout(int time) {
    _timer = Timer.periodic(Duration(seconds: time), (timer) async {
      await _checkStatus();
      if (ref.read(loadingStateProvider)) {
        timer.cancel();
      }
    });
  }

  Future<void> _checkStatus() async {
    bool fcmComplete = ref.read(loadingStateProvider);
    if(fcmComplete){
      return;
    } else {
      try{
        /// Todo: 검사 api 따로 만들어서 확인해야함.
        final ViewRepository viewRepository = ref.read(viewRepositoryProvider);
        final resp = await viewRepository.getHomeView();

        if(mounted) {
          context.push(HomeScreen.routeName);
          ref.read(loadingStateProvider.notifier).update((state) => true);
        }
      } catch(e){
        return;
      }
    }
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
