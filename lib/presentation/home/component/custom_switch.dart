import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:hbsalon/presentation/home/gender.dart';
import 'package:hbsalon/presentation/home/home_view_model.dart';
import 'package:hbsalon/presentation/ui/typo/text_styles.dart';

class CustomSwitch extends ConsumerWidget {
  const CustomSwitch({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final gender = ref.watch(homeGenderStateProvider);
    return GestureDetector(
      onTap: () {
        ref.read(homeGenderStateProvider.notifier).update((state) => state == Gender.man ? Gender.woman : Gender.man);
      },
      // 기본 51*31
      child: Container(
        width: 71,
        height: 31,
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(31 / 2),
          color: gender == Gender.man ? Colors.green : const Color(0xff696969),
        ),
        child: Stack(
          children: [
            AnimatedPositioned(
              duration: const Duration(milliseconds: 200),
              curve: Curves.easeIn,
              left: gender == Gender.man ? 1 : 41,
              top: 1,
              child: Container(
                height: 29,
                width: 29,
                decoration: const BoxDecoration(
                  shape: BoxShape.circle,
                  color: Colors.white,
                ),
              ),
            ),
            Positioned(
              left: gender == Gender.woman ? 5 : null,
              top: 10,
              child: AnimatedOpacity(
                opacity: gender == Gender.woman ? 1 : 0,
                duration: Duration(milliseconds: gender==Gender.woman ? 250 : 10),
                curve: Curves.easeInExpo,
                child: Text(
                  Gender.woman.gender.toUpperCase(),
                  style: HbTypos.switchText,
                ),
              ),
            ),
            Positioned(
              right: gender == Gender.man ? 12 : null,
              top: 10,
              child: AnimatedOpacity(
                opacity: gender == Gender.man ? 1 : 0,
                duration: Duration(milliseconds: gender==Gender.man ? 220 : 10),
                curve: Curves.easeInExpo,
                child: Text(
                  Gender.man.gender.toUpperCase(),
                  style: HbTypos.switchText,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
