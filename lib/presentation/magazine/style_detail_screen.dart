import 'package:flutter/material.dart';
import 'package:hbsalon/presentation/ui/color/hb_color.dart';
import 'package:hbsalon/presentation/ui/component/hb_header.dart';
import 'package:hbsalon/presentation/ui/component/hb_responsive_button.dart';
import 'package:hbsalon/presentation/ui/size/hb_round.dart';
import 'package:hbsalon/presentation/ui/typo/text_styles.dart';

class StyleDetailScreen extends StatelessWidget {
  static String get routeName => '/style_detail';

  const StyleDetailScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Column(
        children: [
          const HbHeader(title: '레이어드컷'),
          Expanded(
            child: CustomScrollView(
              slivers: [
                const SliverToBoxAdapter(
                  child: Padding(
                    padding: EdgeInsets.only(right: 24.0, left: 24.0, bottom: 20.0),
                    child: Text(
                      '레이어드컷을 한 내 모습을 확인해보세요',
                      style: TextStyle(fontSize: 20.0, fontWeight: FontWeight.w600),
                    ),
                  ),
                ),
                _generatedImgList(context),
                _button(),
                _listDivider(),
                const SliverToBoxAdapter(
                  child: Padding(
                    padding: EdgeInsets.only(right: 24.0, left: 24.0, bottom: 20.0),
                    child: Text(
                      '무이 대치본점의 다양한 레이어드컷 스타일을 확인해보세요',
                      style: TextStyle(fontSize: 20.0, fontWeight: FontWeight.w600),
                    ),
                  ),
                ),
                _designerPhotoGridView(),
                const SliverToBoxAdapter(child: SizedBox(height: 100.0)),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _listDivider() {
    return SliverToBoxAdapter(
      child: Padding(
        padding: const EdgeInsets.only(bottom: 20.0),
        child: Divider(thickness: 15.0, color: HbColor.lightGrey),
      ),
    );
  }

  Widget _generatedImgList(BuildContext context) {
    final screenW = MediaQuery.sizeOf(context).width;
    // final cardW = (screenW-15) / 4;
    const double cardW = 300;
    return SliverToBoxAdapter(
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 24.0),
        child: SizedBox(
          height: cardW,
          child: ListView.separated(
            scrollDirection: Axis.horizontal,
            itemBuilder: (context, index) {
              return Container(
                width: cardW,
                height: cardW,
                color: HbColor.midGrey,
                child: Image.asset(
                  'asset/images/layered/${index+1}.webp'
                ),
              );
            },
            separatorBuilder: (_, index) => const SizedBox(width: 5.0),
            itemCount: 14,
          ),
        ),
      ),
    );
  }

  Widget _button() {
    return SliverToBoxAdapter(
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 24.0, vertical: 20.0),
        child: HbResponsiveButton(
          onTap: () {},
          color: Colors.black,
          btnText: '레이어드컷 사진 추가 생성하기',
          borderRadius: HbRound.borderRadiusL,
          btnTextStyle: const TextStyle(
            fontSize: 17.0,
            color: Colors.white,
            fontWeight: FontWeight.w500,
          ),
          btnSize: 20.0,
        ),
      ),
    );
  }

  Widget _designerPhotoGridView() {
    return SliverGrid(
      delegate: SliverChildBuilderDelegate(
        (context, index) {
          return Container(
            decoration: BoxDecoration(
              color: HbColor.midGrey,
            ),
            child: Image.asset(
              'asset/images/layered_sample/${index+1}.webp',
              fit: BoxFit.cover,
            ),
          );
        },
        childCount: 72,
      ),
      gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 4,
        mainAxisSpacing: 5.0,
        crossAxisSpacing: 5.0,
        childAspectRatio: 1,
      ),
    );
  }
}
