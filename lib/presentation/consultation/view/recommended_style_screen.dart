import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:hbsalon/domain/entity/hair_style.dart';
import 'package:hbsalon/presentation/consultation/component/image_list_item.dart';
import 'package:hbsalon/presentation/consultation/provider/recommendation_style_state_provider.dart';
import 'package:hbsalon/presentation/ui/color/hb_color.dart';
import 'package:hbsalon/presentation/ui/component/hb_header.dart';
import 'package:shimmer/shimmer.dart';

import '../../error_screen.dart';

class RecommendedStyleScreen extends ConsumerStatefulWidget {
  static String get routeName => '/recommended_style';

  const RecommendedStyleScreen({super.key});

  @override
  ConsumerState<RecommendedStyleScreen> createState() => _RecommendedStyleScreenState();
}

class _RecommendedStyleScreenState extends ConsumerState<RecommendedStyleScreen> {
  @override
  Widget build(BuildContext context) {
    final viewState = ref.watch(recommendationStyleStateProvider);
    switch (viewState) {
      case AsyncData(:final value):
        final List<HairStyle> styleList = value.recommendationStyles;

        return Scaffold(
          backgroundColor: Colors.white,
          body: Column(
            children: [
              const HbHeader(title: 'AI 추천 스타일'),
              Expanded(
                child: CustomScrollView(
                  slivers: styleList.map((style) => _styleList(style)).toList(),
                ),
              ),
            ],
          ),
        );
      case AsyncError():
        return const ErrorScreen();
      case _:
        return const Scaffold(
          appBar: null,
          backgroundColor: Colors.black,
          body: Center(child: CircularProgressIndicator(color: Colors.white)),
        );
    }
  }

  Widget _styleList(HairStyle hairStyle) {
    final double screenW = MediaQuery.sizeOf(context).width;
    final double photoW = screenW / 4;

    return SliverToBoxAdapter(
      child: Column(
        children: [
          GestureDetector(
            onTap: () {
              context.push('/style_detail/${hairStyle.id}/${hairStyle.styleName}');
            },
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 24.0),
              child: Container(
                color: Colors.transparent,
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      hairStyle.styleName,
                      style: const TextStyle(fontSize: 20.0, fontWeight: FontWeight.w500),
                    ),
                    const Icon(Icons.chevron_right_rounded, size: 30.0, color: Colors.black),
                  ],
                ),
              ),
            ),
          ),
          const SizedBox(height: 10.0),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 24.0),
            child: SizedBox(
              height: photoW,
              child: ListView.separated(
                scrollDirection: Axis.horizontal,
                itemBuilder: (context, index) {
                  final url = hairStyle.imageUrlList.length > index ? hairStyle.imageUrlList[index] : "";

                  return GestureDetector(
                      onTap: () => context.push('/style_detail/${hairStyle.id}/${hairStyle.styleName}'),
                      child: SizedBox(
                        width: photoW,
                        height: photoW,
                        child: url.isNotEmpty
                            ? ImageListItem(imageUrl: url, width: photoW)
                            : Shimmer(
                                gradient: HbColor.shimmerGradient,
                                child: Container(
                                  color: HbColor.lightGrey,
                                  width: photoW,
                                  height: photoW,
                                )),
                      ));
                },
                separatorBuilder: (context, index) => const SizedBox(width: 10.0),
                itemCount: hairStyle.imageUrlList.length < 8 ? 8 : hairStyle.imageUrlList.length,
              ),
            ),
          ),
          const SizedBox(height: 25.0),
          Divider(thickness: 15.0, color: HbColor.lightGrey),
          const SizedBox(height: 20.0),
        ],
      ),
    );
  }
}
