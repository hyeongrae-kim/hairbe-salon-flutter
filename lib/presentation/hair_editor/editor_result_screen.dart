import 'dart:math';

import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:hbsalon/presentation/ui/color/hb_color.dart';
import 'package:hbsalon/presentation/ui/component/md_text_widget.dart';
import 'package:hbsalon/presentation/ui/size/hb_rounds.dart';

class EditorResultScreen extends StatelessWidget {
  static String get routeName => '/editor_result';

  const EditorResultScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Column(
        children: [
          _header(context),
          const SizedBox(height: 10.0),
          Expanded(
            child: CustomScrollView(
              slivers: [
                SliverToBoxAdapter(child: _photoView(context)),
                const SliverToBoxAdapter(child: SizedBox(height: 40.0)),
                SliverList(
                    delegate: SliverChildBuilderDelegate(
                  (context, index) => _descriptionCard(
                    'https://mud-kage.kakao.com/dn/IRSWR/btsjcuoaFVd/hvwIlWFhfl6nVkOjo3C37k/img_750.jpg',
                    ['계란형', '큰 이목구비', '긴 중안부'],
                    [
                      '- 계란형 얼굴은 다양한 스타일을 잘 소화할 수 있으며, 긴 얼굴형에는 **레이어드 스타일이** 볼륨감을 주어 **얼굴을 더 짧아 보이게 하는 효과**가 있어요.',
                      '- 또렷한 이목구비는 **금발의 화사한 느낌**과 잘 어울리며, 레이어드 컷으로 인해 더욱 돋보일 수 있어요.',
                      '- **금발은 얼굴을 밝고 화사**하게 만들어 피곤해 보이는 이미지를 상쇄할 수 있으며, **레이어드 컷은 얼굴 주변에 볼륨**을 더해 전체적인 균형을 맞출 수 있어요.',
                    ],
                  ),
                  childCount: 3,
                )),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _header(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 24.0, vertical: 20.0),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          GestureDetector(
            onTap: () => context.pop(),
            child: const Icon(Icons.arrow_back_ios_new_rounded, size: 24.0, color: Colors.black),
          ),
          const Icon(Icons.ios_share, size: 24.0, color: Colors.black),
        ],
      ),
    );
  }

  Widget _photoView(BuildContext context) {
    final double photoW = MediaQuery.sizeOf(context).width / 1.5;
    return SizedBox(
      height: photoW,
      child: ListView.separated(
        scrollDirection: Axis.horizontal,
        itemBuilder: (context, index) {
          return Padding(
            padding: index == 0
                ? EdgeInsets.only(left: photoW/4)
                : index == 2
                    ? const EdgeInsets.only(right: 24.0)
                    : EdgeInsets.zero,
            child: Container(
              decoration: BoxDecoration(
                borderRadius: HbRounds.borderRadiusXl,
                boxShadow: [
                  BoxShadow(
                    color: Colors.grey.withOpacity(0.3),
                    blurRadius: 7.0,
                    spreadRadius: 0.5,
                    offset: const Offset(3.0, 6.0),
                  ),
                ],
              ),
              child: ClipRRect(
                borderRadius: HbRounds.borderRadiusXl,
                child: CachedNetworkImage(
                    imageUrl: 'https://mud-kage.kakao.com/dn/IRSWR/btsjcuoaFVd/hvwIlWFhfl6nVkOjo3C37k/img_750.jpg',
                    fit: BoxFit.cover,
                    width: photoW,
                    height: photoW,
                    placeholder: (context, string) {
                      return Container(
                          width: photoW,
                          height: photoW,
                          decoration: BoxDecoration(
                            borderRadius: HbRounds.borderRadiusXl,
                            color: HbColor.darkGrey,
                          ));
                    }),
              ),
            ),
          );
        },
        separatorBuilder: (context, index) => const SizedBox(width: 20.0),
        itemCount: 3,
      ),
    );
  }

  Widget _descriptionCard(String imgUrl, List<String> tags, List<String> descriptions) {
    const double imgSize = 280.0;
    return Padding(
      padding: const EdgeInsets.only(left: 24.0, bottom: 20.0),
      child: Container(
        width: double.infinity,
        height: imgSize,
        decoration: BoxDecoration(
          color: HbColor.lightGrey,
          boxShadow: [
            BoxShadow(
              color: Colors.grey.withOpacity(0.5),
              blurRadius: 8.0,
              spreadRadius: 1.0,
              offset: const Offset(1, 6),
            ),
          ],
        ),
        child: Row(
          children: [
            CachedNetworkImage(
              width: imgSize,
              height: imgSize,
              fit: BoxFit.cover,
              imageUrl: imgUrl,
            ),
            const SizedBox(width: 20.0),
            Expanded(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  const SizedBox(height: 20.0),
                  Row(children: tags.map((e) => _tagWidget(e)).toList()),
                  const SizedBox(height: 10.0),
                  ...descriptions.map((e) => MdTextWidget(paragraph: '$e\n')),
                  const SizedBox(height: 20.0),
                ],
              ),
            ),
            const SizedBox(width: 20.0),
          ],
        ),
      ),
    );
  }

  Widget _tagWidget(String tag) {
    return Padding(
      padding: const EdgeInsets.only(right: 10.0),
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 10.0, vertical: 3.0),
        decoration: BoxDecoration(
          color: HbColor.tagColors[Random().nextInt(HbColor.tagColors.length)],
          borderRadius: HbRounds.borderRadiusXl,
        ),
        child: Text(
          '# $tag',
          style: const TextStyle(
            fontSize: 15.0,
            color: Colors.white,
            fontWeight: FontWeight.w400,
          ),
        ),
      ),
    );
  }
}
