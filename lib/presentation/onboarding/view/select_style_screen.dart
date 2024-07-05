import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:hbsalon/domain/entity/hair_style.dart';
import 'package:hbsalon/presentation/error_screen.dart';
import 'package:hbsalon/presentation/onboarding/provider/customer_view_model.dart';
import 'package:hbsalon/presentation/onboarding/provider/select_style_state_provider.dart';
import 'package:hbsalon/presentation/onboarding/view/guide_screen.dart';
import 'package:hbsalon/presentation/ui/color/hb_color.dart';
import 'package:hbsalon/presentation/ui/component/hb_header.dart';
import 'package:hbsalon/presentation/ui/component/hb_responsive_button.dart';
import 'package:hbsalon/presentation/ui/size/hb_round.dart';
import 'package:hbsalon/presentation/ui/size/hb_size.dart';
import 'package:hbsalon/presentation/ui/typo/text_styles.dart';

class SelectStyleScreen extends ConsumerWidget {
  static String get routeName => '/select_style';

  const SelectStyleScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final selectStyleState = ref.watch(selectStyleStateProvider);
    final customerState = ref.watch(customerViewModelProvider);

    switch (selectStyleState) {
      case AsyncData(:final value):
        return selectStyleView(value, context, ref);
      case AsyncError():
        return const ErrorScreen();
      case _:
        return const Scaffold(
          backgroundColor: Colors.white,
          body: Center(child: CircularProgressIndicator(color: Colors.black)),
        );
    }
  }

  Widget selectStyleView(List<HairStyle> styles, BuildContext context, WidgetRef ref){
    return Scaffold(
      body: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const HbHeader(),
          const Padding(
            padding: EdgeInsets.symmetric(horizontal: 24.0),
            child: Text(
              '선호하는 헤어 스타일 3가지를 선택해주세요',
              style: TextStyle(fontSize: 20.0, fontWeight: FontWeight.w600),
            ),
          ),
          Expanded(
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 24.0, vertical: 20.0),
              child: GridView.builder(
                gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: 4,
                  mainAxisSpacing: 10,
                  crossAxisSpacing: 10,
                  childAspectRatio: 1,
                ),
                itemBuilder: (context, index) {
                  return GestureDetector(
                    onTap: () => ref.read(customerViewModelProvider.notifier).selectStyle(styles[index]),
                    child: Container(
                      decoration: BoxDecoration(
                        color: HbColor.midGrey,
                        borderRadius: HbRound.borderRadiusXl,
                      ),
                    ),
                  );
                },
                itemCount: styles.length,
              ),
            ),
          ),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 24.0, vertical: 20.0),
            child: HbResponsiveButton(
              onTap: () => context.push(GuideScreen.routeName),
              color: Colors.black,
              btnText: '다음',
              borderRadius: HbRound.borderRadiusL,
              btnTextStyle: HbTypos.btnSmallText,
              btnSize: HbSize.btnS.size,
            ),
          ),
        ],
      ),
    );
  }
}
