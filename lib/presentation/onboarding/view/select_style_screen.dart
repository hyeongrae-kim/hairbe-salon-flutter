import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:hbsalon/presentation/consultation/provider/home_state_provider.dart';
import 'package:hbsalon/presentation/error_screen.dart';
import 'package:hbsalon/presentation/onboarding/component/select_style_body.dart';
import 'package:hbsalon/presentation/onboarding/provider/customer_view_model.dart';
import 'package:hbsalon/presentation/onboarding/provider/loading_state_provider.dart';
import 'package:hbsalon/presentation/onboarding/provider/select_style_state.dart';
import 'package:hbsalon/presentation/onboarding/provider/select_style_state_provider.dart';
import 'package:hbsalon/presentation/ui/color/hb_color.dart';
import 'package:hbsalon/presentation/ui/size/hb_round.dart';

class SelectStyleScreen extends ConsumerStatefulWidget {
  static String get routeName => '/select_style';

  const SelectStyleScreen({super.key});

  @override
  ConsumerState<SelectStyleScreen> createState() => _SelectStyleScreenState();
}

class _SelectStyleScreenState extends ConsumerState<SelectStyleScreen> {
  bool _loading = true;

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      _registerCustomer();
      _setPortraitMode();
    });
  }

  Future<void> _registerCustomer() async {
    ref.read(loadingStateProvider.notifier).update((state) => false);
    int eta = await ref.read(customerViewModelProvider.notifier).registerCustomer();
  }

  Future<void> _setPortraitMode() async {
    await Future.delayed(const Duration(milliseconds: 500));
    setState(() {
      _loading = false;
    });

    SystemChrome.setPreferredOrientations([
      DeviceOrientation.portraitUp,
    ]);
  }

  @override
  Widget build(BuildContext context) {
    final customerState = ref.watch(customerViewModelProvider);
    if (customerState.gender == null) return const ErrorScreen();
    final selectStyleState = ref.watch(selectStyleStateProvider(customerState.gender!));

    switch (selectStyleState) {
      case AsyncData(:final value):
        return _loading ? _loadingView() : _selectStyleView(value);
      case AsyncError():
        print(selectStyleState.error);
        return const ErrorScreen();
      case _:
        return PopScope(
          canPop: false,
          child: Scaffold(
            backgroundColor: Colors.black,
            body: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 128.0, vertical: 192.0),
              child: Container(
                decoration: BoxDecoration(
                  color: HbColor.skeletonGrey,
                  borderRadius: HbRound.borderRadiusL,
                ),
              ),
            ),
          ),
        );
    }
  }

  Widget _loadingView() {
    return const PopScope(canPop: false, child: Scaffold(backgroundColor: Colors.black));
  }

  Widget _selectStyleView(SelectStyleState state) {
    return PopScope(
      canPop: false,
      child: Scaffold(
        backgroundColor: Colors.black,
        body: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 128.0, vertical: 256.0),
          child: Container(
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: HbRound.borderRadiusL,
            ),
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 24.0),
              child: SelectStyleBody(
                keys: List.generate(state.categories.length, (index) => GlobalKey()),
                styles: state.styles,
                categories: state.categories,
              ),
            ),
          ),
        ),
      ),
    );
  }
}
