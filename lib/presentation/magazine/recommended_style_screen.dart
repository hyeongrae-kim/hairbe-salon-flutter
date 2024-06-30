import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:hbsalon/presentation/magazine/hippie_screen.dart';
import 'package:hbsalon/presentation/magazine/style_detail_screen.dart';
import 'package:hbsalon/presentation/ui/color/hb_color.dart';
import 'package:hbsalon/presentation/ui/component/hb_header.dart';
import 'package:hbsalon/presentation/ui/size/hb_round.dart';

class RecommendedStyleScreen extends StatelessWidget {
  static String get routeName => '/recommended_style';

  const RecommendedStyleScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: Column(
        children: [
          const HbHeader(title: 'AI 추천 스타일'),
          Expanded(
            child: CustomScrollView(
              slivers: [
                _styleList(context, '레이어드컷'),
                _listDivider(),
                _styleList(context, '히피펌'),
                _listDivider(),
                _styleList(context, '단발'),
                _listDivider(),
                _styleList(context, '풀뱅'),
                _listDivider(),
                _styleList(context, '슬릭컷'),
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

  Widget _styleList(BuildContext context, String styleName) {
    final double screenW = MediaQuery.sizeOf(context).width;
    // final double photoW = (screenW-15) / 4;
    final double photoW = screenW/4;
    String assetPath = 'asset/images/';
    if(styleName == '레이어드컷'){
      assetPath = '${assetPath}layered/';
    } else if(styleName == '히피펌'){
      assetPath = '${assetPath}hippie/';
    } else if(styleName == '단발'){
      assetPath = '${assetPath}bob/';
    } else if(styleName == '풀뱅'){
      assetPath = '${assetPath}full/';
    } else{
      assetPath = '${assetPath}layered/';
    }

    return SliverToBoxAdapter(
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 24.0),
        child: Column(
          children: [
            GestureDetector(
              onTap: () {
                // for (final int i; i < 72; i++) {
                //
                // }
                if(styleName=='히피펌'){
                  context.push(HippieScreen.routeName);
                } else if(styleName=='레이어드컷'){
                  context.push(StyleDetailScreen.routeName);
                }
              },
              child: Row(
                mainAxisAlignment: MainAxisAlignment.start,
                children: [
                  Text(
                    styleName,
                    style: const TextStyle(fontSize: 20.0, fontWeight: FontWeight.w500),
                  ),
                  Icon(
                    Icons.chevron_right_rounded,
                    size: 30.0,
                    color: HbColor.deepDarkGrey,
                  ),
                ],
              ),
            ),
            const SizedBox(height: 10.0),
            SizedBox(
              height: photoW,
              child: ListView.separated(
                scrollDirection: Axis.horizontal,
                itemBuilder: (context, index) {
                  return GestureDetector(
                    onTap: () {},
                    child: SizedBox(
                      width: photoW,
                      height: photoW,
                      // child: Container(color: HbColor.midGrey),
                      child: Image.asset(
                        '$assetPath${index+1}.webp',
                        fit: BoxFit.cover,
                      ),
                      // child: ClipRRect(
                      //   borderRadius: HbRounds.borderRadiusM,
                      // child:CachedNetworkImage(
                      //   imageUrl: photos[index].imgUrl,
                      //   fit: BoxFit.cover,
                      // ),
                      // ),
                    ),
                  );
                },
                separatorBuilder: (context, index) => const SizedBox(width: 5.0),
                // itemCount: photos.length,
                itemCount: 4,
              ),
            ),
            const SizedBox(height: 20.0),
          ],
        ),
      ),
    );
  }
}
