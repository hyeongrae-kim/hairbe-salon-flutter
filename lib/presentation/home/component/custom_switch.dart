import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:hbsalon/presentation/home/gender.dart';
import 'package:hbsalon/presentation/home/home_view_model.dart';
import 'package:hbsalon/presentation/ui/typo/text_styles.dart';

class CustomSwitch extends ConsumerWidget {
  const CustomSwitch({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final gender = ref.watch(genderStateProvider);
    return GestureDetector(
      onTap: () {
        ref.read(genderStateProvider.notifier).update((state) => state == Gender.man ? Gender.woman : Gender.man);
      },
      // 기본 51*31
      child: Container(
        width: 71,
        height: 31,
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(31 / 2),
          color: gender == Gender.man ? const Color(0xff696969) : const Color(0xffD8A5A5),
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
              left: 0,
              top: 0,
              child: AnimatedOpacity(
                opacity: gender == Gender.woman ? 1 : 0,
                duration: Duration(milliseconds: gender == Gender.woman ? 250 : 10),
                curve: Curves.easeInExpo,
                child: SizedBox(
                  width: 41.0,
                  height: 31.0,
                  child: Center(child: Text(Gender.woman.ko, style: HbTypos.switchText.copyWith(color: Colors.white))),
                ),
              ),
            ),
            Positioned(
              right: 0,
              top: 0,
              child: AnimatedOpacity(
                opacity: gender == Gender.man ? 1 : 0,
                duration: Duration(milliseconds: gender == Gender.man ? 220 : 10),
                curve: Curves.easeInExpo,
                child: SizedBox(
                  width: 41.0,
                  height: 31.0,
                  child: Center(child: Text(Gender.man.ko, style: HbTypos.switchText.copyWith(color: Colors.white))),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
