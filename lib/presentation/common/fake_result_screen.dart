import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:hbsalon/initialize/salon_record_provider.dart';
import 'package:hbsalon/presentation/hair_editor/style_select_view_model.dart';
import 'package:hbsalon/presentation/home/home_screen.dart';
import 'package:hbsalon/presentation/home/home_view_model.dart';
import 'package:hbsalon/presentation/home/wait_provider.dart';

class FakeResultScreen extends StatelessWidget {
  static String get routeName => '/fake_result1';

  const FakeResultScreen({super.key});

  @override
  Widget build(BuildContext context) {
    Future.delayed(const Duration(seconds: 3)).whenComplete(() {
      if (context.mounted) context.push(FakeResultScreenTwo.routeName);
    });
    return SafeArea(
      bottom: false,
      top: false,
      child: Scaffold(
        body: Image.asset(
          width: double.infinity,
          height: double.infinity,
          'asset/images/editor/fake_result_screen1.webp',
          fit: BoxFit.cover,
        ),
      ),
    );
  }
}

class FakeResultScreenTwo extends StatelessWidget {
  static String get routeName => '/fake_result2';

  const FakeResultScreenTwo({super.key});

  @override
  Widget build(BuildContext context) {
    Future.delayed(const Duration(seconds: 3)).whenComplete(() {
      if (context.mounted) context.push(FakeResultScreenThree.routeName);
    });
    return SafeArea(
      bottom: false,
      top: false,
      child: Scaffold(
        body: Image.asset(
          width: double.infinity,
          height: double.infinity,
          'asset/images/editor/fake_result_screen2.webp',
          fit: BoxFit.cover,
        ),
      ),
    );
  }
}

final lastSlateProvider = StateProvider<bool>((ref) => false);

class FakeResultScreenThree extends ConsumerStatefulWidget {
  static String get routeName => '/fake_result3';

  const FakeResultScreenThree({super.key});

  @override
  ConsumerState<FakeResultScreenThree> createState() => _FakeResultScreenThreeState();
}

class _FakeResultScreenThreeState extends ConsumerState<FakeResultScreenThree> {

  Future<void> recordClear() async {
    int length = ref.read(salonRecordProvider).requireValue.length;
    int idx = ref.read(salonIdIndexStateProvider);
    ref.read(waitProvider.notifier).update((state) => true);
    if (idx < length) {
      ref.read(salonIdIndexStateProvider.notifier).update((state) => idx + 1);
      await ref.read(homeStateProvider.notifier).reload();
      await ref.read(styleSelectViewModelProvider.notifier).reload();
    }
  }

  @override
  void initState() {
    super.initState();
    record();
  }

  Future<void> record() async {
    Future.delayed(const Duration(seconds: 3)).whenComplete(() async {
      await recordClear();
      ref.read(lastSlateProvider.notifier).update((state) => true);
      Future.delayed(const Duration(seconds: 1)).whenComplete(() async {
        ref.read(lastSlateProvider.notifier).update((state) => false);
        await Future.delayed(const Duration(seconds: 1));
        if (mounted) {
          final length = GoRouter.of(context).routerDelegate.currentConfiguration.matches.length;
          for (var i = length; i > 0; i--) {
            String? routeName = GoRouter.of(context).routerDelegate.currentConfiguration.matches[i - 1].matchedLocation;
            if (routeName != HomeScreen.routeName) {
              context.pop('clear');
            } else {
              break;
            }
          }
        }
      });
    });
  }

  @override
  Widget build(BuildContext context) {
    final bool slate = ref.watch(lastSlateProvider);

    return SafeArea(
      bottom: false,
      top: false,
      child: Scaffold(
        body: Stack(
          children: [
            Image.asset(
              width: double.infinity,
              height: double.infinity,
              'asset/images/editor/fake_result_screen3.webp',
              fit: BoxFit.cover,
            ),
            if (slate) Positioned.fill(child: Container(color: Colors.black)),
          ],
        ),
      ),
    );
  }
}
