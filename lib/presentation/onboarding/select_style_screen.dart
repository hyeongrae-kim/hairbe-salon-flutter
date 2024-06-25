import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:hbsalon/presentation/onboarding/guide_screen.dart';
import 'package:hbsalon/presentation/ui/color/hb_color.dart';
import 'package:hbsalon/presentation/ui/component/hb_header.dart';
import 'package:hbsalon/presentation/ui/component/hb_responsive_button.dart';
import 'package:hbsalon/presentation/ui/size/hb_rounds.dart';
import 'package:hbsalon/presentation/ui/typo/text_styles.dart';

class SelectStyleScreen extends StatelessWidget {
  static String get routeName => '/select_style';

  const SelectStyleScreen({super.key});

  @override
  Widget build(BuildContext context) {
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
                  return Container(
                    decoration: BoxDecoration(
                      color: HbColor.midGrey,
                      borderRadius: HbRounds.borderRadiusXl,
                    ),
                  );
                },
                itemCount: 12,
              ),
            ),
          ),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 24.0, vertical: 20.0),
            child: HbResponsiveButton(
              onTap: () => context.push(GuideScreen.routeName),
              color: Colors.black,
              btnText: '다음',
              borderRadius: HbRounds.borderRadiusL,
              btnTextStyle: const TextStyle(
                fontSize: 17.0,
                color: Colors.white,
                fontWeight: FontWeight.w500,
              ),
              btnSize: 15.0,
            ),
          ),
        ],
      ),
    );
  }
}
